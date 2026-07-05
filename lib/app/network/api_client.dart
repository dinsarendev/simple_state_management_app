import 'package:simple_state_management_app/app/models/login/LoginRequest.dart';
import 'package:simple_state_management_app/app/models/login/LoginResponse.dart';
import 'package:simple_state_management_app/app/models/login/RefreshTokenRequest.dart';

abstract class ApiClient{
  Future<LoginResponse> login(LoginRequest bodyRequest);
  Future<LoginResponse> refreshToken(RefreshTokenRequest request);
  Future<dynamic> post(String url, dynamic body);
  Future<dynamic> get(String url);
}