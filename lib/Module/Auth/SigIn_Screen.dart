import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mohakma_app/Module/comp_invi/Comp_invi.dart';
import 'package:mohakma_app/shared/Cubit/Auth_Cubit/auth_cubit.dart';
import 'package:mohakma_app/shared/components/components/components.dart';

import '../../shared/network/SharedPrefnale/Cach_Halper.dart';

class SignInScreen extends StatelessWidget {
  SignInScreen({super.key});

  var emailcontroller = TextEditingController();
  var passwordcontroller = TextEditingController();
  var formkey=GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthCubit(),
      child: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if(state is AppSucssesSignIn)
            {
              Cach_Halper.save(key: 'uId', value:state.auth.uId).then((value)
              {
                toastshow(text: state.auth.name, state: TostState.Succes);
                navigatorto(context, Comp_Invi());
              });

            }
          else if( state is AppErrorSignIn)
            {
              toastshow(text: "البريد الاكتروني او كلمة سر غير متطابقين", state: TostState.Error);
            }
        },
        builder: (context, state) {
         var modle= AuthCubit.get(context);
          return Scaffold(
            appBar: AppBar(),
            body: Form(
              key: formkey,
              child: Column(
                children: [

                  Text("تسحيل دخول "),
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

                  ConditionalBuilder(
                      condition: state is !AppLodingSignIn,
                      builder: (context) =>defauletButton(function: ()
                      {
                          modle.SignIn(email: emailcontroller.text, password: passwordcontroller.text);
                      }, text: "تسجيل دخول",width: 300.0),
                      fallback: (context) => Center(child: CircularProgressIndicator()),)

                ],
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
