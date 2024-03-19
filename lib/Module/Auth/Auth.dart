import 'package:flutter/material.dart';
import 'package:mohakma_app/Module/Auth/SigIn_Screen.dart';
import 'package:mohakma_app/Module/Auth/Sign_Up_Lawyer_Screen.dart';
import 'package:mohakma_app/Module/Auth/Sign_Up_Screen.dart';
import 'package:mohakma_app/shared/components/components.dart';

class Auth_Screen extends StatelessWidget {
  const Auth_Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body:Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            defauletButton(function: ()
            {
              navigatorto(context, SignInScreen());
            }, text: "تسحيل دخول",width: 250.0),
            SizedBox(height: 20,),
            defauletButton(function: ()
            {
              navigatorto(context, SignUpScreen());
            }, text: "انشاء حساب مواطن",width: 250.0),
            SizedBox(height: 20,),
            defauletButton(function: ()
            {
              navigatorto(context, SignUpLawyerScreen());
            }, text: "انشاء حساب محامي",width: 250.0),

          ],
        ),
      ) ,
    );
  }
}
