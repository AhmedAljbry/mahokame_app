import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mohakma_app/Modle/Auth/AuthModle.dart';
import 'package:mohakma_app/shared/Cubit/Comp_Cubit/comp_cubit.dart';
import 'package:mohakma_app/shared/components/components.dart';

class CompScreen extends StatelessWidget {
  CompScreen(
      {super.key, required this.name, required this.type, required this.date, required this.phone, required this.address, required this.reason});

  var disc = TextEditingController();
  final String name;
  final String type;
  final String date;
  final String phone;
  final String address;
  final String reason;
  AuthModle? am;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CompCubit()..getUser(),
      child: BlocConsumer<CompCubit, CompState>(
        listener: (context, state) {
          if(state is AppSusccsesSetComp)
            {
              toastshow(text: "تم تقديم الشكوة", state: TostState.Succes);
            }
        },
        builder: (context, state) {
          var modle=CompCubit.get(context);


          return Scaffold(
            appBar: AppBar(),
            body: SingleChildScrollView(
              child: Center(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    defuletTextFormField(
                        controller: disc,
                        validator: (value) {},
                        keyboardType: TextInputType.text,
                        labletext: "ادخل تفاصيل الشكوة",
                        picon: Icons.discount_rounded),

                  SizedBox(height: 20,),
                  ConditionalBuilder(
                      condition: state is !AppLodingSetComp,
                      builder: (context) =>   defauletButton(function: () {
                        modle.setcallComp(
                          namecomp: name,
                          phonecomp: phone,
                          addresscomp: address,
                          typecomp: type,
                          Datecomp: date,
                          disccomp: disc.text,
                          reason: reason,
                          pernamecomp: modle.auth!.name,
                        );
                      }, text: "تقديم الشكوة"),
                      fallback:(context) => Center(child: CircularProgressIndicator()), )
                  ],
                ),
              ),
            ),

          );
        },
      ),
    );
  }
}
