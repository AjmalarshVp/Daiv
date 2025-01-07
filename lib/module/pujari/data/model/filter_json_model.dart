class FilterJsonModel {
  final Map<String, dynamic> _fields = {};

  void addField(String key, dynamic value) {
    if (value != '') {
      _fields[key] = value;
    }
  }

  void removeField(String key) {
    _fields.remove(key);
  }

  Map<String, dynamic> toJson() {
    return _fields;
  }

  @override
  String toString() {
    return _fields.toString();
  }
}
