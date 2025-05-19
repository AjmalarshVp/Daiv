// GENERATED CODE - DO NOT MODIFY BY HAND

import 'package:hive/hive.dart';

import 'local_temple.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class LocalTempleAdapter extends TypeAdapter<LocalTemple> {
  @override
  final int typeId = 0;

  @override
  LocalTemple read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return LocalTemple(
      id: fields[0] as int,
      beejMantraPath: fields[1] as String,
      stotraPath: fields[2] as String,
      imagePath: fields[3] as String,
      extraImagePaths: fields[4] as List<String>,
    );
  }

  @override
  void write(BinaryWriter writer, LocalTemple obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.beejMantraPath)
      ..writeByte(2)
      ..write(obj.stotraPath)
      ..writeByte(3)
      ..write(obj.imagePath)
      ..writeByte(4)
      ..write(obj.extraImagePaths);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LocalTempleAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
