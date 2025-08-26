import 'package:evently_hti_sun/core/resources/assets_manager.dart';
import 'package:evently_hti_sun/core/resources/colors_manager.dart';
import 'package:evently_hti_sun/core/resources/routes_manager.dart';
import 'package:evently_hti_sun/core/utils/validation_utils.dart';
import 'package:evently_hti_sun/core/widgets/custom_elevated_button.dart';
import 'package:evently_hti_sun/core/widgets/custom_text_button.dart';
import 'package:evently_hti_sun/core/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  bool securePassword = true;
  bool secureRePassword = true;
  late TextEditingController nameController ;
  late TextEditingController emailController;
  late TextEditingController passwordController ;
  late TextEditingController rePasswordController ;
  var formKey = GlobalKey<FormState>();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    nameController = TextEditingController();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    rePasswordController = TextEditingController();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    rePasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Register")),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Image.asset(ImageAssets.eventlyLogo, width: 136.w, height: 186.h),
                SizedBox(height: 24.h),
                CustomTextFormField(
                  controller: nameController,
                  validator: (input) {
                    if (input == null || input.trim().isEmpty) {
                      return "Name is required";
                    }
                    if (input.length < 4) {
                      return "Name must be at least 4 chars";
                    }
                    return null;
                  },
                  labelText: "Name",
                  prefixIcon: Icons.person,
                ),
                SizedBox(height: 16.h),
                CustomTextFormField(
                  controller: emailController,
                  validator: (input) {
                    if (input == null || input.trim().isEmpty) {
                      return "Email is required";
                    }
                    if (!ValidationUtils.isValidEmail(input)) {
                      return "Email bad format";
                    }
                    return null;
                  },
                  labelText: "E-mail",
                  prefixIcon: Icons.email_sharp,
                ),
                SizedBox(height: 16.h),
                CustomTextFormField(
                  controller: passwordController,
                  validator: (input) {
                    if(input == null || input.trim().isEmpty){
                      return "Password is required";
                    }
                    if(input.length < 6){
                      return "Password must be at least 6 chars";
                    }
                    return null;
                  },
                  isSecure: securePassword,
                  labelText: "Password",
                  prefixIcon: Icons.lock,
                  suffixIcon: IconButton(
                    onPressed: () {
                      securePassword = !securePassword;
                      setState(() {});
                    },
                    icon: Icon(
                      securePassword ? Icons.visibility_off : Icons.visibility,
                    ),
                  ),
                ),
                SizedBox(height: 16.h),
                CustomTextFormField(
                  controller: rePasswordController,
                  validator: (input) {
                    if(input == null || input.trim().isEmpty){
                      return "Plz confirm password";
                    }
                    if(input != passwordController.text){
                      return "Password doesn't match";
                    }
                    return null;
                  },
                  isSecure: secureRePassword,
                  labelText: "Re-Password",
                  prefixIcon: Icons.lock,
                  suffixIcon: IconButton(
                    onPressed: () {
                      secureRePassword = !secureRePassword;
                      setState(() {});
                    },
                    icon: Icon(
                      secureRePassword ? Icons.visibility_off : Icons.visibility,
                    ),
                  ),
                ),
                SizedBox(height: 16.h),
                CustomElevatedButton(
                  text: "Create Account",
                  onPress: _createAccount,
                ),
                SizedBox(height: 16.h,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Already have account? "),
                    CustomTextButton(text: "Login", onTap: (){
                      Navigator.pushReplacementNamed(context, RoutesManager.login);
                    })
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _createAccount() {
    if(formKey.currentState?.validate() == false)return;
    /// step1 -> check form is valid or not
    print("email created successfully");
  }
}
