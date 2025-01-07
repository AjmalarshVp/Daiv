class DynamicJsonModel {
  final Map<String, dynamic> _fields = {};

  // Add a new field to the model if the value is not null
  void addField(String key, dynamic value) {
    if (value != '') {
      _fields[key] = value;
    }
  }

  // Remove a field from the model
  void removeField(String key) {
    _fields.remove(key);
  }

  // Retrieve the JSON representation
  Map<String, dynamic> toJson() {
    return _fields;
  }

  @override
  String toString() {
    return _fields.toString();
  }
}
