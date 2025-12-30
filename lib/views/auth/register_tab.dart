import 'package:airbnb_v1/controllers/auth_controler.dart';
import 'package:airbnb_v1/controllers/register_controller.dart';
import 'package:flutter/material.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';


class RegisterTab extends StatelessWidget {
  const RegisterTab({super.key});

  @override
  Widget build(BuildContext context) {
    var  formkey = GlobalKey<FormState>();
    AuthController controllera = Get.put(AuthController());
    RegisterController controller = Get.put(RegisterController());
    return SingleChildScrollView(
      padding: const EdgeInsets.all(30.0),
      child: Form(
        key: formkey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,

          children: <Widget>[
            TextFormField(
              controller: controller.firstNameController,
              keyboardType: TextInputType.text,
              validator:
                  FormBuilderValidators.required(), // Use the passed validator function
              decoration: InputDecoration(labelText: 'First Name'),
              onChanged: (value) {
                formkey.currentState!.validate();
              },
            ),
            SizedBox(height: 20),
            TextFormField(
              onChanged: (value) {
                formkey.currentState!.validate();
              },
              controller: controller.lastNameController,
              keyboardType: TextInputType.text,
              validator:
                  FormBuilderValidators.required(), // Use the passed validator function
              decoration: InputDecoration(labelText: 'Last Name'),
            ),
            SizedBox(height: 20),

            TextFormField(
              onChanged: (value) {
                formkey.currentState!.validate();
              },
              controller: controller.emailController,
              keyboardType: TextInputType.emailAddress,
              validator: FormBuilderValidators.email(
                errorText: 'This must be a valid email address.',
                checkNullOrEmpty: false,
              ), // Use the passed validator function
              decoration: InputDecoration(
                labelText: 'Email (Optional)',
                prefixIcon: Icon(Icons.mail_outlined, color: Colors.grey),
              ),
            ),
            SizedBox(height: 20),
            TextFormField(
              controller: controller.phoneController,
              keyboardType: TextInputType.number,
              validator: FormBuilderValidators.phoneNumber(
                errorText: 'This must be a phone number.',
                checkNullOrEmpty: true,
              ), // Use the passed validator function
              decoration: InputDecoration(
                labelText: 'Phone',
                prefixIcon: Icon(Icons.phone_outlined, color: Colors.grey),
              ),
            ),
            SizedBox(height: 20),
            Obx(() {
              return TextFormField(
                onChanged: (value) {
                formkey.currentState!.validate();
              },
                controller: controller.passwordController,
                validator: FormBuilderValidators.password(),
                obscureText: !controllera.isPasswordVisible.value,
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
                      controllera.isPasswordVisible.value
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                      color: Colors.grey,
                    ),
                    // 5. Call the toggle method on button press
                    onPressed: controllera.togglePasswordVisibility,
                  ),
                ),
              );
            }),
            const SizedBox(height: 20),
            // TextFormField(
            //   onChanged: (value) {
            //     formkey.currentState!.validate();
            //   },
            //   controller: controller.dateController,
            //   keyboardType: TextInputType.emailAddress,
            //   validator: FormBuilderValidators.required(
            //     errorText: 'This must be a valid date yyyy-mm-dd.',
            //     checkNullOrEmpty: true,
            //   ), // Use the passed validator function
            //   decoration: InputDecoration(
            //     labelText: 'Date (yyyy-mm-dd)',
            //     prefixIcon: Icon(
            //       Icons.calendar_today_rounded,
            //       color: Colors.grey,
            //     ),
            //   ),
            // ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Your Birthday"),
                SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () async {
                      DateTime? newdate = await showDatePicker(
                        context: context,
                        initialDate: controllera.Birthday.value,
                        firstDate: DateTime(1800),
                        lastDate: DateTime(3000),
                      );
                      if (newdate != null) {
                        controllera.Birthday.value = newdate;
                        controllera.dateIsEmpty.value =
                            !controllera.dateIsEmpty.value;
                            String date="${newdate.year}-${newdate.month}-${newdate.day}";
                        controller.dateController.text=date;
                      }
                    },
                    child: Obx(() {
                      return Text(
                        controllera.dateIsEmpty.value
                            ? 'Select Date'
                            : '${controllera.Birthday.value.day}/${controllera.Birthday.value.month}/${controllera.Birthday.value.year}',
                      );
                    }),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20,),
            Row(
              children: [
                Text('import a personal image'),
                SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () async {
                      await controller.pickProfileImage();
                    },
                    child: Icon(Icons.upload),
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Text('import your ID image'),
                SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () async {
                      await controller.pickIdImage();
                    },
                    child: Icon(Icons.upload),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),
            Obx(
              () => controller.isLoading.value
                  ? Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: CircularProgressIndicator(color: const Color.fromARGB(255, 255, 0, 85),),
                  )
                  : ElevatedButton(
                      onPressed: controller.register,
                        
                      
                      style: ElevatedButton.styleFrom(
                        foregroundColor: Colors.white,
                        backgroundColor: const Color.fromARGB(255, 255, 64, 93),
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 5,
                      ),
                      child: Text(
                        'REGISTER ',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
            ),

            // const Center(
            //   child: Text(
            //     "OR",
            //     style: TextStyle(color: Colors.grey, fontSize: 16),
            //   ),
            // ),
            // const SizedBox(height: 30),
            // const GoogleSignInButton(),
          ],
        ),
      ),
    );
  }
}

// class PasswordController extends GetxController {
//   var isPasswordVisible = false.obs;
//   void togglePasswordVisibility() {
//     isPasswordVisible.value = !isPasswordVisible.value;
//   }
// }
