import 'package:face_book_c14/core/app_assets.dart';
import 'package:face_book_c14/core/app_colors.dart';
import 'package:face_book_c14/core/widgets/custom_text_form_field.dart';
import 'package:face_book_c14/screens/home/home_screen.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  static const routeName = '/login';
  LoginScreen({super.key});
  final GlobalKey<FormState> formKey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Spacer(flex: 1),
                Image.asset(
                  AppAssets.logo,
                  height: size.height * 0.1,
                ),
                Spacer(flex: 1),
                CustomTextFormField(
                  hintText: 'Mobile Number or Email Address',
                ),
                SizedBox(height: 10),
                CustomTextFormField(
                  hintText: 'Password',
                  isPassword: true,
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    fixedSize: Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    backgroundColor: AppColor.blue,
                    foregroundColor: AppColor.white,
                  ),
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      // Todo: nav to home screen

                      Navigator.of(context)
                          .pushReplacementNamed(HomeScreen.routeName);
                    }
                  },
                  child: Text(
                    'Login',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                SizedBox(height: 20),
                TextButton(
                    onPressed: () {},
                    child: Text(
                      'Forgotten Password ?',
                      style: TextStyle(
                        color: AppColor.grey,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    )),
                Spacer(
                  flex: 2,
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(
                      color: AppColor.blue,
                      width: 1,
                    ),
                  )),
                  onPressed: () {},
                  child: Text(
                    'Create New Account',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: AppColor.blue,
                    ),
                  ),
                ),
                Image.asset(
                  AppAssets.metaImage,
                  height: size.height * 0.1,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
