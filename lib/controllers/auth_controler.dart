import 'package:get/get.dart';

class AuthController extends GetxController {
  var using_email = false.obs;
  void toggle_input() {
    using_email.value = !using_email.value;
  }

  var birthday = DateTime(2025).obs;
  var dateIsEmpty = true.obs;
  var isPasswordVisible = false.obs;
  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }
}
