import 'package:get_storage/get_storage.dart';

class UserDataLocal {

  static final storage = GetStorage();
  static const accessToken = "ACCESS_TOKEN";
  static const refreshToken = "REFRESH_TOKEN";
  static saveAccessToken(String token) {
    storage.write(accessToken, token);
  }

  static String getAccessToken() {
    return storage.read(accessToken) ?? "";
  }

  static saveRefreshAccess(String refresh) {
    storage.write(refreshToken, refresh);
  }

  static String getRefreshToken() {
    return storage.read(refreshToken);
  }

  static removeToken(){
    storage.remove(accessToken);
    storage.remove(refreshToken);
  }

}
