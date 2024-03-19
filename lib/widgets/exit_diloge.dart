import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:mohakma_app/styles/consts.dart';

import 'our_buttonss.dart';

Widget exitDiloge() {
  return Dialog(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        "تاكيد".text.fontFamily(bold).size(18).color(darkFontGrey).make(),
        Divider(),
        10.heightBox,
        "هل انت متاكد من الخروج".text.size(16).color(darkFontGrey).make(),
        10.heightBox,
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ourBouttoms(
                color: Vx.blue500,
                onPress: () {
                  SystemNavigator.pop();
                },
                textcolor: whiteColor,
                title: 'نعم'),
            ourBouttoms(
                color: Vx.blue500,
                onPress: () {
                  Get.back();
                },
                textcolor: whiteColor,
                title: 'لا'),
          ],
        ),
      ],
    ).box.color(lightGrey).padding(EdgeInsets.all(12)).roundedSM.make(),
  );
}
