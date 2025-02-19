import 'package:daiv/module/temple/model/local_temple.dart';
import 'package:hive/hive.dart';

class HiveHelper {
  static Box<LocalTemple> getBox() => Hive.box<LocalTemple>('localTemple');

  static Future<void> saveAudioFile(LocalTemple file) async {
    await getBox().put(file.id, file);
  }

  static List<LocalTemple> getAudioFiles() {
    return getBox().values.toList();
  }

  static LocalTemple? getAudioByDeityId(int id) {
    return getBox().get(id);
  }

  static Future<void> deleteAudioFile(int deityId) async {
    await getBox().delete(deityId);
  }
}
