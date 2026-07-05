import 'dart:convert';

import 'package:get/get.dart';
import 'package:simple_state_management_app/app/models/login/LoginRequest.dart';
import 'package:simple_state_management_app/app/models/login/LoginResponse.dart';
import 'package:simple_state_management_app/app/models/login/RefreshTokenRequest.dart';
import 'package:simple_state_management_app/app/network/api_client.dart';
import 'package:http/http.dart' as httpClient;
import 'package:simple_state_management_app/constants/constant_uri.dart';
import 'package:simple_state_management_app/data/local/user_data_local.dart';
import 'package:simple_state_management_app/modules/startup/splash_view.dart';

class ApiClientImpl extends ApiClient {
  @override
  Future<LoginResponse> login(LoginRequest bodyRequest) async {
    LoginResponse loginResponse = LoginResponse();
    // Header
    Map<String, String> headers = {"Content-Type": "application/json"};
    // URL
    var url = Uri.parse(ConstantUri.loginPath);
    // Call to API
    var response = await httpClient.post(
      url,
      body: jsonEncode(bodyRequest.toJson()),
      headers: headers,
    );
    // Validate http status
    if (response.statusCode == 200) {
      // Mapping
      loginResponse = LoginResponse.fromJson(jsonDecode(response.body));
      return loginResponse;
    }
    return loginResponse;
  }

  @override
  Future<LoginResponse> refreshToken(RefreshTokenRequest request) async {
    LoginResponse loginResponse = LoginResponse();
    // Header
    Map<String, String> headers = {"Content-Type": "application/json"};
    // URL
    var url = Uri.parse(ConstantUri.refreshTokenPath);
    // Call to API
    var response = await httpClient.post(
      url,
      body: jsonEncode(request.toJson()),
      headers: headers,
    );
    // Validate http status
    if (response.statusCode == 200) {
      // Mapping
      loginResponse = LoginResponse.fromJson(jsonDecode(response.body));
      return loginResponse;
    }
    return loginResponse;
  }

  @override
  Future post(String url, body) async {
    var uri = Uri.parse(url);
    Map<String, String> headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer ${UserDataLocal.accessToken}",
    };
    var response = await httpClient.post(
      uri,
      body: jsonEncode(body),
      headers: headers,
    );
    if (response.statusCode == 401) {
      // refresh Token
      var refresh = await refreshToken(
        RefreshTokenRequest(refreshToken: UserDataLocal.getRefreshToken()),
      );
      if (refresh.accessToken != null) {
        UserDataLocal.saveAccessToken(refresh.accessToken!);
        UserDataLocal.saveRefreshAccess(refresh.refreshToken!);
        var retryResponse = await httpClient.post(
          uri,
          body: jsonEncode(body),
          headers: headers,
        );
        if (retryResponse.statusCode == 200) {
          return jsonDecode(response.body);
        } else {
          UserDataLocal.removeToken();
          Get.offAll(SplashView());
          return;
        }
      } else {
        UserDataLocal.removeToken();
        Get.offAll(SplashView());
        return;
      }
    } else {
      return jsonDecode(response.body);
    }
  }

  @override
  Future get(String url) async {
    dynamic responseBody;
    var uri = Uri.parse(url);
    var response = await httpClient.get(
      uri,
      headers: getHeader(UserDataLocal.accessToken),
    );
    if (response.statusCode == 200) {
      responseBody = jsonDecode(response.body);
    } else if (response.statusCode == 401) {
      // refresh Token
      var refresh = await refreshToken(
        RefreshTokenRequest(refreshToken: UserDataLocal.getRefreshToken()),
      );
      if (refresh.accessToken != null) {
        UserDataLocal.saveAccessToken(refresh.accessToken!);
        UserDataLocal.saveRefreshAccess(refresh.refreshToken!);
        var retryResponse = await httpClient.get(
          uri,
          headers: getHeader(refresh.accessToken!),
        );
        if (retryResponse.statusCode == 200) {
          responseBody = jsonDecode(retryResponse.body);
        }
      }
    }
    return responseBody;
  }

  getHeader(String token) {
    return {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };
  }
}
