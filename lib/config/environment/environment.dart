const env = String.fromEnvironment('env');
class Environment {
  static String get baseUrl {
    switch (env) {
      case 'dev':
        return 'http://13.127.82.162:9095/';
      case 'uat':
        return 'http://13.233.123.69:9095/';
      case 'prod':
        return 'https://adminapi.daiv.co.in/';
      case "loadServer":
        return "http://13.127.82.162:9095/";
      default:
        return 'http://13.233.123.69:9095/';
    }
  }
}
