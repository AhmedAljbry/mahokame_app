import 'package:flutter/material.dart';
import 'package:velocity_x/velocity_x.dart';

import '../styles/colors.dart';

Widget homeButtons({width, height, icon, String? title, onPress}) {
  return Expanded(
      child: Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Image.asset(
        icon,
        width: 26,
      ),
      10.heightBox,
      title!.text.semiBold.color(darkFontGrey).make(),
    ],
  )).box.rounded.size(width, height).white.make();
}
