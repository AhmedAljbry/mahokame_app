import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mohakma_app/Modle/Auth/AuthModle.dart';
import 'package:mohakma_app/Modle/Auth/LawyerModle.dart';
import 'package:mohakma_app/Modle/Comp/lawyercall.dart';
import 'package:mohakma_app/Module/Lawyer/Message.dart';
import 'package:mohakma_app/Module/comp_invi/invi_Screen.dart';
import 'package:mohakma_app/shared/Cubit/Comp_Cubit/comp_cubit.dart';
import 'package:mohakma_app/shared/components/components.dart';
import 'package:mohakma_app/shared/network/SharedPrefnale/Cach_Halper.dart';
import 'package:rating_summary/rating_summary.dart';

class UserLawyerScreen extends StatelessWidget {
   UserLawyerScreen({super.key, required this.name, required this.nameCall, required this.uId, required this.disc, required this.phone, required this.type, required this.informe});
  final String name;
  final String nameCall;
  final String phone;
  final String uId;
  final String disc;
  final String type;
  final String informe;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CompCubit()..getUserLaywyer()..getUser(),
      child: BlocConsumer<CompCubit, CompState>(
        listener: (context, state) {
          // TODO: implement listener
        },
        builder: (context, state) {
        var modle= CompCubit.get(context);
          return Scaffold(
            appBar: AppBar(),
            body:ListView.separated(itemBuilder:(context, index) => buildUserlawyer(modle.lmodle[index],context,modle),
                separatorBuilder: (context, index) => Divider(),
                itemCount: modle.lmodle.length),
          );
        },
      ),
    );
  }

  Widget buildUserlawyer(LawyerModle modle,context,CompCubit cubit,)=>Padding(
    padding: const EdgeInsets.all(8.0),
    child: GestureDetector(
      onTap: ()
      {

        cubit.chingShowe();
      },
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              CircleAvatar(
                backgroundImage: NetworkImage(modle.image!),
                radius: 40,
              ),

              Padding(
                padding: const EdgeInsets.all(18.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(modle.name),
                    Text("****"),
                  ],
                ),
              )

            ],
          ),
          if( cubit.isdisclawyer==true)
                 Container(
            color: Colors.grey,
            child: Column(
              children: [
                RatingSummary(
                  counter: 13,
                  average: 3.846,
                  showAverage: true,
                  counterFiveStars: 5,
                  counterFourStars: 4,
                  counterThreeStars: 2,
                  counterTwoStars: 1,
                  counterOneStars: 1,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    defauletButton(function: ()
                    {
                      print("=======================");
                      print(cubit!.auth!.image!);
                      print("=======================");
                      navigatorto(context, Message(
                        name: name, uId:uId,
                        nameCall: nameCall,
                        disc:disc,
                        luId: modle.uId,
                        image: modle.image!,
                        type:type ,
                        phone: phone,
                        informe:informe,
                        namelawyer: modle.name,
                        imageuser: cubit!.auth!.image!,

                      ));
                    }, text: "مراسلة "),
                    SizedBox(width:20,),

                  ],
                ),
              ],
            ),
          )
        ],
      ),
    ),
  );

}
