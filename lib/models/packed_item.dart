class PackedItem {
  final int? id;
  final int userListId;
  final int itemId;
  final bool isPacked;
  final bool isHidden;
  final DateTime? packedAt;
  final int? customQuantity;
  final String? notes;
  
  // Joined data from related tables
  final String itemName;
  final String categoryName;
  final String? categoryIcon;
  final int defaultQuantity;
  final bool isEssential;

  PackedItem({
    this.id,
    required this.userListId,
    required this.itemId,
    this.isPacked = false,
    this.isHidden = false,
    this.packedAt,
    this.customQuantity,
    this.notes,
    required this.itemName,
    required this.categoryName,
    this.categoryIcon,
    this.defaultQuantity = 1,
    this.isEssential = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'user_list_id': userListId,
      'item_id': itemId,
      'is_packed': isPacked ? 1 : 0,
      'is_hidden': isHidden ? 1 : 0,
      'packed_at': packedAt?.toIso8601String(),
      'custom_quantity': customQuantity,
      'notes': notes,
    };
  }

  factory PackedItem.fromMap(Map<String, dynamic> map) {
    return PackedItem(
      id: map['id']?.toInt(),
      userListId: map['user_list_id']?.toInt() ?? 0,
      itemId: map['item_id']?.toInt() ?? 0,
      isPacked: (map['is_packed'] ?? 0) == 1,
      isHidden: (map['is_hidden'] ?? 0) == 1,
      packedAt: map['packed_at'] != null 
          ? DateTime.parse(map['packed_at']) 
          : null,
      customQuantity: map['custom_quantity']?.toInt(),
      notes: map['notes'],
      itemName: map['item_name'] ?? '',
      categoryName: map['category_name'] ?? '',
      categoryIcon: map['category_icon'],
      defaultQuantity: map['default_quantity']?.toInt() ?? 1,
      isEssential: (map['is_essential'] ?? 0) == 1,
    );
  }

  PackedItem copyWith({
    int? id,
    int? userListId,
    int? itemId,
    bool? isPacked,
    bool? isHidden,
    DateTime? packedAt,
    int? customQuantity,
    String? notes,
    String? itemName,
    String? categoryName,
    String? categoryIcon,
    int? defaultQuantity,
    bool? isEssential,
  }) {
    return PackedItem(
      id: id ?? this.id,
      userListId: userListId ?? this.userListId,
      itemId: itemId ?? this.itemId,
      isPacked: isPacked ?? this.isPacked,
      isHidden: isHidden ?? this.isHidden,
      packedAt: packedAt ?? this.packedAt,
      customQuantity: customQuantity ?? this.customQuantity,
      notes: notes ?? this.notes,
      itemName: itemName ?? this.itemName,
      categoryName: categoryName ?? this.categoryName,
      categoryIcon: categoryIcon ?? this.categoryIcon,
      defaultQuantity: defaultQuantity ?? this.defaultQuantity,
      isEssential: isEssential ?? this.isEssential,
    );
  }

  /// Get the effective quantity (custom quantity if set, otherwise default)
  int get effectiveQuantity => customQuantity ?? defaultQuantity;

  /// Check if this item has been modified from its default state
  bool get isModified => isPacked || isHidden || customQuantity != null;

  /// Get a display-friendly packed date string
  String get packedDateString {
    if (packedAt == null) return '';
    final now = DateTime.now();
    final difference = now.difference(packedAt!);
    
    if (difference.inDays == 0) {
      return 'Today at ${packedAt!.hour.toString().padLeft(2, '0')}:${packedAt!.minute.toString().padLeft(2, '0')}';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    } else {
      return '${packedAt!.day}/${packedAt!.month}/${packedAt!.year}';
    }
  }

  /// Get completion percentage for a group of items
  static double getCompletionPercentage(List<PackedItem> items) {
    if (items.isEmpty) return 0.0;
    final packedCount = items.where((item) => item.isPacked && !item.isHidden).length;
    final totalCount = items.where((item) => !item.isHidden).length;
    return totalCount > 0 ? packedCount / totalCount : 0.0;
  }

  /// Filter items by category
  static List<PackedItem> filterByCategory(List<PackedItem> items, String categoryName) {
    return items.where((item) => item.categoryName == categoryName).toList();
  }

  /// Filter packed items
  static List<PackedItem> filterPacked(List<PackedItem> items) {
    return items.where((item) => item.isPacked && !item.isHidden).toList();
  }

  /// Filter unpacked items
  static List<PackedItem> filterUnpacked(List<PackedItem> items) {
    return items.where((item) => !item.isPacked && !item.isHidden).toList();
  }

  /// Filter essential items
  static List<PackedItem> filterEssential(List<PackedItem> items) {
    return items.where((item) => item.isEssential && !item.isHidden).toList();
  }

  /// Filter visible items (not hidden)
  static List<PackedItem> filterVisible(List<PackedItem> items) {
    return items.where((item) => !item.isHidden).toList();
  }

  /// Group items by category
  static Map<String, List<PackedItem>> groupByCategory(List<PackedItem> items) {
    final grouped = <String, List<PackedItem>>{};
    for (final item in items) {
      if (!grouped.containsKey(item.categoryName)) {
        grouped[item.categoryName] = [];
      }
      grouped[item.categoryName]!.add(item);
    }
    return grouped;
  }

  @override
  String toString() {
    return 'PackedItem(id: $id, itemName: $itemName, isPacked: $isPacked, categoryName: $categoryName)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PackedItem &&
        other.id == id &&
        other.userListId == userListId &&
        other.itemId == itemId;
  }

  @override
  int get hashCode {
    return id.hashCode ^ userListId.hashCode ^ itemId.hashCode;
  }
}