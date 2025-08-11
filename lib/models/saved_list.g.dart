// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'saved_list.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SavedListAdapter extends TypeAdapter<SavedList> {
  @override
  final int typeId = 4;

  @override
  SavedList read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SavedList(
      familyMemberName: fields[0] as String,
      savedAt: fields[1] as DateTime,
      notes: fields[2] as String?,
      packedItems: (fields[3] as List).cast<String>(),
    );
  }

  @override
  void write(BinaryWriter writer, SavedList obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.familyMemberName)
      ..writeByte(1)
      ..write(obj.savedAt)
      ..writeByte(2)
      ..write(obj.notes)
      ..writeByte(3)
      ..write(obj.packedItems);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SavedListAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
