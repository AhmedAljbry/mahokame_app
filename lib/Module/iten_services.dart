import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:material_symbols_icons/material_symbols_icons.dart';
import 'package:mohakma_app/shared/services/eight_service_screen.dart';
import 'package:mohakma_app/shared/services/five_service_screen.dart';
import 'package:mohakma_app/shared/services/four_service_screen.dart';
import 'package:mohakma_app/shared/services/one_service_screen.dart';
import 'package:mohakma_app/shared/services/seven_service_screen.dart';
import 'package:mohakma_app/shared/services/six_service_screen.dart';
import 'package:mohakma_app/shared/services/three_service_screen.dart';
import 'package:mohakma_app/shared/services/tow_service_screen.dart';
import 'package:velocity_x/velocity_x.dart';

import '../shared/services/nighn_service_screen.dart';
import '../styles/colors.dart';
import '../styles/list.dart';
import '../widgets/bg_widget.dart';


class DesignTools extends StatefulWidget {
  const DesignTools({Key? key}) : super(key: key);

  @override
  _DesignToolsState createState() => _DesignToolsState();
}

class _DesignToolsState extends State<DesignTools> {
  var selectedTool;

  List<dynamic> tools = [
    {
      'image': 'assets/100.png',
      'selected_image': 'assets/100.png',
      'name': 'Sketch',
      'description': 'The digital design platform.',
    },
    {
      'image': 'assets/106.png',
      'selected_image': 'assets/11.png',
      'name': 'Adobe XD',
      'description': 'Fast & powerful UI/UX design solution.',
    },
    {
      'image': 'assets/104.png',
      'selected_image': 'assets/10.png',
      'name': 'Figma',
      'description': 'The collaborative interface design tool.',
    },
    {
      'image': 'assets/103.png',
      'selected_image': 'assets/13.png',
      'name': 'Sketch',
      'description': 'The digital design platform.',
    },
    {
      'image': 'assets/102.png',
      'selected_image': 'assets/14.png',
      'name': 'Adobe XD',
      'description': 'Fast & powerful UI/UX design solution.',
    },
    {
      'image': 'assets/109.png',
      'selected_image': 'assets/12.png',
      'name': 'Figma',
      'description': 'The collaborative interface design tool.',
    },
    {
      'image': 'assets/105.png',
      'selected_image': 'assets/11.png',
      'name': 'Sketch',
      'description': 'The digital design platform.',
    },
    {
      'image': 'assets/9.png',
      'selected_image': 'assets/9.png',
      'name': 'Adobe XD',
      'description': 'Fast & powerful UI/UX design solution.',
    },
    {
      'image': 'assets/108.png',
      'selected_image': 'assets/10.png',
      'name': 'Figma',
      'description': 'The collaborative interface design tool.',
    }
  ];
  var c = [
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
  @override
  Widget build(BuildContext context) {
    return bgWidgets(
        child: Scaffold(
      appBar: AppBar(
        title: 'الخدمات'.text.size(14).bold.make(),
      ),
      body: Column(
        children: [
          30.heightBox,
          Container(
            color: Colors.transparent,
            child: ListView.separated(
              shrinkWrap: true,
              itemCount: 9,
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
                      title: categoriesList[index]
                          .text
                          .size(12)
                          .color(fontGrey)
                          .make(),
                      onTap: () {
                        categoriesList[index];
                        Get.to(() => c[index]);
                        ;
                      },
                      trailing: Icon(
                        Symbols.arrow_back_ios,
                        color: Color.fromARGB(255, 4, 148, 57),
                        size: 20,
                      ),
                    ));
              },
              separatorBuilder: (BuildContext context, int index) {
                return Center(child: Divider())
                    .box
                    .padding(EdgeInsets.only(left: 5, right: 5))
                    .make();
              },
            ),
          )
              .box
              .outerShadowSm
              .shadowLg
              .rounded
              .margin(EdgeInsets.all(15))
              .color(whiteColor)
              .make(),
        ],
      ),
    ));
    // Scaffold(
    //   backgroundColor: Vx.blue500,
    //   body: Container(
    //     padding: EdgeInsets.all(20),
    //     child: Column(
    //       crossAxisAlignment: CrossAxisAlignment.start,
    //       children: [
    //         SizedBox(
    //           height: 50,
    //         ),
    //         Row(
    //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
    //           children: [
    //             Text(
    //               "خدمات التوثيق",
    //               style: TextStyle(
    //                   fontSize: 16,
    //                   color: Colors.grey.shade800,
    //                   fontWeight: FontWeight.bold),
    //             ),
    //             IconButton(
    //                 onPressed: () {
    //                   Get.back();
    //                 },
    //                 icon: Icon(Icons.close))
    //           ],
    //         ),
    //         SizedBox(
    //           height: 30,
    //         ),
    //         Text(
    //           "اختر نو الخدمه التي تريدها",
    //           style: TextStyle(color: Colors.blueGrey.shade400, fontSize: 20),
    //         ),
    //         SizedBox(
    //           height: 20,
    //         ),
    //         Expanded(
    //           child: Container(
    //             height: MediaQuery.of(context).size.height * 8,
    //             child: ListViewbuilder(
    //                 itemCount: tools.length,
    //                 itemBuilder: (context, index) {
    //                   return InkWell(
    //                     onTap: () {
    //                       setState(() {
    //                         selectedTool = index;
    //                       });
    //                       Get.to(() => SiganatureScreen());
    //                     },
    //                     child: Column(
    //                       children: [
    //                         Row(
    //                           children: [
    //                             selectedTool == index
    //                                 ? Image.asset(
    //                                     tools[index]['selected_image'],
    //                                     width: 40,
    //                                   )
    //                                 : Image.asset(
    //                                     tools[index]['image'],
    //                                     width: 40,
    //                                   ),
    //                             SizedBox(
    //                               width: 20,
    //                             ),
    //                             Expanded(
    //                               child: Column(
    //                                 crossAxisAlignment:
    //                                     CrossAxisAlignment.start,
    //                                 children: [
    //                                   Text(
    //                                     categoriesList[index],
    //                                     style: TextStyle(
    //                                         color: selectedTool == index
    //                                             ? Colors.blue
    //                                             : Colors.grey.shade800,
    //                                         fontSize: 16,
    //                                         fontWeight: FontWeight.bold),
    //                                   ),
    //                                 ],
    //                               ),
    //                             ),
    //                             selectedTool == index
    //                                 ? Icon(
    //                                     Icons.check_circle,
    //                                     color: selectedTool == index
    //                                         ? Colors.blue
    //                                         : Colors.white,
    //                                   )
    //                                 : Icon(Icons.arrow_forward_outlined,
    //                                     color: Colors.black),
    //                           ],
    //                         ),
    //                         index != 8
    //                             ? Center(
    //                                 child: Divider(
    //                                   color: Color.fromARGB(199, 137, 129, 129),
    //                                 ).box.width(340).make(),
    //                               )
    //                             : Divider(
    //                                 color: Vx.white,
    //                               ),
    //                       ],
    //                     ),
    //                   )
    //                       .box
    //                       .color(Vx.white)
    //                       .padding(EdgeInsets.only(right: 5, left: 5))
    //                       .make();
    //                 }),
    //           ),
    //         ),
    //       ],
    //     ),
    //   ),
    // );
  }
}
