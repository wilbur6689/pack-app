import 'package:hive/hive.dart';

part 'family_member.g.dart';

@HiveType(typeId: 2)
class FamilyMember extends HiveObject {
  @HiveField(0)
  String name;

  @HiveField(1)
  String? color;

  @HiveField(2)
  DateTime createdAt;

  FamilyMember({
    required this.name,
    this.color,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  // Keep backward compatibility methods
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'color': color,
      'created_at': createdAt.toIso8601String(),
    };
  }

  factory FamilyMember.fromMap(Map<String, dynamic> map) {
    return FamilyMember(
      name: map['name'] ?? '',
      color: map['color'],
      createdAt: map['created_at'] != null 
          ? DateTime.parse(map['created_at']) 
          : DateTime.now(),
    );
  }

  @override
  String toString() {
    return 'FamilyMember(name: $name, color: $color, createdAt: $createdAt)';
  }
}