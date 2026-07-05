import 'package:get/get.dart';
import 'package:simple_state_management_app/data/local/user_data_local.dart';
import 'package:simple_state_management_app/modules/auth/login_view.dart';
import 'package:simple_state_management_app/modules/post/post_view.dart';
import 'package:simple_state_management_app/screens/product/product_screen.dart';

class SplashController extends GetxController {
  var loadingTitle = "Loading".obs;
  @override
  void onInit() {
    super.onInit();
    _checkToken();
  }

  _checkToken() async {
    await Future.delayed(Duration(seconds: 3));
    if (UserDataLocal.getAccessToken() == "") {
      Get.offAll(LoginView());
    } else {
      Get.offAll(PostView());
    }
  }

}
