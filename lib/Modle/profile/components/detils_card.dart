import 'package:flutter/material.dart';
import 'package:velocity_x/velocity_x.dart';

import '../../../styles/colors.dart';

Widget detilsCard({width, String? count, String? title}) {
  return Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      count!.text.bold.color(darkFontGrey).size(16).make(),
      5.heightBox,
      title!.text.color(darkFontGrey).make(),
    ],
  ).box.height(70).white.rounded.width(width).padding(EdgeInsets.all(4)).make();
}
