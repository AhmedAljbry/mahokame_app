import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:mohakma_app/styles/consts.dart';
import 'package:velocity_x/velocity_x.dart';

import '../../controller/auth_contraller.dart';
import '../../controller/profil_controller.dart';
import '../../styles/firebase_contes.dart';
import '../../widgets/bg_widget.dart';
import '../../widgets/custome_textfild.dart';
import '../../widgets/our_buttom.dart';
import 'one/one_screen.dart';

class OneServiceScreen extends StatelessWidget {
  const OneServiceScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var controller = Get.put(ProfileController());
    var controllers = Get.put(AuthController());
    var namee = TextEditingController();
    var phone = TextEditingController();
    var id = TextEditingController();
    var ntio = TextEditingController();
    var stat = TextEditingController();
    var nameo = TextEditingController();
    var phoneo = TextEditingController();
    var ido = TextEditingController();
    var ntioo = TextEditingController();
    var stato = TextEditingController();

    return bgWidgets(
      child: Scaffold(
        appBar: AppBar(
          title: "عقودات الشراكه".text.size(16).make(),
        ),
        body: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              10.heightBox,
              Expanded(
                child: Text(
                  'هذه الخدمة تتيح للمستفيد توثيق عقودات الشراكة (السابق أو الجديد)، بعد استكمال الإجراءات والمصادقات اللازمة.',
                  style: TextStyle(
                    fontSize: 12.0,
                    color: fontGrey,
                  ),
                ),
              ).box.p8.make(),
              10.heightBox,
              "بيانات الشريك الاول".text.makeCentered(),
              customTextFild(
                  title: "الاسم",
                  controller: namee,
                  hint: "الاسم",
                  isPass: false),
              20.heightBox,
              customTextFilds(
                  title: "رقم الهويه",
                  controller: id,
                  icon: Icon(
                    Symbols.perm_identity,
                    color: fontGrey,
                    size: 30,
                  ),
                  hint: "رقم الهويه",
                  isPass: true),
              20.heightBox,
              customTextFilds(
                  title: "رقم الهاتف",
                  controller: phone,
                  hint: "رقم الهاتف",
                  icon: Icon(
                    Symbols.phone,
                    size: 30,
                    color: fontGrey,
                  ),
                  isPass: true),
              20.heightBox,
              customTextFild(
                  title: "الجنسيه",
                  controller: ntio,
                  hint: "الجنسية",
                  isPass: false),
              20.heightBox,
              customTextFild(
                  title: "محل الاقامه",
                  controller: stat,
                  hint: "محل الاقامه",
                  isPass: false),
              10.heightBox,
              "بيانات الشريك الثاني".text.makeCentered(),
              customTextFild(
                  title: "الاسم",
                  controller: nameo,
                  hint: "الاسم",
                  isPass: false),
              20.heightBox,
              customTextFilds(
                  title: "رقم الهويه",
                  controller: ido,
                  icon: Icon(
                    Symbols.perm_identity,
                    color: fontGrey,
                    size: 30,
                  ),
                  hint: "رقم الهويه",
                  isPass: true),
              20.heightBox,
              customTextFilds(
                  title: "رقم الهاتف",
                  controller: phoneo,
                  hint: "رقم الهاتف",
                  icon: Icon(
                    Symbols.phone,
                    size: 30,
                    color: fontGrey,
                  ),
                  isPass: true),
              20.heightBox,
              customTextFild(
                  title: "الجنسيه",
                  controller: ntioo,
                  hint: "الجنسية",
                  isPass: false),
              20.heightBox,
              customTextFild(
                  title: "محل الاقامه",
                  controller: stato,
                  hint: "محل الاقامه",
                  isPass: false),
              20.heightBox,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  "المرفقات".text.color(textfieldGrey).make(),
                  Icon(
                    Icons.upload_file,
                    color: textfieldGrey,
                  )
                ],
              )
                  .box
                  .white
                  .padding(EdgeInsets.all(8))
                  .height(50)
                  .roundedSM
                  .outerShadow
                  .margin(EdgeInsets.all(10))
                  .makeCentered()
                  .onTap(() {
                controller.changeImage(context);
              }),
              20.heightBox,
            ],
          ),
        ),
        bottomNavigationBar: Container(
          height: 80,
          decoration: BoxDecoration(
            color: whiteColor,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(25),
              topRight: Radius.circular(25),
            ),
          ),
          child: ourBouttom(
                  color: Vx.green500,
                  textcolor: whiteColor,
                  onPress: () async {
                    controller.isloding(true);

                    if (controller.profileImage.value.isNotEmpty) {
                      // تحميل الصورة الشخصية

                      // تحديث البيانات المستخدم
                      String img = await controller.uploedProfileImg();
                      firestore.collection(compCollection).add({
                        "name": namee.text,
                        "phone": phone.text,
                        "id": id.text,
                        "ntio": ntioo.text,
                        "stat": stat.text,
                        "nameo": nameo.text,
                        "phoneo": phoneo.text,
                        "ido": ido.text,
                        "ntioo": ntioo.text,
                        "stato": stato.text,
                        'imgUrl': img,
                        'user': currentUser!.uid,
                      }).catchError((e) {
                        VxToast.show(context, msg: e.toString());
                      });

                      print(name.text);
                      VxToast.show(context, msg: "تم الرفع");
                    }
                    Get.to(HomePage());
                  },
                  title: "اكمال الاجراءت")
              .box
              .margin(EdgeInsets.all(15))
              .make(),
        ).box.shadow.make(),
      ),
    );
  }
}
