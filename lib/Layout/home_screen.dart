import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:material_symbols_icons/material_symbols_icons.dart';
import 'package:mohakma_app/Layout/home.dart';
import 'package:mohakma_app/Modle/profile/profile_screen.dart';
import 'package:mohakma_app/shared/Cubit/Comp_Cubit/comp_cubit.dart';
import 'package:mohakma_app/styles/firebase_contes.dart';
import 'package:velocity_x/velocity_x.dart';

import '../controller/home_controller.dart';
import '../styles/colors.dart';
import '../styles/strings.dart';
import '../widgets/exit_diloge.dart';

import '../Module/home_screen.dart';



class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var controller = Get.put(HomeController());
    var navberItem = [
      BottomNavigationBarItem(
          icon: Icon(
            Symbols.home,
            size: 30,
          ),
          label: home),
      BottomNavigationBarItem(
          icon: Icon(
            Icons.category,
            size: 30,
          ),
          label: "الخدمات"),
      BottomNavigationBarItem(
          icon: Icon(
            Symbols.service_toolbox,
            size: 30,
          ),
          label: "الطلبات"),
      BottomNavigationBarItem(
          icon: Icon(
            Symbols.person,
            size: 30,
          ),
          label: account),
    ];
    var navbarbody = [
      Home(),
      HomeScreens(),
      HomeScreens(),
      UserView(userId: currentUser!.uid),
    ];
    return WillPopScope(
      onWillPop: () async {
        showDialog(
            context: context,
            builder: (context) => exitDiloge(),
            barrierDismissible: false);
        return false;
      },
      child: BlocProvider(
        create: (context) => CompCubit()..getUser(),
        child: BlocConsumer<CompCubit, CompState>(
          listener: (context, state) {
            // TODO: implement listener
          },
          builder: (context, state) {
            return Scaffold(
              body: Column(
                children: [
                  Obx(() =>
                      Expanded(
                          child: navbarbody.elementAt(
                              controller.currentNavIndex.value)))
                ],
              ),
              bottomNavigationBar: Obx(() =>
                  Container(
                    height: 70,
                    decoration: BoxDecoration(
                      color: whiteColor,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(25),
                        topRight: Radius.circular(25),
                      ),
                    ),
                    child: Container(
                      child: BottomNavigationBar(
                        currentIndex: controller.currentNavIndex.value,
                        selectedItemColor: Vx.green600,
                        type: BottomNavigationBarType.fixed,
                        backgroundColor: whiteColor,
                        items: navberItem,
                        onTap: (value) {
                          controller.currentNavIndex.value = value;
                        },
                      ),
                    ),
                  ).box.outerShadowLg.shadowLg.roundedFull.make()),
            );
          },
        ),
      ),
    );
  }
}
