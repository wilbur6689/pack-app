import 'package:hive/hive.dart';

part 'saved_list.g.dart';

@HiveType(typeId: 4)
class SavedList extends HiveObject {
  @HiveField(0)
  String familyMemberName;

  @HiveField(1)
  DateTime savedAt;

  @HiveField(2)
  String? notes;

  @HiveField(3)
  List<String> packedItems; // List of item names that were packed

  SavedList({
    required this.familyMemberName,
    required this.savedAt,
    this.notes,
    required this.packedItems,
  });

  Map<String, dynamic> toMap() {
    return {
      'family_member_name': familyMemberName,
      'saved_at': savedAt.toIso8601String(),
      'notes': notes,
      'packed_items': packedItems,
    };
  }

  factory SavedList.fromMap(Map<String, dynamic> map) {
    return SavedList(
      familyMemberName: map['family_member_name'] ?? '',
      savedAt: map['saved_at'] != null 
          ? DateTime.parse(map['saved_at']) 
          : DateTime.now(),
      notes: map['notes'],
      packedItems: List<String>.from(map['packed_items'] ?? []),
    );
  }

  @override
  String toString() {
    return 'SavedList(familyMemberName: $familyMemberName, savedAt: $savedAt, packedItems: ${packedItems.length})';
  }
}