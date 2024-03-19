import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mohakma_app/Modle/Auth/AuthModle.dart';
import 'package:mohakma_app/Module/Auth/Auth.dart';
import 'package:mohakma_app/Module/comp_invi/comp_Screen.dart';
import 'package:mohakma_app/Module/comp_invi/invi_Screen.dart';
import 'package:mohakma_app/shared/Cubit/Comp_Cubit/comp_cubit.dart';
import 'package:mohakma_app/shared/components/components.dart';
import 'package:mohakma_app/shared/network/SharedPrefnale/Cach_Halper.dart';
import 'package:mohakma_app/widgets/bg_widget.dart';

class Comp_Invi extends StatelessWidget {
  Comp_Invi({super.key});

  var namecontroller = TextEditingController();
  var phonecontroller = TextEditingController();
  var addresscontroller = TextEditingController();
  var reasoncontroller = TextEditingController();
  var formkey=GlobalKey<FormState>();
  var datetime=DateTime.now();
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CompCubit()..getUser(),
      child: BlocConsumer<CompCubit, CompState>(
        listener: (context, state) {

        },
        builder: (context, state) {
          var modle=CompCubit.get(context);

          return bgWidgets(
            child: Scaffold(
              appBar: AppBar(
            
                leading: defauletButton(function: ()
                {
                  FirebaseAuth.instance.signOut().then((value)
                  {
            
                    Cach_Halper.sharedpreferences.remove("uId").then((value)
                    {
                      navigatorto(context, Auth_Screen());
                    });
                  });
                }, text: "logout"),
              ),
              body: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                physics: BouncingScrollPhysics(),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Center(
                    child: Form(
                      key: formkey,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
            
            
                          Text("تقديم دعوة او شكوة"),
                          SizedBox(height: 20,),
                          defuletTextFormField(
                              controller: namecontroller,
                              validator: (value)
                              {
                                if(value.isEmpty)
                                  {
                                    return "ادخل اسم المشتكى فارغ ";
                                  }
            
                                return null;
                              },
                              keyboardType: TextInputType.name,
                              labletext: "ادخل اسم المدعى او المشتكى علية",
                              picon: Icons.person),
                          SizedBox(height: 20,),
                          Row(
                            children: [
                              
                              Text("نوع الدعوة او الشكوة"),
                              DropdownButtonHideUnderline(
                                child: DropdownButton2<String>(
                                  isExpanded: true,
                                  hint: Text(
                                    modle.items.first,
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Theme
                                          .of(context)
                                          .hintColor,
                                    ),
                                  ),
                                  items: modle.items
                                      .map((String item) =>
                                      DropdownMenuItem<String>(
                                        value: item,
                                        child: Text(
                                          item,
                                          style: const TextStyle(
                                            fontSize: 14,
                                          ),
                                        ),
                                      ))
                                      .toList(),
                                  value: modle.selectedValue,
                                  onChanged: (String? value) {
                                    modle.chingDropdownButton(value!);
                                  },
                                  buttonStyleData: const ButtonStyleData(
                                    padding: EdgeInsets.symmetric(horizontal: 16),
                                    height: 40,
                                    width: 140,
                                  ),
                                  menuItemStyleData: const MenuItemStyleData(
                                    height: 40,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 20,),
                          defuletTextFormField(
                              controller: phonecontroller,
                              validator: (value) {
                                if (value.isEmpty) {
                                  return 'يرجى إدخال الأرقام';
                                } else if (value.length != 9) {
                                  return 'يجب أن يكون الإدخال مكونًا من 9 أرقام';
                                }
                                return null;
                              },
                              keyboardType: TextInputType.number,
                              labletext: "ادخل رقم الهاتف",
                              picon: Icons.support_agent_rounded
                          ),
            
                          SizedBox(height: 20,),
                          defuletTextFormField(
                              controller: reasoncontroller,
                              validator: (value)
                              {
                                if(value.isEmpty)
                                {
                                  return "ادخل اسم المشتكى فارغ ";
                                }
            
                                return null;
                              },
                              keyboardType: TextInputType.name,
                              labletext: "ادخل سبب الشكوة",
                              picon: Icons.text_fields),
                          SizedBox(height: 20,),
                          defauletButton(function: ()
                          {
            
                            if(formkey.currentState!.validate())
                              {
            
            
                                    navigatorto(
                                        context,
                                        CompScreen(
                                          name: namecontroller.text,
                                          type: modle.selectedValue.toString(),
                                          date: datetime.toString(),
                                          phone: phonecontroller.text,
                                          address: addresscontroller.text,
                                          reason: reasoncontroller.text,
                                        ));
                              }
            
                          }, text: "تقديم شكوة",),
                          SizedBox(height: 20,),
                          defauletButton(function: ()
                          async {
            
                            if(formkey.currentState!.validate())
                            {
                                  navigatorto(
                                      context,
                                      InviScreen(
                                        namecomp: namecontroller.text,
                                        addresscomp: addresscontroller.text,
                                        typecomp: modle.selectedValue.toString(),
                                        phonecomp: phonecontroller.text,
                                        reason: reasoncontroller.text,
                                        Datecomp:datetime.toString(),
                                      ));
                                }
                              },
                              text: "تقديم دعوة",color: Colors.red),
            
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
