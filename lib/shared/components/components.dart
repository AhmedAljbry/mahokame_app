
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:mohakma_app/styles/consts.dart';



Widget defauletButton({

 color=Colors.blue,
 width=200.0,
 double roudes=20.0,
 required  function,
 required String text,
})=>Container(

 width: width,
 decoration: BoxDecoration(
  borderRadius: BorderRadius.circular(roudes),
  color: color,
 ),
 child: MaterialButton(onPressed:function,
  child: Text("$text",style: TextStyle(
   color: Colors.white,

  ),),
 ),
);
defualetTextButton({
 required String text,
 required function
})=>
    TextButton( child:Text(text),onPressed: function,);


Widget defuletTextFormField({
 required TextEditingController controller,
 required  validator,
 IconData? sufix,
 bool ispassword=false,
 required TextInputType keyboardType,
 required String labletext,
 onChanged,
 Submitted,
 onTap,
 required IconData picon,
 VoidCallback? suffixpass,
 bool isClock=true,
})

{
 return TextFormField(
     onTap:onTap ,
     keyboardType: keyboardType,
     obscureText:ispassword ,
     controller: controller,
     decoration:InputDecoration(
      label: Text(labletext),
      prefix: Icon(picon),
      border: OutlineInputBorder(
       borderRadius: BorderRadius.circular(20.0),
      ),
      suffixIcon:sufix!=null ? IconButton(
          onPressed:suffixpass,
          icon: Icon(sufix)):null,

     ),
     onChanged: onChanged,
     onFieldSubmitted:Submitted ,
     validator:validator
 );
}
Widget strbulder(Map modle,context)
{
 return Padding(padding:
 EdgeInsets.all(20.0),
     child:
     Row(
      children: [
       CircleAvatar(
        radius: 40.0,
        child: Text('${modle['time']}'),
       ),
       Expanded(child:Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
         Text('${modle['title']}'),
         Text('${modle['data']}'),

        ],
       )
       ),
       IconButton(onPressed: (){

       }, icon: Icon(Icons.check_box_outlined),color: Colors.blue),
       IconButton(onPressed: (){
        //AppCubit.get(context).updateDate(staute: "don", id: modle['id']);
       }, icon: Icon(Icons.archive_outlined),color: Colors.black,),
      ],
     )
 );
}
Widget buildArticalitem(articles,context)
{
 return  InkWell(
  onTap:()
  {

  // navigatorto(context, WebviewScrren(articles['url']));

  },
  child: Padding(
   padding: const EdgeInsets.all(8.0),
   child: Row(

    children: [
     Container(
      width: 120.0,
      height: 120.0,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.0),
          image: DecorationImage(
           image: NetworkImage("${articles['urlToImage']}"),
           fit: BoxFit.cover,
          )
      ),
     ),
     SizedBox(width: 10.0,),
     Expanded(
      child: Container(
       height: 120.0,
       child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
         Expanded(
          child: Container(
           child: Text("${articles['title']}",style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.w600,
           ),
               overflow: TextOverflow.ellipsis,
               maxLines: 3),
          ),
         ),


         Text("${articles['publishedAt']}",style: TextStyle(
          color: Colors.grey,
         ),)
        ],
       ),
      ),
     )],
   ),
  ),
 );
}
Widget myDivader()
{
 return SizedBox(
  child: Container(
   height: 1.0,
   width: double.infinity,
   color: Colors.grey,
  ),
 );
}
// Widget articaleBluder(list,context)
// {
//  return ConditionalBuilder(condition:list.length>0 , builder:(context) =>
//      ListView.separated(
//          physics: BouncingScrollPhysics(),
//          itemBuilder: (context, index) => buildArticalitem(list[index],context) ,
//          separatorBuilder: (context, index) =>myDivader(), itemCount: list.length), fallback:(context) =>
//      Center(child: CircularProgressIndicator()),);
// }
void navigatorto(context,widget)=>Navigator.push(context, MaterialPageRoute(builder:(context) => widget));
void navigatortoAndFinsh(context,widget)=>Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder:(context) =>widget), (route) => false);
void toastshow({
 required String text,
 required TostState state,
})
{
 Fluttertoast.showToast(
     msg: text,
     toastLength: Toast.LENGTH_SHORT,
     gravity: ToastGravity.CENTER,
     timeInSecForIosWeb: 5,
     backgroundColor: chosecolor(state),
     textColor: Colors.white,
     fontSize: 19.0
 );
}
enum TostState{Succes,Error,Warning}
Color chosecolor(TostState state)
{
 Color color;
 switch(state)
 {
  case TostState.Succes:
   color=Colors.green;
   break;
  case TostState.Error:
   color=Colors.red;
   break;
  case TostState.Warning:
   color=Colors.amber;
   break;

 }
 return color;
}
enum TypeCompState{Personal,Civil,Criminal}
String chosComp(TypeCompState state)
{
 String  comp;
 switch(state)
 {
  case TypeCompState.Personal:
   comp="شخصية";
   break;
  case TypeCompState.Civil:
   comp="مدني";
   break;
  case TypeCompState.Criminal:
   comp="جنائي";
   break;

 }
 return comp;
}
Widget featureButton({String? title, icon}) {
 return Row(
  children: [
   Image.asset(
    icon,
    width: 60,
    fit: BoxFit.fill,
   ),
   10.widthBox,
   title!.text.semiBold.color(darkFontGrey).make(),
  ],
 )
     .box
     .width(200)
     .margin(EdgeInsets.symmetric(horizontal: 4))
     .white
     .roundedSM
     .padding(EdgeInsets.all(4))
     .outerShadow
     .make();
}

Widget detilsCard({width, String? count, String? title}) {
 return Column(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
   count!.text.bold.color(darkFontGrey).size(16).make(),
   5.heightBox,
   title!.text.color(darkFontGrey).make(),
  ],
 ).box.height(70).white.rounded.width(width).padding(EdgeInsets.all(4)).make();
}
