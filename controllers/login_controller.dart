import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../models/login_model.dart';
import '../services/login_service.dart';
import '../views/home_page.dart';

class LoginController extends GetxController {
  var username = "".obs;
  var password = "".obs;
  var isLoading = false.obs;
  final box = GetStorage();

  Future<void> login() async {
    if (username.isEmpty || password.isEmpty) {
      Get.snackbar("Error", "Fields cannot be empty");
      return;
    }

    try {
      isLoading(true);

      // call service
      final data = await LoginService.login(username.value, password.value);

      // map into model
      LoginModel login = LoginModel.fromJson(data);

      // Save token to local storage
      await box.write("token", login.token);

      // Show success snackbar with (token)
      Get.snackbar(
        "Success",
        "Token: ${login.token}",
        snackPosition: SnackPosition.BOTTOM,
        duration: Duration(seconds: 5),
      );

      Get.off(() => const HomePage());
    }
    catch (e) {
      Get.snackbar("Login Failed", e.toString());
    } finally {
      isLoading(false);
    }
  }
}
