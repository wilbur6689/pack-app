import 'package:hive/hive.dart';

part 'item.g.dart';

@HiveType(typeId: 1)
class Item extends HiveObject {
  @HiveField(0)
  String categoryName; // Changed from categoryId to categoryName for easier Hive relations

  @HiveField(1)
  String name;

  @HiveField(2)
  int quantity;

  @HiveField(3)
  bool isEssential;

  Item({
    required this.categoryName,
    required this.name,
    this.quantity = 1,
    this.isEssential = false,
  });

  // Keep backward compatibility methods
  Map<String, dynamic> toMap() {
    return {
      'category_name': categoryName,
      'name': name,
      'quantity': quantity,
      'is_essential': isEssential ? 1 : 0,
    };
  }

  factory Item.fromMap(Map<String, dynamic> map) {
    return Item(
      categoryName: map['category_name'] ?? '',
      name: map['name'] ?? '',
      quantity: map['quantity']?.toInt() ?? 1,
      isEssential: (map['is_essential'] ?? 0) == 1,
    );
  }

  @override
  String toString() {
    return 'Item(categoryName: $categoryName, name: $name, quantity: $quantity, isEssential: $isEssential)';
  }
}