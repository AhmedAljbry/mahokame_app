import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:material_symbols_icons/material_symbols_icons.dart';
import 'package:mohakma_app/Module/comp_invi/Comp_invi.dart';
import 'package:mohakma_app/Module/home_controller.dart';
import 'package:mohakma_app/Module/iten_services.dart';
import 'package:mohakma_app/shared/services/one/one_screen.dart';
import 'package:mohakma_app/styles/consts.dart';
import 'package:mohakma_app/styles/list.dart';
import 'package:mohakma_app/widgets/bg_widget.dart';

class HomeScreens extends StatefulWidget {
  const HomeScreens({Key? key}) : super(key: key);

  @override
  _HomeScreensState createState() => _HomeScreensState();
}

class _HomeScreensState extends State<HomeScreens> {
  List<Widget> tool = [
    Comp_Invi(),
    DesignTools(),
    ComplaintForm(),
    DesignTools(),
    ComplaintForm(),
    DesignTools(),
    ComplaintForm()
  ];
  List<dynamic> tools = [
    {
      'image': 'assets/118.png',
      'selected_image': 'assets/8.png',
      'name': 'تقديم شكوى',
      'description': ComplaintForm(),
    },
    {
      'image': 'assets/113.png',
      'selected_image': 'assets/11.png',
      'name': 'خدمات التحقق',
      'description': DesignTools(),
    },
    {
      'image': 'assets/112.png',
      'selected_image': 'assets/10.png',
      'name': 'طلب توكيل',
      'description': 'The collaborative interface design tool.',
    },
    {
      'image': 'assets/114.png',
      'selected_image': 'assets/13.png',
      'name': 'الغاء توكيل',
      'description': 'The digital design platform.',
    },
    {
      'image': 'assets/116.png',
      'selected_image': 'assets/14.png',
      'name': 'رفع دعوى',
      'description': 'Fast & powerful UI/UX design solution.',
    },
    {
      'image': 'assets/115.png',
      'selected_image': 'assets/12.png',
      'name': 'المواعيد',
      'description': 'The collaborative interface design tool.',
    },
    {
      'image': 'assets/9.png',
      'selected_image': 'assets/9.png',
      'name': 'الاقرارات',
      'description': 'Fast & powerful UI/UX design solution.',
    },
  ];
  @override
  Widget build(BuildContext context) {
    return bgWidgets(
        child: Scaffold(
      body: SafeArea(
        child: Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            physics: AlwaysScrollableScrollPhysics(),
            child: Container(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    20.heightBox,
                    "الخدمات الالكترونية"
                        .text
                        .color(fontGrey)
                        .size(18)
                        .center
                        .make(), //590021816
                    20.heightBox,
                    Container(
                      width: Get.size.width - 20,
                      height: 45,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10)),
                      child: TextField(
                        decoration: InputDecoration(
                            hintText: "ابحث",
                            suffixIcon: Icon(Symbols.search, size: 20),
                            hintStyle: TextStyle(fontSize: 14, color: fontGrey),
                            isDense: true,
                            fillColor: whiteColor,
                            filled: true,
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(6),
                                borderSide: BorderSide.none)),
                      ),
                    ).box.outerShadow.makeCentered(),
                    10.heightBox,
                    Container(
                      color: Colors.transparent,
                      child: ListView.separated(
                        shrinkWrap: true,
                        scrollDirection: Axis.vertical,
                        itemCount: 7,
                        itemBuilder: (context, index) {
                          return Container(
                            height: 47,
                            child: ListTile(
                              leading: Image.asset(
                                tools[index]['image'],
                                height: 27,
                                width: 30,
                                fit: BoxFit.fill,
                              ),
                              title: "${tools[index]['name']}"
                                  .text
                                  .size(12)
                                  .color(fontGrey)
                                  .make(),
                              onTap: () async {
                                categoriesList[index];
                                final isAuthenticated =
                                    await LocalAuthApi.authenticate();

                                if (isAuthenticated) {
                                  Get.to(() => tool[index]);
                                } else {
                                  Get.to(() => tool[index]);
                                }
                                ;
                              },
                              trailing: Icon(
                                Symbols.arrow_back_ios,
                                color: Color.fromARGB(255, 4, 148, 57),
                                size: 20,
                              ),
                            ).box.roundedSM.make(),
                          );
                        },
                        separatorBuilder: (BuildContext context, int index) {
                          return Center(
                                  child: Divider(
                            thickness: 1,
                            color: Color.fromARGB(236, 227, 220, 220),
                          ))
                              .box
                              .padding(EdgeInsets.only(left: 5, right: 5))
                              .make();
                        },
                      ).box.make(),
                    )
                        .box
                        .outerShadowXl
                        .shadowXs
                        .rounded
                        .margin(EdgeInsets.all(15))
                        .white
                        .make(),

                    // Center(
                    //   child: Card(
                    //     color: Colors.white,
                    //     shadowColor: Colors.black,
                    //     elevation: 0.2,
                    //     shape: RoundedRectangleBorder(
                    //       borderRadius: BorderRadius.circular(10.0),
                    //     ),
                    //     child: InkWell(
                    //       onTap: () async {
                    //         final isAuthenticated =
                    //             await LocalAuthApi.authenticate();

                    //         if (isAuthenticated) {
                    //           final isAuthenticated =
                    //               await LocalAuthApi.authenticate();

                    //           if (isAuthenticated) {
                    //             Get.to(() => DesignTools());
                    //           }
                    //         }
                    //       },
                    //       child: Animate(
                    //         effects: [
                    //           FadeEffect(
                    //             delay: 50.ms,
                    //           ),
                    //           ScaleEffect(delay: 50.ms)
                    //         ],
                    //         child: Container(
                    //           padding: EdgeInsets.all(50.0),
                    //           child: Column(
                    //             children: <Widget>[
                    //               Image.asset(
                    //                 'assets/n.png',
                    //                 width: 150,
                    //               ),
                    //               10.heightBox,
                    //               'خدمات التوثيق'.text.size(18).bold.make(),
                    //             ],
                    //           ),
                    //         ),
                    //       ),
                    //     ),
                    //   ),
                    // ),
                    // 20.heightBox,
                    // Center(
                    //   child: Card(
                    //     color: Colors.white,
                    //     shadowColor: Colors.black,
                    //     elevation: 0.2,
                    //     shape: RoundedRectangleBorder(
                    //       borderRadius: BorderRadius.circular(10.0),
                    //     ),
                    //     child: InkWell(
                    //       onTap: () async {
                    //         final isAuthenticated =
                    //             await LocalAuthApi.authenticate();

                    //         if (isAuthenticated) {
                    //           Get.to(() => DesignTools());
                    //         }
                    //       },
                    //       child: Animate(
                    //         effects: [
                    //           FadeEffect(
                    //             delay: 50.ms,
                    //           ),
                    //           ScaleEffect(delay: 50.ms)
                    //         ],
                    //         child: Container(
                    //           padding: EdgeInsets.all(50.0),
                    //           child: Column(
                    //             children: <Widget>[
                    //               Image.asset(
                    //                 'assets/n.png',
                    //                 width: 150,
                    //               ),
                    //               10.heightBox,
                    //               'حساب الميراث'.text.size(18).bold.make(),
                    //             ],
                    //           ),
                    //         ),
                    //       ),
                    //     ),
                    //   ),
                    // ),
                  ]),
            ),
          ),
        ),
      ),
    ));
  }
}
