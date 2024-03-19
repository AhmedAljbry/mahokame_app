import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:mohakma_app/shared/services/eight_service_screen.dart';
import 'package:mohakma_app/shared/services/five_service_screen.dart';
import 'package:mohakma_app/shared/services/four_service_screen.dart';
import 'package:mohakma_app/shared/services/one_service_screen.dart';
import 'package:mohakma_app/shared/services/seven_service_screen.dart';
import 'package:mohakma_app/shared/services/six_service_screen.dart';
import 'package:mohakma_app/shared/services/three_service_screen.dart';
import 'package:mohakma_app/shared/services/tow_service_screen.dart';
import 'package:mohakma_app/styles/consts.dart';

import '../../shared/services/nighn_service_screen.dart';
import '../../styles/list.dart';
import '../../styles/strings.dart';
import '../../widgets/bg_widget.dart';


class CategoryScreen extends StatefulWidget {
  const CategoryScreen({Key? key}) : super(key: key);

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  @override
  Widget build(BuildContext context) {
    const c = [
      OneServiceScreen(),
      TowServiceScreen(),
      ThreeServiceScreen(),
      FourServiceScreen(),
      FiveServiceScreen(),
      SixServiceScreen(),
      SevenServiceScreen(),
      EightServiceScreen(),
      NighnServiceScreen()
    ];

    return bgWidgets(
        child: Scaffold(
      appBar: AppBar(
        title: categories.text.bold.make(),
        backgroundColor: whiteColor,
        shadowColor: Vx.black,
        elevation: 1,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          color: Colors.transparent,
          height: 610,
          padding: EdgeInsets.all(12),
          child: ListView.builder(
              itemCount: 9,
              itemBuilder: (context, index) {
                return Container(
                  height: 50,
                  child: ListTile(
                    leading: Image.asset(
                      catagresImage[index],
                      height: 50,
                      width: 50,
                      fit: BoxFit.fill,
                    ),
                    title:
                        categoriesList[index].text.color(darkFontGrey).make(),
                    onTap: () {
                      Get.to(() => c[index].toString());
                    },
                    trailing: Icon(
                      Icons.arrow_forward_outlined,
                      color: Color.fromARGB(255, 4, 148, 57),
                    ),
                  )
                      .box
                      .roundedSM
                      .margin(EdgeInsets.only(bottom: 5))
                      .outerShadow
                      .color(whiteColor)
                      .margin(EdgeInsets.only(bottom: 10))
                      .make(),
                );
              }),
        ),
      ),
    ));
  }
}
