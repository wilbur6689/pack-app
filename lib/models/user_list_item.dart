import 'package:hive/hive.dart';

part 'user_list_item.g.dart';

@HiveType(typeId: 3)
class UserListItem extends HiveObject {
  @HiveField(0)
  String familyMemberName; // Changed from userListId to familyMemberName

  @HiveField(1)
  String itemName;

  @HiveField(2)
  String categoryName;

  @HiveField(3)
  bool isPacked;

  @HiveField(4)
  bool isHidden;

  @HiveField(5)
  DateTime? packedAt;

  @HiveField(6)
  int? customQuantity;

  UserListItem({
    required this.familyMemberName,
    required this.itemName,
    required this.categoryName,
    this.isPacked = false,
    this.isHidden = false,
    this.packedAt,
    this.customQuantity,
  });

  // Keep backward compatibility methods
  Map<String, dynamic> toMap() {
    return {
      'family_member_name': familyMemberName,
      'item_name': itemName,
      'category_name': categoryName,
      'is_packed': isPacked ? 1 : 0,
      'is_hidden': isHidden ? 1 : 0,
      'packed_at': packedAt?.toIso8601String(),
      'custom_quantity': customQuantity,
    };
  }

  factory UserListItem.fromMap(Map<String, dynamic> map) {
    return UserListItem(
      familyMemberName: map['family_member_name'] ?? '',
      itemName: map['item_name'] ?? '',
      categoryName: map['category_name'] ?? '',
      isPacked: (map['is_packed'] ?? 0) == 1,
      isHidden: (map['is_hidden'] ?? 0) == 1,
      packedAt: map['packed_at'] != null 
          ? DateTime.parse(map['packed_at']) 
          : null,
      customQuantity: map['custom_quantity']?.toInt(),
    );
  }

  UserListItem copyWith({
    String? familyMemberName,
    String? itemName,
    String? categoryName,
    bool? isPacked,
    bool? isHidden,
    DateTime? packedAt,
    int? customQuantity,
  }) {
    return UserListItem(
      familyMemberName: familyMemberName ?? this.familyMemberName,
      itemName: itemName ?? this.itemName,
      categoryName: categoryName ?? this.categoryName,
      isPacked: isPacked ?? this.isPacked,
      isHidden: isHidden ?? this.isHidden,
      packedAt: packedAt ?? this.packedAt,
      customQuantity: customQuantity ?? this.customQuantity,
    );
  }

  @override
  String toString() {
    return 'UserListItem(familyMemberName: $familyMemberName, itemName: $itemName, categoryName: $categoryName, isPacked: $isPacked)';
  }
}