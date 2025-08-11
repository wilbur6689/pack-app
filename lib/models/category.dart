import 'package:hive/hive.dart';

part 'category.g.dart';

@HiveType(typeId: 0)
class Category extends HiveObject {
  @HiveField(0)
  String name;

  @HiveField(1)
  String? icon;

  @HiveField(2)
  int sortOrder;

  Category({
    required this.name,
    this.icon,
    this.sortOrder = 0,
  });

  // Keep backward compatibility methods
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'icon': icon,
      'sort_order': sortOrder,
    };
  }

  factory Category.fromMap(Map<String, dynamic> map) {
    return Category(
      name: map['name'] ?? '',
      icon: map['icon'],
      sortOrder: map['sort_order']?.toInt() ?? 0,
    );
  }

  @override
  String toString() {
    return 'Category(name: $name, icon: $icon, sortOrder: $sortOrder)';
  }
}