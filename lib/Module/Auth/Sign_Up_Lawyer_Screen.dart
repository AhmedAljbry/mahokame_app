import 'dart:io';

import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mohakma_app/shared/Cubit/Auth_Cubit/auth_cubit.dart';
import 'package:mohakma_app/shared/components/constants.dart';
import 'package:mohakma_app/shared/components/constants.dart';

import '../../shared/components/components/components.dart';
import '../../shared/network/SharedPrefnale/Cach_Halper.dart';
import '../comp_invi/Comp_invi.dart';

class SignUpLawyerScreen extends StatelessWidget {
   SignUpLawyerScreen({super.key});
  var namecontroller = TextEditingController();
  var phonecontroller = TextEditingController();
  var emailcontroller = TextEditingController();
  var passwordcontroller = TextEditingController();
  var visbletpasswordcontroller = TextEditingController();
  var agecontroller = TextEditingController();
  var idcardcontroller = TextEditingController();
  var addresscontroller = TextEditingController();
  var cvcontroller = TextEditingController();
  var formkey=GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthCubit(),
      child: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if(state is AppSucssesSignUplawyer)
          {
            Cach_Halper.save(key: 'uId', value:state.auth.uId).then((value)
            {
              toastshow(text: state.auth.name, state: TostState.Succes);
              navigatorto(context, Comp_Invi());
            });

          }
          else if( state is AppErrorSignUplawyer)
          {
            toastshow(text: "الحساب موجود انشاء حساب اخر", state: TostState.Error);
          }
        },
        builder: (context, state) {
          var modle=AuthCubit.get(context);
          File? lowyerimage=AuthCubit.get(context).lawyerimage;
          return Scaffold(
            appBar: AppBar(
              leading: IconButton(icon: Icon(Icons.arrow_back_outlined),onPressed: ()
              {
                Navigator.pop(context);
              }),
            ),
            body: Form(
              key: formkey,
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Center(
                      child: Stack(

                        alignment: AlignmentDirectional.bottomEnd,
                        children: [
                          CircleAvatar(
                            backgroundImage: lowyerimage == null
                                ? NetworkImage(
                                "https://icons.veryicon.com/png/o/miscellaneous/ionicons-2/person-30.png")
                                : FileImage(
                                lowyerimage!) as ImageProvider<Object>,
                            radius: 70,
                          ),
                          InkWell(
                            child: Container(
                              padding: EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Colors.blueAccent,
                                borderRadius: BorderRadiusDirectional.circular(
                                    20),
                              ),
                              child: Icon(
                                  Icons.camera, color: Colors.white, size: 20),
                            ),
                            onTap: () {
                              modle.getImagePickerDatalawyer();
                            },
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 20,),
                    defuletTextFormField(
                        controller: namecontroller,
                        validator: (value) {

                        },
                        keyboardType: TextInputType.name,
                        labletext: "ادهل الاسم كما في البطاقة",
                        picon: Icons.person_remove_alt_1_sharp
                    ),
                    SizedBox(height: 20,),
                    defuletTextFormField(
                      controller: emailcontroller,
                      validator: (value) {
                        if (value.isEmpty) {
                          return 'يرجى إدخال البريد الإلكتروني';
                        } else if (!isValidEmail(value)) {
                          return 'البريد الإلكتروني غير صحيح';
                        }
                        return null;
                      },
                      keyboardType: TextInputType.emailAddress,
                      labletext: "البريد الالكتروني",
                      picon: Icons.email_outlined,
                    ),
                    SizedBox(height: 20,),
                    defuletTextFormField(
                      controller: passwordcontroller,
                      validator: (value) {
                            (value) {
                          if (value.isEmpty) {
                            return 'يرجى إدخال كلمة المرور';
                          } else if (value.length < 8) {
                            return 'يجب أن تحتوي كلمة المرور على الأقل 8 أحرف';
                          } else if (!containsUppercase(value) ||
                              !containsLowercase(value) ||
                              !containsNumber(value)) {
                            return 'كلمة المرور يجب أن تحتوي على حرف كبير وحرف صغير ورقم';
                          }
                          return null;
                        };
                      },
                      keyboardType: TextInputType.visiblePassword,
                      labletext: "كلمة المرور",
                      picon: Icons.lock_outline,
                      ispassword: modle.ispassword,
                      sufix: modle.icon,
                      suffixpass: () {
                        modle.changeispassword();
                      },
                    ),
                    SizedBox(height: 20,),
                    defuletTextFormField(
                      controller: visbletpasswordcontroller,
                      validator: (value) {
                        if (value.isEmpty) {
                          return 'يرجى إدخال تأكيد كلمة المرور';
                        } else if (value != passwordcontroller.text) {
                          return 'كلمة المرور غير متطابقة';
                        }
                        return null;
                      },

                      keyboardType: TextInputType.visiblePassword,
                      labletext: "تاكيد  كلمة المرور",
                      picon: Icons.person_remove_alt_1_sharp,
                      ispassword: modle.ispassword,
                      sufix: modle.icon,
                      suffixpass: () {
                        modle.changeispassword();
                      },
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
                        controller: agecontroller,
                        validator: (value) {
                          if (value.isEmpty) {
                            return 'يرجى إدخال الأرقام';
                          } else if (value.length != 2) {
                            return 'يجب أن يكون الإدخال مكونًا من 2 أرقام';
                          }
                          return null;
                        },
                        keyboardType: TextInputType.number,
                        labletext: "ادخل عمرك ",
                        picon: Icons.support_agent_rounded
                    ),
                    SizedBox(height: 20,),
                    defuletTextFormField(
                        controller: idcardcontroller,
                        validator: (value) {
                          if (value.isEmpty) {
                            return 'يرجى إدخال الأرقام';
                          } else if (value.length != 12) {
                            return 'يجب أن يكون الإدخال مكونًا من 12 أرقام';
                          }
                          return null;
                        },
                        keyboardType: TextInputType.number,
                        labletext: "ادخل رقم البطاقة المحامي",
                        picon: Icons.person_remove_alt_1_sharp
                    ),
                    SizedBox(height: 20,),
                    defuletTextFormField(
                        controller: addresscontroller,
                        validator: (value) {

                        },
                        keyboardType: TextInputType.text,
                        labletext: "ادخل عنوان منزلك",
                        picon: Icons.home
                    ),
                    SizedBox(height: 20,),
                    defuletTextFormField(
                        controller: cvcontroller,
                        validator: (value) {

                        },
                        keyboardType: TextInputType.text,
                        labletext: "ادخل بياناتك  وماهلك وخبراتك",
                        picon: Icons.calendar_view_week_rounded,
                    ),
                    SizedBox(height: 20,),
                    ConditionalBuilder(
                      condition: state is! AppLodingUplodeImagelawyer &&
                          state is! AppLodingSignUplawyer,
                      builder: (context) =>
                          defauletButton(function: () async {
                            if (formkey.currentState!.validate()) {
                              Future<bool> isEmailExists = modle
                                  .checkEmailExists(
                                  emailcontroller.text);
                              if (await isEmailExists) {
                                print("================");
                                print(
                                    'البريد الإلكتروني موجود في قاعدة البيانات!');
                                print("================");
                              }
                              else {
                                if (lowyerimage != null) {
                                  modle.uplodeImagePickerDatalawyer(
                                    name: namecontroller.text,
                                    email: emailcontroller.text,
                                    password: visbletpasswordcontroller.text,
                                    phone: phonecontroller.text,
                                    age: agecontroller.text,
                                    idcard: idcardcontroller.text,
                                    address: addresscontroller.text,
                                    cv: cvcontroller.text
                                  );
                                }
                                else {
                                  modle.Signuplawyer(
                                    name: namecontroller.text,
                                    email: emailcontroller.text,
                                    password: visbletpasswordcontroller.text,
                                    phone: phonecontroller.text,
                                    age: agecontroller.text,
                                    idcard: idcardcontroller.text,
                                    address: addresscontroller.text,
                                    cv: cvcontroller.text
                                  );
                                }
                              }
                            }
                          }, text: "انشاء الحساب", width: 300.0),
                      fallback: (context) => CircularProgressIndicator(),),
                    defualetTextButton(text: 'لدي حساب', function: ()
                    {
                      Navigator.pop(context);
                    })


                  ],
                ),
              ),
            ),


          );
        },
      ),
    );
  }
   bool isValidEmail(String email) {
     // قد تقوم هنا بتحقق من صحة البريد الإلكتروني باستخدام تعبير مناسب
     // يمكنك استخدام RegExp أو حتى حزم التحقق من البريد الإلكتروني المتاحة.
     // في هذا المثال، سأستخدم بساطة لتحقق من وجود '@' و '.' في البريد الإلكتروني.
     return email.contains('@') && email.contains('.');
   }
   bool containsUppercase(String value) {
     return value.contains(RegExp(r'[A-Z]'));
   }

   bool containsLowercase(String value) {
     return value.contains(RegExp(r'[a-z]'));
   }

   bool containsNumber(String value) {
     return value.contains(RegExp(r'[0-9]'));
   }

}
