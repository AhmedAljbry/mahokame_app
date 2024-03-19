
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mohakma_app/Modle/Auth/LawyerModle.dart';
import 'package:mohakma_app/Modle/Comp/lawyercall.dart';
import 'package:mohakma_app/Modle/UserMessage.dart';
import 'package:mohakma_app/Module/Lawyer/Message.dart';
import 'package:mohakma_app/Module/comp_invi/invi_Screen.dart';
import 'package:mohakma_app/shared/Cubit/Comp_Cubit/comp_cubit.dart';
import 'package:mohakma_app/shared/components/components.dart';
import 'package:mohakma_app/shared/network/SharedPrefnale/Cach_Halper.dart';
import 'package:rating_summary/rating_summary.dart';

import '../../shared/Cubit/Lawyer&User Message/lawyer_user_message_cubit.dart';

class LawyerMessage extends StatelessWidget {
  LawyerMessage({super.key});


  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LawyerUserMessageCubit()..getUserMessage(),
      child: BlocConsumer<LawyerUserMessageCubit, LawyerUserMessageState>(
        listener: (context, state) {
          // TODO: implement listener
        },
        builder: (context, state) {
          var modle= LawyerUserMessageCubit.get(context);
          return Scaffold(
            appBar: AppBar(),
            body:ListView.separated(itemBuilder:(context, index) => buildUserlawyer(modle.umlist[index],context),
                separatorBuilder: (context, index) => Divider(),
                itemCount: modle.umlist.length),
          );
        },
      ),
    );
  }

  Widget buildUserlawyer(UserMessage modle,context)=>InkWell(
    onTap: ()
    {
      navigatorto(context, Message(name: modle.name, uId: modle.sandid,luId: modle.resaveid, image: modle.imagelawyer,  namelawyer: modle.namelawyer, imageuser: modle.image));
    },
    child: Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              CircleAvatar(
                backgroundImage: NetworkImage(modle.imagelawyer!??modle.image),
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


        ],
      ),
    ),
  );

}
