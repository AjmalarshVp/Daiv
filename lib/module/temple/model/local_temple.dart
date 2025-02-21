import 'package:hive/hive.dart';

part 'local_temple.g.dart';

@HiveType(typeId: 0)
class LocalTemple extends HiveObject {
  @HiveField(0)
  int id;

  @HiveField(1)
  String beejMantraPath;

  @HiveField(2)
  String stotraPath;

  @HiveField(3)
  String imagePath;

  LocalTemple({
    required this.id,
    required this.beejMantraPath,
    required this.stotraPath,
    required this.imagePath,
  });
}
