import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mohakma_app/styles/consts.dart';

Widget customTextFild({
  String? title,
  String? hint,
  controller,
  isPass,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      title!.text.black.bold
          .color(Colors.black)
          .size(14)
          .make()
          .box
          .padding(EdgeInsets.only(right: 10))
          .make(),
      5.heightBox,
      Container(
        width: Get.size.width - 20,
        height: 45,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
        child: TextField(
          obscureText: isPass,
          controller: controller,
          decoration: InputDecoration(
              hintText: hint!,
              hintStyle: TextStyle(fontSize: 14, color: textfieldGrey),
              isDense: true,
              fillColor: whiteColor,
              filled: true,
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(6),
                  borderSide: BorderSide.none)),
        ),
      ).box.outerShadow.makeCentered(),
      5.heightBox
    ],
  );
}

Widget customTextFilds(
    {String? title, String? hint, controller, isPass, Icon? icon}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      title!.text.black.bold
          .color(Colors.black)
          .size(14)
          .make()
          .box
          .padding(EdgeInsets.only(right: 10))
          .make(),
      10.heightBox,
      Container(
        width: Get.size.width - 20,
        height: 45,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
        child: TextField(
          obscureText: isPass,
          controller: controller,
          decoration: InputDecoration(
              hintText: hint!,
              hintStyle: TextStyle(fontSize: 14, color: textfieldGrey),
              isDense: true,
              suffixIcon: icon!,
              suffixIconColor: textfieldGrey,
              fillColor: whiteColor,
              filled: true,
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(6),
                  borderSide: BorderSide.none)),
        ),
      ).box.outerShadow.makeCentered(),
      5.heightBox
    ],
  );
}
