import 'package:flutter/material.dart';
import 'package:velocity_x/velocity_x.dart';

Widget ourBouttoms({onPress, color, textcolor, String? title}) {
  return ElevatedButton(
      style: ElevatedButton.styleFrom(
        primary: color,
        padding: EdgeInsets.all(12),
      ),
      onPressed: onPress,
      child: title!.text.color(textcolor).bold.make());
}
