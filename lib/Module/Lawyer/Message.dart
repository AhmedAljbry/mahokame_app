import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mohakma_app/Modle/Auth/LawyerModle.dart';
import 'package:mohakma_app/Modle/LawyerMessageModle.dart';
import 'package:mohakma_app/Module/Message/Image_Massege.dart';
import 'package:mohakma_app/shared/components/components.dart';
import 'package:mohakma_app/shared/network/SharedPrefnale/Cach_Halper.dart';

import '../../shared/Cubit/Lawyer&User Message/lawyer_user_message_cubit.dart';

class Message extends StatelessWidget {
   Message({super.key, required this.name, required this.uId,  this.nameCall,  this.disc, required this.luId, required this.image,  this.type,  this.phone,  this.informe, required this.namelawyer, required this.imageuser});

  final String name;
  late String? nameCall;
  final String uId;
   late String? disc;
   late String? type;
  final String luId;
  final String image;
  final String imageuser;
   late String? phone;
   late String? informe;
  final String namelawyer;

  var sand=TextEditingController();
  var formkey=GlobalKey<FormState>();
  var scaffoldkey=GlobalKey<ScaffoldState>();

   LawyerModle? lawyermodle;
  List<IconData> icon=
  [
    Icons.image,
    Icons.file_open,
    Icons.gps_fixed,
    Icons.person,
    Icons.play_circle_outline
  ];

