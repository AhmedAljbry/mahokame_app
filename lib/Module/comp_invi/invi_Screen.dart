import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mohakma_app/Modle/Comp/lawyercall.dart';
import 'package:mohakma_app/Module/Lawyer/User_Lawyer_Screen.dart';
import 'package:mohakma_app/shared/Cubit/Comp_Cubit/comp_cubit.dart';
import 'package:mohakma_app/shared/network/SharedPrefnale/Cach_Halper.dart';

import '../../shared/components/components/components.dart';

class InviScreen extends StatelessWidget {
  InviScreen({super.key,  required this.namecomp, required this.phonecomp, required this.addresscomp, required this.typecomp, required this.Datecomp, required this.reason});

  var discInvi = TextEditingController();

  late String namecomp;
  late String phonecomp;
  late String addresscomp;
  late String typecomp;
  late String Datecomp;
  late String reason;
  late String uIdlawyer;
  late String namelawyer;
  var formkey=GlobalKey<FormState>();



  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CompCubit()..getUser()..getComp(),
      child: BlocConsumer<CompCubit, CompState>(
        listener: (context, state) {
          // TODO: implement listener
        },
        builder: (context, state) {
        var modle=CompCubit.get(context);

          return Scaffold(
            appBar: AppBar(),
            body: Form(
              key: formkey,
              child: Column(
                children: [
                  defuletTextFormField(
                      controller: discInvi,
                      validator: (value) {

                      },
                      keyboardType: TextInputType.text,
                      labletext: "ادخل تفاصيل دعوة",
                      picon: Icons.discount_rounded),

                  SizedBox(height: 20.0,),
                  Row(
                    children: [
                      Text("توكيل"),
                      Switch(value: modle.isswitch, onChanged: (value)
                      {
                        modle.chingswitch(value);
                      },),
                      if(modle.isswitch==true)
                        defauletButton(function: () {
                          navigatorto(context,
                              UserLawyerScreen(
                              name: modle.auth!.name,
                              nameCall: namecomp,
                                type:typecomp,
                              uId: modle.auth!.uId,
                              disc: reason,
                            phone:phonecomp,
                                informe:discInvi.text,
                          ));
                        }, text: "توكيل محامي",width: 150.0),

                    ],
                  ),
                  SizedBox(height: 20.0,),
                  if(!modle.isswitch)

                      defauletButton(function: () {
                        CompCubit.get(context).filePicker();
                      }, text: "ارفع ملف الدعوة",width: 400.0),
                      SizedBox(height: 20.0,),
                  if(!modle.isswitch)
                      defauletButton(function: () {
                        if(modle.isswitch==true)
                        {


                              namelawyer = Cach_Halper.getdata(key: "name") ;
                              uIdlawyer = Cach_Halper.getdata(key: "uIdUser");
                              modle.setInvi(
                                namecomp: namecomp,
                                phonecomp: phonecomp,
                                addresscomp: addresscomp,
                                typecomp: typecomp,
                                Datecomp: Datecomp,
                                pernamecomp: modle.auth!.name,
                                namelawyerInvi: namelawyer??"ليس موكل",
                                discInvi: discInvi.text,
                                islawyerInvi: modle.isswitch,
                                reason: reason,
                                disccomp: "",
                              );
                            }
                        else
                          {
                            modle.setInvi(
                              namecomp: namecomp,
                              phonecomp: phonecomp,
                              addresscomp: addresscomp,
                              typecomp: typecomp,
                              Datecomp: Datecomp,
                              namelawyerInvi: "ليس موكل محامي",
                              pernamecomp: modle.auth!.name,
                              discInvi: discInvi.text,
                              islawyerInvi: modle.isswitch,
                              reason: reason,
                              disccomp: '',
                            );
                          }
                          }, text: "تقديم دعوة",width: 400.0),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
