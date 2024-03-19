import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jhijri/jHijri.dart';

import 'package:mohakma_app/Layout/home_screen.dart';
import 'package:mohakma_app/styles/consts.dart';
import 'package:mohakma_app/widgets/custome_textfild.dart';
import 'package:mohakma_app/widgets/our_buttom.dart';

import '../../../widgets/bg_widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String _jHijriDate = "";
  @override
  void initState() {
    super.initState();
    _jHijriDate = JHijri().hijri.toString();
  }

  @override
  Widget build(BuildContext context) {
    return bgWidgets(
      child: Scaffold(
        appBar: AppBar(
          title: Text(_jHijriDate),
          leading: IconButton(
            icon: Icon(Icons.arrow_back),
            onPressed: () {
              Get.to(HomeScreen());
            },
          ),
          elevation: 2,
          shadowColor: Colors.transparent,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Center(
                child: Image.asset(
                  "assets/R.png",
                  width: 200,
                ),
              )
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () async {},
          child: const Icon(Icons.cached),
        ), // This trailing comma makes auto-formatting nicer for build methods.
      ),
    );
  }

  getDate() {
    final jh1 = JHijri.now();
    final jh2 = JHijri(fMonth: 2, fYear: 1444, fDay: 11);
    final jh3 = JHijri(fDate: DateTime.parse("1984-12-24"));
    setState(() {
      _jHijriDate = '''
      ${jh1.dateTime.toString()}
      ${jh1.hijri.westernDate.toString()}
      ${jh2.hijri.toString()}
      ${jh3.hijri.toMap().toString()}
      ''';
    });
  }
}

class ComplaintForm extends StatefulWidget {
  @override
  _ComplaintFormState createState() => _ComplaintFormState();
}

class _ComplaintFormState extends State<ComplaintForm> {
  TextEditingController _reasonController = TextEditingController();
  TextEditingController _complaintIdController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return bgWidgets(
      child: Scaffold(
        body: SafeArea(
          child: Padding(
              padding: EdgeInsets.all(16.0),
              child: SingleChildScrollView(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                    Text(
                      'اسم مقدم الشكوى - البلاغ',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontSize: 16.0, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 20.0),
                    Form(
                      child: Column(
                        children: [
                          customTextFilds(
                            title: "اسم مقدم الشكولى",
                            hint: "اسم مقدم الشكوى",
                            icon: Icon(Icons.person),
                            isPass: true,
                          ),
                          10.heightBox,
                          customTextFilds(
                            title: 'الوظيفة',
                            hint: 'الوظيفة',
                            icon: Icon(Icons.business),
                            isPass: true,
                          ),
                          10.heightBox,
                          customTextFilds(
                            title: 'الجهة / الشركة',
                            hint: 'الجهة / الشركة',
                            icon: Icon(Icons.work),
                            isPass: true,
                          ),
                          10.heightBox,
                          customTextFilds(
                            title: 'بريدك الإلكتروني',
                            hint: 'بريدك الإلكتروني',
                            icon: Icon(Icons.email),
                            isPass: true,
                          ),
                          10.heightBox,
                          customTextFilds(
                            title: 'رقم التلفون',
                            hint: 'رقم التلفون',
                            icon: Icon(Icons.phone),
                            isPass: true,
                          ),
                          10.heightBox,
                          customTextFilds(
                            title: 'الموقع الإلكتروني',
                            hint: 'الموقع الإلكتروني',
                            icon: Icon(Icons.gps_fixed),
                            isPass: true,
                          ),
                          SizedBox(height: 20.0),
                          DropdownButtonFormField(
                            items: [
                              DropdownMenuItem(
                                value: 'حصر تحقيق',
                                child: Text('حصر تحقيق'),
                              ),
                              DropdownMenuItem(
                                value: 'جريمة جسيمة',
                                child: Text('جريمة جسيمة'),
                              ),
                              DropdownMenuItem(
                                value: 'غير جسيمة',
                                child: Text('غير جسيمة'),
                              ),
                              DropdownMenuItem(
                                value: 'عريضة',
                                child: Text('عريضة'),
                              ),
                            ],
                            onChanged: (value) {
                              // handle dropdown value change
                            },
                            decoration: InputDecoration(
                              labelText: 'نوع القضية',
                              isDense: true,
                              fillColor: Colors.white,
                              filled: true,
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(6),
                                  borderSide: BorderSide.none),
                            ),
                          ).box.outerShadow.height(45).make(),
                          15.heightBox,
                          customTextFilds(
                            title: 'عنوان الشكوى',
                            hint: 'عنوان الشكوى',
                            icon: Icon(Icons.title),
                            isPass: true,
                          ),
                          15.heightBox,
                          Row(
                            children: [
                              Expanded(
                                child: DropdownButtonFormField(
                                  items: List.generate(100, (index) {
                                    return DropdownMenuItem(
                                      value: (2024 - index).toString(),
                                      child: Text((2024 - index).toString()),
                                    );
                                  }),
                                  onChanged: (value) {
                                    // handle dropdown value change
                                  },
                                  decoration: InputDecoration(
                                    labelText: 'لسنة',
                                    isDense: true,
                                    fillColor: Colors.white,
                                    filled: true,
                                    border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(6),
                                        borderSide: BorderSide.none),
                                  ),
                                ).box.outerShadow.height(45).make(),
                              ),
                              SizedBox(width: 10.0),
                              Expanded(
                                child: TextFormField(
                                  controller: _complaintIdController,
                                  decoration: InputDecoration(
                                    labelText: 'الرقم',
                                    hintText: 'الرقم',
                                    suffixIcon: Icon(Icons.confirmation_number),
                                    fillColor: Colors.white,
                                    filled: true,
                                    border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(6),
                                        borderSide: BorderSide.none),
                                  ),
                                  validator: (value) {
                                    if (value!.isEmpty) {
                                      return 'الرجاء إدخال الرقم';
                                    }
                                    return null;
                                  },
                                ).box.outerShadow.height(45).make(),
                              ),
                            ],
                          ),
                          SizedBox(height: 15.0),
                          Row(
                            children: [
                              Expanded(
                                child: customTextFilds(
                                  title: 'التاريخ',
                                  hint: '2024/03/10',
                                  icon: Icon(Icons.calendar_month_rounded),
                                  isPass: true,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 20.0),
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
                              .height(45)
                              .roundedSM
                              .outerShadow
                              .makeCentered()
                              .onTap(() {
                            // controller.changeImage(context);
                          }),
                          20.heightBox
                        ],
                      ),
                    ),
                  ]))),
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
                  color: Vx.green600,
                  textcolor: whiteColor,
                  onPress: () async {
                    // controller.isloding(true);

                    // if (controller.profileImage.value.isNotEmpty) {
                    //   await controllers.storeUserDatas({
                    //     "name": namee.text,
                    //     "phone": phone.text,
                    //     "id": id.text,
                    //     "ntio": ntioo.text,
                    //     "stat": stat.text,
                    //     "nameo": nameo.text,
                    //     "phoneo": phoneo.text,
                    //     "ido": ido.text,
                    //     "ntioo": ntioo.text,
                    //     "stato": stato.text,
                    //     'imgUrl': '',
                    //     'user': currentUser!.uid,
                    //   });
                    //   await controller.uploedProfileImg();

                    //   VxToast.show(context, msg: "تم الرفع");
                    // }
                    // Get.to(HomePage());
                  },
                  title: "ارسال")
              .box
              .margin(EdgeInsets.all(15))
              .make(),
        ).box.shadow.make(),
      ),
    );
  }
}
