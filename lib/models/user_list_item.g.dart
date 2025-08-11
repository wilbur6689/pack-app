// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_list_item.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class UserListItemAdapter extends TypeAdapter<UserListItem> {
  @override
  final int typeId = 3;

  @override
  UserListItem read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return UserListItem(
      familyMemberName: fields[0] as String,
      itemName: fields[1] as String,
      categoryName: fields[2] as String,
      isPacked: fields[3] as bool,
      isHidden: fields[4] as bool,
      packedAt: fields[5] as DateTime?,
      customQuantity: fields[6] as int?,
    );
  }

  @override
  void write(BinaryWriter writer, UserListItem obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.familyMemberName)
      ..writeByte(1)
      ..write(obj.itemName)
      ..writeByte(2)
      ..write(obj.categoryName)
      ..writeByte(3)
      ..write(obj.isPacked)
      ..writeByte(4)
      ..write(obj.isHidden)
      ..writeByte(5)
      ..write(obj.packedAt)
      ..writeByte(6)
      ..write(obj.customQuantity);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserListItemAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
