enum Environment {
  development,
  staging,
  production,
}


class AppConfig {
  static const Environment _env = Environment.development;

  static String get baseUrl {
    switch (_env) {
      case Environment.development:
        return "http://13.127.82.162:9095/";
      case Environment.staging:
        return "http://13.233.123.69:9095/";
      case Environment.production:
        return "https://adminapi.daiv.co.in/";
    }
  }
}