  List<String> text=
  [
    "المعرص",
    "ملف",
    "موقع",
    "حهة اتصال",
    "مقطع صوتي",
  ];
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
  create: (context) => LawyerUserMessageCubit()..getUserLaywyer()..gett(),
  child: Builder(
      builder: (context)
      {

        LawyerUserMessageCubit.get(context).getsendmessage(resavid:luId,sand:uId );
       // LawyerUserMessageCubit.get(context).CreateUserLawyer(sandid: luId, name: nameCall, image: image);
        LawyerUserMessageCubit.get(context).createUser(sandid: uId, name: name,image: imageuser,imagelawyer:image,namelawyer:namelawyer!,resaveid: luId  );

      return BlocConsumer<LawyerUserMessageCubit, LawyerUserMessageState>(
      listener: (context, state) {
       if(state is AppSusccsesFilePickerIniv)
         {
          // navigatorto(context, MessageImage(name: name,sandid: uId,fileimage: LawyerUserMessageCubit.get(context).FileIni,));
         }
      },
      builder: (context, state) {
        var modle=LawyerUserMessageCubit.get(context);




        return Scaffold(
                key: scaffoldkey,
                appBar: AppBar(
                  leading:CircleAvatar(
                    backgroundImage: NetworkImage(image),
                  ) ,
                  title: Text(name),
                  actions:
                  [
                    defauletButton(function: ()
                    {
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return AlertDialog(
                            title: Text('توكيل المحامي'),
                            content: Text("يرجى النوكيل بعد الاتفاق"),
                            actions: <Widget>[
                              defauletButton(function: ()
                              {
                                modle.filePicker();
                              }, text: 'اختيار ملف الدعوة'),

                                  SizedBox(height: 20,),

                              ConditionalBuilder(
                                  condition: state is !AppLodingSetIniv,
                                  builder: (context) =>      defauletButton(function: ()
                          {
                          if(modle.path!=null)
                          {
                          modle.setInvi(
                          namecomp: nameCall!,
                          phonecomp: phone!,
                          addresscomp: "addresscomp",
                          typecomp: type!,
                          Datecomp: DateTime.now().toString(),
                          pernamecomp: name,
                          discInvi: informe!,
                          reason: disc!,
                          islawyerInvi: true,
                          disccomp: "",
                          namelawyerInvi: namelawyer,
                          );
                          }
                          else
                          {
                          toastshow(text: "اختار ملف الدعوة من اجل الرفع ", state: TostState.Warning);
                          }
                          }, text: 'رفع الدعوة'),
                                  fallback: (context) => Center(child: CircularProgressIndicator()),)
                              ,SizedBox(height: 20,),
                              defauletButton(function: ()
                              {
                                Navigator.pop(context);
                              }, text: 'إغلاق')

                            ],
                          );
                        },
                      );

                    },
                        text: "توكيل ",width: 70.0),
                  ],
                ),
                body:Column(
                  children: [
                    Expanded(
                        child: ConditionalBuilder(
                            condition: modle.message.length>0,
                            builder: (context) => ListView.separated(
                                itemBuilder: (context, index)
                                {
                                  MessageModle messageModle= modle.message[index];
                                  if(uId==messageModle.sendid)
                                  {
                                    return _buildSenderMessageimage(context:context,modle: messageModle,state: state );
                                  }
      
                                  else if(uId==messageModle.resaveid)
                                  {
                                    return _buildRecevierMessageimage(messageModle, context,state);
                                  }
                                } ,
                                separatorBuilder:(context, index) => SizedBox(height: 20),
                                itemCount: modle.message.length),
                            fallback:(context) =>Center(child: CircularProgressIndicator()))),

                    Container(
                      height: 45.0,
                      clipBehavior: Clip.antiAliasWithSaveLayer,
                      decoration: BoxDecoration(
                        border: Border.all(
                          width: 1.0,
                          color: Colors.grey.withOpacity(0.3),
                        ),
                        borderRadius: BorderRadius.circular(
                          15.0,
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsetsDirectional.only(
                          start: 15.0,
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: TextFormField(
                                onFieldSubmitted:(value) {
      
                                },
                                controller: sand,
                                decoration: InputDecoration(
                                  border: InputBorder.none,
                                  hintText: 'type your message here ...',
                                  hintStyle: Theme.of(context).textTheme.caption,
                                ),
                              ),
                            ),
                            Container(
                              height: 45.0,
                              color: Colors.blueAccent.withOpacity(0.6),
                              child: MaterialButton(
                                onPressed: ()
                                {

                                  modle.sendmessage(
                                      message: sand.text,
                                      datetime: DateTime.now().toString(),
                                      resaveid:luId);
                                  sand.text='';
                                },
                                minWidth: 1.0,
                                child: Icon(
                                  Icons.send,
                                  size: 16.0,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            Container(
                              height: 45.0,
                              color: Colors.blueAccent.withOpacity(0.6),
                              child: MaterialButton(
                                onPressed: ()
                                {

                                  scaffoldkey.currentState!.showBottomSheet((context) => Container(color: Colors.red,width: double.infinity,height: 300,
      
                                    child: SingleChildScrollView(
                                      physics:BouncingScrollPhysics(),
                                      scrollDirection: Axis.horizontal,
                                      child: Row(
                                        children: [
                                          Column(
                                            children: [
                                              CircleAvatar(
      
                                                child: IconButton(icon: Icon(Icons.image,color:Colors.blue ,size: 70),onPressed: ()
                                                {

                                                 

                                                },),
                                                backgroundColor: Colors.white,
                                                radius: 50,
                                              ),
                                              SizedBox(
                                                height: 10,
                                              ),
                                              Text("المعرض"),
                                            ],
                                          ),
                                          Column(
                                            children: [
                                              CircleAvatar(
      
                                                child: IconButton(icon: Icon(Icons.file_open,color:Colors.blue ,size: 70),onPressed: ()
                                                {
                                                  //modle.filePicker(type: FileType.custom,allowedExtensions: ["pdf","docx"]);
                                                },),
                                                backgroundColor: Colors.white,
                                                radius: 50,
                                              ),
                                              SizedBox(
                                                height: 10,
                                              ),
                                              Text("ملف"),
                                            ],
                                          ),
                                          Column(
                                            children: [
                                              CircleAvatar(
      
                                                child: IconButton(icon: Icon(Icons.local_activity,color:Colors.blue ,size: 70),onPressed: ()
                                                {
      
                                                },),
                                                backgroundColor: Colors.white,
                                                radius: 50,
                                              ),
                                              SizedBox(
                                                height: 10,
                                              ),
                                              Text("الموقع"),
                                            ],
                                          ),
                                          Column(
                                            children: [
                                              CircleAvatar(
      
                                                child: IconButton(icon: Icon(Icons.person,color:Colors.blue ,size: 70),onPressed: ()
                                                {
      
                                                },),
                                                backgroundColor: Colors.white,
                                                radius: 50,
                                              ),
                                              SizedBox(
                                                height: 10,
                                              ),
                                              Text("حهة اتصال"),
                                            ],
                                          ),
                                          Column(
                                            children: [
                                              CircleAvatar(
      
                                                child: IconButton(icon: Icon(Icons.image,color:Colors.blue ,size: 70),onPressed: ()
                                                {
                                                  //modle.filePicker(type: FileType.image,);
                                                },),
                                                backgroundColor: Colors.white,
                                                radius: 50,
                                              ),
                                              SizedBox(
                                                height: 10,
                                              ),
                                              Text("صوت"),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  )
      
                                  );},
                                minWidth: 1.0,
                                child: Icon(
                                  Icons.image,
                                  size: 16.0,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                )
            );
      },
      );
      }
    ),
);


  }
   Align _buildSenderMessage(MessageModle modle,context) {
     return Align(
       alignment: AlignmentDirectional.centerStart,
       child: Container(
         decoration: BoxDecoration(
           color: Colors.blueAccent.withOpacity(0.2),
           borderRadius: BorderRadiusDirectional.only(
             bottomEnd: Radius.circular(10.0),
             topEnd: Radius.circular(10.0),
             topStart: Radius.circular(10.0),
           ),
         ),
         padding: const EdgeInsets.symmetric(
           vertical: 5.0,
           horizontal: 10.0,
         ),
         child: Image(
           width: 300,
           image: NetworkImage(modle.messageimage),
         ),
       ),
     );
   }
   Align _buildRecevierMessage(MessageModle modle,context) {
     return Align(
       alignment: AlignmentDirectional.centerEnd,
       child: Container(

         decoration: BoxDecoration(
           color: Colors.grey[300],
           borderRadius: BorderRadiusDirectional.only(
             bottomStart: Radius.circular(10.0),
             topEnd: Radius.circular(10.0),
             topStart: Radius.circular(10.0),
           ),
         ),
         padding: const EdgeInsets.symmetric(
           vertical: 5.0,
           horizontal: 10.0,
         ),
         child: Text(modle.message),
       ),
     );
   }
   Align _buildSenderMessageimage({MessageModle? modle, context,state}) {
     return Align(
       alignment: AlignmentDirectional.centerStart,
       child: Column(
         crossAxisAlignment: CrossAxisAlignment.start,
         mainAxisAlignment: MainAxisAlignment.start,
         children: [
           Container(
             decoration: BoxDecoration(
               color: Colors.blueAccent.withOpacity(0.2),
               borderRadius: BorderRadiusDirectional.only(
                 bottomEnd: Radius.circular(10.0),
                 topEnd: Radius.circular(10.0),
                 topStart: Radius.circular(10.0),
               ),
             ),
             padding: const EdgeInsets.symmetric(
               vertical: 5.0,
               horizontal: 10.0,
             ),
             child: Text(modle!.message),
           ),
           if(modle.messageimage!='')
             Container(
               decoration: BoxDecoration(
                 color: Colors.blueAccent.withOpacity(0.2),
                 borderRadius: BorderRadiusDirectional.only(
                   bottomEnd: Radius.circular(10.0),
                   topEnd: Radius.circular(10.0),
                   topStart: Radius.circular(10.0),
                 ),
               ),
               padding: const EdgeInsets.symmetric(
                 vertical: 5.0,
                 horizontal: 10.0,
               ),
               child: Image(
                   width: 300,
                   image: NetworkImage(modle.messageimage)
               ),
             ),
         ],
       ),
     );
   }
   Align _buildRecevierMessageimage(MessageModle modle,context,state) {
     return Align(
       alignment: AlignmentDirectional.centerEnd,
       child: Column(

         crossAxisAlignment: CrossAxisAlignment.start,
         mainAxisAlignment: MainAxisAlignment.start,
         children: [
           Container(

             decoration: BoxDecoration(
               color: Colors.grey[300],
               borderRadius: BorderRadiusDirectional.only(
                 bottomStart: Radius.circular(10.0),
                 topEnd: Radius.circular(10.0),
                 topStart: Radius.circular(10.0),
               ),
             ),
             padding: const EdgeInsets.symmetric(
               vertical: 5.0,
               horizontal: 10.0,
             ),
             child: Text(modle.message),
           ),
           if(modle.messageimage!='')
             Container(

               decoration: BoxDecoration(
                 color: Colors.grey[300],
                 borderRadius: BorderRadiusDirectional.only(
                   bottomStart: Radius.circular(10.0),
                   topEnd: Radius.circular(10.0),
                   topStart: Radius.circular(10.0),
                 ),
               ),
               padding: const EdgeInsets.symmetric(
                 vertical: 5.0,
                 horizontal: 10.0,
               ),
               child: Image(
                 width: 300,
                 image: NetworkImage(modle.messageimage),
               ),
             ),
         ],
       ),
     );
   }

   Widget multbulid({required IconData icon, required String txt})=>Column(
     children: [
       CircleAvatar(

         child: IconButton(icon: Icon(icon,color:Colors.blue ,size: 70),onPressed: (){},),
         backgroundColor: Colors.white,
         radius: 50,
       ),
       SizedBox(
         height: 10,
       ),
       Text(txt),
     ],
   );


}



