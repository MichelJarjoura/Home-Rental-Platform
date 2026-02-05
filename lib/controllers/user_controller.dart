import 'package:get/get.dart';

import '../models/user_model.dart';


class UserController extends GetxController {
  // Observable user object
  Rx<UserModel?> user = Rx<UserModel?>(null);

  RxString token = ''.obs;

  void setUser(UserModel newUser, String newToken) {
    user.value = newUser;
    token.value = newToken;
  }

  void clear() {
    user.value = null;
    token.value = '';
  }
}
