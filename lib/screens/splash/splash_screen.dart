import 'package:face_book_c14/core/app_assets.dart';
import 'package:face_book_c14/screens/login/login_screen.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  static const String routeName = '/';
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(
      Duration(seconds: 2),
      () {
        Navigator.pushReplacementNamed(
          context,
          LoginScreen.routeName,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Spacer(),
            Image.asset(
              AppAssets.logo,
              height: size.height * 0.1,
            ),
            Spacer(),
            Image.asset(
              AppAssets.brandingSplash,
              height: size.height * 0.1,
            ),
          ],
        ),
      ),
    );
  }
}
