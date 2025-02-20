import 'package:daiv/module/temple/model/local_temple.dart';
import 'package:hive/hive.dart';

class HiveHelper {
  static Box<LocalTemple> getBox() => Hive.box<LocalTemple>('localTemple');
  static final Box<List<int>> _selectionBox =
      Hive.box<List<int>>('selectionBox');

  static Future<void> saveFile(LocalTemple file) async {
    await getBox().put(file.id, file);
  }

  static List<LocalTemple> getFile() {
    return getBox().values.toList();
  }

  static LocalTemple? getFileByDeityId(int id) {
    return getBox().get(id);
  }

  static Future<void> deleteFileByDeityId(int deityId) async {
    await getBox().delete(deityId);
  }

  static Future<void> clearAllFiles() async {
    await getBox().clear();
  }

  static Future<void> saveSelectedDeities(List<int> selectedIds) async {
    await _selectionBox.put('selectedDeities', selectedIds);
  }

  static List<LocalTemple> getSelectedFiles() {
    List<int> selectedIds =
        _selectionBox.get('selectedDeities', defaultValue: [])!;
    return getBox()
        .values
        .where((file) => selectedIds.contains(file.id))
        .toList();
  }
}
