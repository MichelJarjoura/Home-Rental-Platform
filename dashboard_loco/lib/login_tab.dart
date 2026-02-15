
import 'package:dashboard_loco/auth_controler.dart';
import 'package:dashboard_loco/login_controller.dart';
import 'package:flutter/material.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:get/get.dart';

class LoginTab extends StatelessWidget {
  const LoginTab({super.key});

  @override
  Widget build(BuildContext context) {
    final formkey = GlobalKey<FormState>();
    final AuthController co = Get.put(AuthController());
    final LoginController controller = Get.put(LoginController());
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(30.0),
        child: Form(
          key: formkey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              const SizedBox(height: 20),
              Obx(() {
                return co.using_email.value
                    ? TextFormField(
                        onChanged: (value) {
                          formkey.currentState!.validate();
                        },
                        controller: controller.phoneController,
                        keyboardType: TextInputType.emailAddress,
                        validator: FormBuilderValidators.email(
                          errorText: 'This must be a valid email address.',
                          checkNullOrEmpty: false,
                        ), // Use the passed validator function
                        decoration: InputDecoration(
                          labelText: 'Email (Optional)',
                          prefixIcon: Icon(
                            Icons.mail_outlined,
                            color: Colors.grey,
                          ),
                        ),
                      )
                    : TextFormField(
                        controller: controller.phoneController,
                        keyboardType: TextInputType.number,
                        validator: FormBuilderValidators.phoneNumber(
                          errorText: 'This must be a phone number.',
                          checkNullOrEmpty: true,
                        ), // Use the passed validator function
                        decoration: InputDecoration(
                          labelText: 'Phone',
                          prefixIcon: Icon(
                            Icons.phone_outlined,
                            color: Colors.grey,
                          ),
                        ),
                      );
              }),
      
              const SizedBox(height: 20),
              Obx(() {
                return TextFormField(
                  onChanged: (value) {
                    formkey.currentState!.validate();
                  },
                  controller: controller.passwordController,
                  validator: FormBuilderValidators.required(),
                  obscureText: !co.isPasswordVisible.value,
                  decoration: InputDecoration(
                    labelText: 'Password',
                    prefixIcon: const Icon(
                      Icons.lock_outline,
                      color: Colors.grey,
                    ),
      
                    // 4. Suffix Icon Button
                    suffixIcon: IconButton(
                      // Use the reactive state to select the correct icon
                      icon: Icon(
                        co.isPasswordVisible.value
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        color: Colors.grey,
                      ),
                      // 5. Call the toggle method on button press
                      onPressed: co.togglePasswordVisibility,
                    ),
                  ),
                );
              }),
              // const SizedBox(height: 10),
              // Align(
              //   alignment: Alignment.centerRight,
              //   child: TextButton(
              //     onPressed: () {
              //       // Logic for Forgot Password goes here
              //     },
              //     child: const Text(
              //       'Forgot Password?',
              //       style: TextStyle(
              //         color: Colors.teal,
              //         fontWeight: FontWeight.w600,
              //       ),
              //     ),
              //   ),
              // ),
              const SizedBox(height: 30),
              Obx(
                () => controller.isLoading.value
                    ? CircularProgressIndicator(color: Colors.deepOrangeAccent)
                    : ElevatedButton(
                        onPressed: controller.login,
                        style: ElevatedButton.styleFrom(
                          foregroundColor: Colors.white,
                          backgroundColor: Color(0xFFE11D48),
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 5,
                        ),
                        child: Text(
                          'LOGIN',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
              ),
              const SizedBox(height: 30),
              // const Center(
              //   child: Text(
              //     "OR",
              //     style: TextStyle(color: Colors.grey, fontSize: 16),
              //   ),
              // ),
              // Obx(() {
              //   return TextButton(
              //     onPressed: () {
              //       c.toggle_input();
              //     },
              //     child: Text(
              //       c.using_email.value
              //           ? 'Log in using Phone Number'
              //           : 'Log in using email',
              //       style: const TextStyle(
              //         color: Colors.teal,
              //         fontWeight: FontWeight.w600,
              //       ),
              //     ),
              //   );
              // }),
      
              // const GoogleSignInButton(),
            ],
          ),
        ),
      ),
    );
  }
}
