import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mohakma_app/Module/Auth/SigIn_Screen.dart';
import 'package:velocity_x/velocity_x.dart';

import '../../styles/firebase_contes.dart';
import '../../styles/images.dart';
import '../../widgets/applogo_widget.dart';

import '../../Layout/home_screen.dart';

class SpashScreen extends StatefulWidget {
  const SpashScreen({Key? key}) : super(key: key);

  @override
  _SpashScreenState createState() => _SpashScreenState();
}

class _SpashScreenState extends State<SpashScreen> {
  changeScreen() {
    Future.delayed(Duration(seconds: 3), () {
      // Get.to(() => LoginScreen());
      auth.authStateChanges().listen((User? user) {
        if (user == null) {
          Get.to(() => SignInScreen());
        } else {
          Get.to(() => HomeScreen());
        }
      });
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    changeScreen();
    super.initState();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Vx.blue500,
      body: Center(
        child: Column(children: [
          Center(
            child: Align(
              alignment: Alignment.topLeft,
              child: Image.asset(
                icSplashBg,
                width: 300,
              ),
            ),
          ),
          20.heightBox,
          applogoWidget(),
          10.heightBox,
          "ابشر".text.bold.white.size(22).make(),
          5.heightBox,
          "الاصدار الاول".text.white.make(),
          const Spacer(),
          "@Hothyfa Alfkeeh".text.white.bold.make(),
          30.heightBox,
        ]),
      ),
    );
  }
}
