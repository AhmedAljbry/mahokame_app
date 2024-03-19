import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:velocity_x/velocity_x.dart';

import '../../../controller/profil_controller.dart';
import '../../../styles/colors.dart';
import '../../../styles/images.dart';
import '../../../styles/strings.dart';
import '../../../widgets/bg_widget.dart';
import '../../../widgets/custome_textfild.dart';
import '../../../widgets/our_buttom.dart';

class EditProfileScreen extends StatelessWidget {
  final dynamic data;
  const EditProfileScreen({Key? key, this.data}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var controller = Get.find<ProfileController>();

    return bgWidgets(
        child: Scaffold(
      appBar: AppBar(),
      body: Obx(
        () => SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              data[0]['imgUrl'] == '' && controller.profileImage.isEmpty
                  ? Image.asset(
                      imgProfile2,
                      width: 100,
                      fit: BoxFit.cover,
                    ).box.roundedFull.clip(Clip.antiAlias).make()
                  : data[0]['imgUrl'] != '' && controller.profileImage.isEmpty
                      ? Image.network(
                          data[0]['imgUrl'],
                          width: 100,
                          fit: BoxFit.cover,
                        ).box.roundedFull.clip(Clip.antiAlias).make()
                      : Image.file(
                          File(controller.profileImage.value),
                          width: 100,
                          fit: BoxFit.cover,
                        ).box.roundedFull.clip(Clip.antiAlias).make(),
              10.heightBox,
              ourBouttom(
                  color: Vx.green600,
                  onPress: () {
                    controller.changeImage(context);
                  },
                  textcolor: whiteColor,
                  title: "تغيير"),
              Divider(),
              10.heightBox,
              customTextFild(
                  hint: nameHint,
                  title: name,
                  isPass: false,
                  controller: controller.name),
              customTextFild(
                  hint: passwordHint,
                  title: "كلمة السر القديمة",
                  isPass: true,
                  controller: controller.password),
              10.heightBox,
              customTextFild(
                  hint: passwordHint,
                  title: password + ' الجديده',
                  isPass: true,
                  controller: controller.newpassword),
              20.heightBox,
              controller.isloding.value
                  ? CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation(Vx.blue700),
                    )
                  : SizedBox(
                      width: context.screenWidth - 60,
                      child: ourBouttom(
                          color: Vx.green600,
                          onPress: () async {
                            controller.isloding(true);

                            if (controller.profileImage.value.isNotEmpty) {
                              await controller.uploedProfileImg();
                            } else {
                              controller.profileImageLink = data['imgUrl'];
                            }
                            if (data['password'] == controller.password.text) {
                              await controller.changeAuthPassword(
                                  email: data['email'],
                                  password: controller.password.text,
                                  newpassword: controller.newpassword.text);
                              await controller.upludeProfile(
                                imgUrl: controller.profileImageLink,
                                name: controller.name.text,
                                password: controller.password.text,
                              );
                              VxToast.show(context, msg: "تم الرفع");
                            } else {
                              VxToast.show(context,
                                  msg: "تنبيه هذه كلمة المرور القديمة");
                              controller.isloding(false);
                            }
                          },
                          textcolor: whiteColor,
                          title: "حفظ"),
                    ),
            ],
          )
              .box
              .white
              .shadowSm
              .rounded
              .p16
              .margin(EdgeInsets.symmetric(horizontal: 20, vertical: 60))
              .make(),
        ),
      ),
    ));
  }
}
