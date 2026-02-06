import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/login_controller.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});
  final controller = Get.put(LoginController());

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [

            TextField(
              decoration: const InputDecoration(labelText: "Username"),
              onChanged: (val) => controller.username.value = val,
            ),

            const SizedBox(height: 15),

            TextField(
              decoration: const InputDecoration(labelText: "Password"),
              obscureText: true,
              onChanged: (val) => controller.password.value = val,
            ),

            const SizedBox(height: 25),

            Obx(() => ElevatedButton(
              onPressed: controller.isLoading.value ? null : controller.login,
              child: controller.isLoading.value
                  ? const CircularProgressIndicator()
                  : const Text("Login"),
            )),
          ],
        ),
      ),
    );
  }
}
