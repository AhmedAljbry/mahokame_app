import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:mohakma_app/Modle/Auth/AuthModle.dart';
import 'package:mohakma_app/Modle/profile/components/edit_profile_screen.dart';

import 'package:mohakma_app/shared/Cubit/Comp_Cubit/comp_cubit.dart';
import 'package:mohakma_app/shared/components/constants.dart';
import 'package:mohakma_app/shared/services/firestore_services.dart';
import 'package:mohakma_app/styles/consts.dart';
import 'package:mohakma_app/styles/firebase_contes.dart';
import 'package:mohakma_app/styles/list.dart';
import 'package:velocity_x/velocity_x.dart';

import '../../controller/profil_controller.dart';
import '../../widgets/bg_widget.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override

  Widget pro(AuthModle modle)=> Row(
    children: <Widget>[

/*          ? Image.asset(
        imgProfile2,
        width: 90,
        fit: BoxFit.cover,
      ).box.roundedFull.clip(Clip.antiAlias).make()*/
      Image.network(
        modle.image!,
        width: 90,
        fit: BoxFit.cover,
      ).box.roundedFull.clip(Clip.antiAlias).make(),
      10.widthBox,
      Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              "${modle.name}".text.black.semiBold.make(),
              5.heightBox,
              "${modle.email}".text.black.make()
            ],
          )),
      OutlinedButton(
          style: OutlinedButton.styleFrom(
              side: BorderSide(color: Colors.black)),
          onPressed: () {},
          child: "تسجيل الخروج".text.semiBold.black.make())
    ],
  );
  Widget build(BuildContext context) {
    var controller = Get.put(ProfileController());
    return BlocProvider(
  create: (context) => CompCubit(),
  child: BlocConsumer<CompCubit, CompState>(
  listener: (context, state) {
    // TODO: implement listener
  },

  builder: (context, state) {


    return bgWidgets(
        child: Scaffold(
            body: StreamBuilder(
      stream: FireStoreSrvices.getUser(context),
      builder: (BuildContext context, AsyncSnapshot<dynamic> snapshot) {
        if (!snapshot.hasData) {
          return Center(
              child: CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation(Vx.blue600),
          ));
        } else {
          var data = snapshot.data!.data() as Map<String, dynamic>;
          return SafeArea(
              child: Container(
            padding: EdgeInsets.all(8),
            child: Column(
              children: <Widget>[
                Align(
                  alignment: Alignment.topLeft,
                  child: Icon(
                    Icons.edit,
                    color: whiteColor,
                  ),
                ).onTap(() {
                 // controller.name.text = data['name'];

                  Get.to(() => EditProfileScreen(
                        data: data,
                      ));
                }),

                pro(CompCubit.get(context).auth!),

               /* Row(
                  children: <Widget>[
                    data['imgUrl'] == ''
                        ? Image.asset(
                            imgProfile2,
                            width: 90,
                            fit: BoxFit.cover,
                          ).box.roundedFull.clip(Clip.antiAlias).make()
                        : Image.network(
                            data['imgUrl'],
                            width: 90,
                            fit: BoxFit.cover,
                          ).box.roundedFull.clip(Clip.antiAlias).make(),
                    10.widthBox,
                    Expanded(
                        child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        "${data['name']}".text.semiBold.white.make(),
                        5.heightBox,
                        "${data['email']}".text.white.make()
                      ],
                    )),
                    OutlinedButton(
                        style: OutlinedButton.styleFrom(
                            side: BorderSide(color: whiteColor)),
                        onPressed: () {},
                        child: "تسجيل الخروج".text.semiBold.white.make())
                  ],
                ),*/
              //  10.heightBox,
                // Row(
                //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                //   children: <Widget>[
                //     detilsCard(
                //         count: data['cart_count'],
                //         title: "في سلتك",
                //         width: context.screenWidth / 3.4),
                //     detilsCard(
                //         count: data['wishlist_count'],
                //         title: "التي تشتريها",
                //         width: context.screenWidth / 3.4),
                //     detilsCard(
                //         count: data['order_count'],
                //         title: "طلبتاك",
                //         width: context.screenWidth / 3.4),
                //   ],
                // ),
                10.heightBox,
              ],
            ),
          ));
        }
      },
    )));
  },
),
);
  }
}

class UserView extends StatelessWidget {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  final String userId; // معرف المستخدم الذي تريد عرضه

  UserView({required this.userId});

  Future<void> updateUser(String id, String name, String email) {
    return firestore.collection('users').doc(id).update({
      'name': name,
      'email': email,
    });
  }

  Future<void> deleteUser(String id) {
    return firestore.collection('users').doc(id).delete();
  }

  @override
  Widget build(BuildContext context) {
    var controller = Get.put(ProfileController());
    return bgWidgets(
        child: Scaffold(
            body: StreamBuilder(
      stream: FireStoreSrvices.getUser(uId),
      builder: (BuildContext context, AsyncSnapshot<dynamic> snapshot) {
        if (!snapshot.hasData) {
          return Center(
              child: CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation(Vx.blue600),
          ));
        } else {
          var data = snapshot.data!.docs;
          return Padding(
            padding: const EdgeInsets.only(top: 20),
            child: SafeArea(
                child: Container(
              padding: EdgeInsets.all(8),
              child: Column(
                children: <Widget>[
                  Align(
                    alignment: Alignment.topLeft,
                    child: Icon(
                      Icons.edit,
                      color: Colors.black,
                    ),
                  ).onTap(() {
                    controller.name.text = data[0]['name'];

                    Get.to(() => EditProfileScreen(
                          data: data,
                        ));
                  }),

                  10.heightBox,
                /*  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: <Widget>[
                      detilsCard(
                          count: data[0]['cart_count'],
                          title: "القضايا",
                          width: context.screenWidth / 3.4),
                      detilsCard(
                          count: data[0]['wishlist_count'],
                          title: "الاشعارات",
                          width: context.screenWidth / 3.4),
                      detilsCard(
                          count: data[0]['order_count'],
                          title: "تتبع الشكوى ",
                          width: context.screenWidth / 3.4),
                    ],
                  ),*/
                  10.heightBox,
                ],
              ),
            )),
          );
        }
      },
    )));
  }


}
