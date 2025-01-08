class UserDetails {
  final String _userName;
  final String _email;
  final String _phoneNumber;
  String _currLanguage;
  String? _dob;
  String? _gender;
  String? _image;
  num? _level;
  num? _coins;

  String get name => _userName;
  String get email => _email;
  String get phoneNumber => _phoneNumber;
  String get currLanguage => _currLanguage;
  String? get dob => _dob;
  String? get gender => _gender;
  String? get image => _image;
  num? get level => _level;
  num? get coins => _coins;

  set setDob(String dob) {
    _dob = dob;
  }

  set setGender(String gender) {
    _gender = gender;
  }

  set setLevel(num level) {
    _level = level;
  }

  set setCoins(num coin) {
    _coins = coin;
  }

  set setLanguage(String lang) {
    _currLanguage = lang;
  }

  set setImage(String image) {
    _image = image;
  }

  UserDetails._internal({
    required String name,
    required String email,
    required String phoneNumber,
    required String currLanguage,
    String? image,
    String? dob,
    String? gender,
    num? level,
    num? coins,
  })  : _userName = name,
        _email = email,
        _phoneNumber = phoneNumber,
        _currLanguage = currLanguage,
        _dob = dob,
        _gender = gender,
        _level = level,
        _coins = coins,
        _image = image;

  // Singleton instance
  static UserDetails? _instance;

  static void setUserDetails({
    required String name,
    required String email,
    required String phoneNumber,
    required String currLanguage,
    String? image,
    String? dob,
    String? gender,
    num? level,
    num? coins,
  }) {
    _instance = UserDetails._internal(
      name: name,
      email: email,
      phoneNumber: phoneNumber,
      currLanguage: currLanguage,
      dob: dob,
      gender: gender,
      level: level,
      coins: coins,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'User Name': _userName,
      'User Number': _phoneNumber,
      'User Email': _email,
      'User Language': _currLanguage,
      'User DOB': _dob,
      'User Gender': _gender,
      'User Level': _level,
      'User Coins': _coins,
    };
  }

  static UserDetails? get instance => _instance;
}
