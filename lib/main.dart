import 'dart:math';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:mohakma_app/Module/Auth/Auth.dart';
import 'package:mohakma_app/Module/Auth/SigIn_Screen.dart';
import 'package:mohakma_app/Module/Auth/Sign_Up_Lawyer_Screen.dart';
import 'package:mohakma_app/Module/Auth/Sign_Up_Screen.dart';
import 'package:mohakma_app/Module/Lawyer/User_Lawyer_Screen.dart';
import 'package:mohakma_app/Module/Message/LawyerMessage.dart';
import 'package:mohakma_app/Module/comp_invi/Comp_invi.dart';
import 'package:mohakma_app/MyBlocObserver.dart';
import 'package:mohakma_app/Layout/home_screen.dart';
import 'package:mohakma_app/Module/home_screen.dart';
import 'package:mohakma_app/shared/components/constants.dart';
import 'package:mohakma_app/shared/network/SharedPrefnale/Cach_Halper.dart';
import 'package:mohakma_app/styles/colors.dart';




Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer = MyBlocObserver();
  await Firebase.initializeApp(
      options: FirebaseOptions(
          apiKey: "AIzaSyAqA3Ua6kBn5jYylN976iLczmCdrS1o1fA",
          appId: "1:1045245490300:android:a89269bd3f4e99785085f9",
          messagingSenderId: "1045245490300",
          projectId: "rcsmobile-a1085",
      storageBucket: "rcsmobile-a1085.appspot.com")
  );
  await Cach_Halper.init();
  Bloc.observer = MyBlocObserver();
  uId=Cach_Halper.getdata(key: 'uId');
  Widget widget;


  print(uId);
    if(uId!=null)
    {
      widget=Comp_Invi();
    }
    else
    {
      widget=Auth_Screen();
    }
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown
  ]).then((_) {
    runApp(MyApp(wigetstate: widget,));
  });

}

class MyApp extends StatelessWidget {
  Widget wigetstate;
  MyApp({required this.wigetstate});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
     theme:  ThemeData(
        scaffoldBackgroundColor: Colors.transparent,
        appBarTheme: const AppBarTheme(
            backgroundColor: Colors.transparent,
            scrolledUnderElevation: 0,
            shadowColor: Colors.transparent,
            iconTheme: IconThemeData(color: darkFontGrey)),
        fontFamily: 'm',
        bottomNavigationBarTheme: BottomNavigationBarThemeData(
          backgroundColor: Colors.white,
          elevation: 10,
          showUnselectedLabels: true,
        ),
      ),
      textDirection: TextDirection.rtl,
      home:HomeScreen(),
    );
  }
}

