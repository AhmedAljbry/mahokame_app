import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:meta/meta.dart';
import 'package:mohakma_app/Modle/Auth/AuthModle.dart';
import 'package:mohakma_app/Modle/Auth/LawyerModle.dart';
import 'package:mohakma_app/Modle/Comp/CallLawyerModle.dart';
import 'package:mohakma_app/Modle/Comp/CompModle.dart';
import 'package:mohakma_app/Modle/LawyerMessageModle.dart';
import 'package:mohakma_app/Modle/UserMessage.dart';
import 'package:mohakma_app/Module/comp_invi/CallLawyer.dart';
import 'package:mohakma_app/shared/components/constants.dart';

part 'lawyer_user_message_state.dart';

class LawyerUserMessageCubit extends Cubit<LawyerUserMessageState> {
  LawyerUserMessageCubit() : super(LawyerUserMessageInitial());
  static LawyerUserMessageCubit get(context)=> BlocProvider.of(context);




  LawyerModle? lmodle;
  AuthModle? amodle ;
  List<AuthModle>listmodle=[];
  CallLawyer? callLawyer;
  List<MessageModle> message=[];
  List<LawyerModle>listmodlelawyer=[];

  void getUserLaywyer()
  {
    emit(AppLodingGetlawyer());
    FirebaseFirestore.instance.collection("Lawyer").get().then((value)
    {
      value.docs.forEach((element) {
        listmodlelawyer.add(LawyerModle.formjson(element.data()));
      });

      emit(AppSusccsesGetlawyer());
    }).catchError((err)
    {
      print(err);
      emit(AppErrorGetlawyer(err: err.toString()));
    });
  }
  void SentUser({
    required String name,
    required String nameCall,
    required String useruId,
    required String dic,
    required String uId,

})
  {
    emit(AppSetLodingCallLawyerState());
    callLawyer=CallLawyer(name: name, nameCall: nameCall, useruId: useruId, dic: dic);
    FirebaseFirestore.instance.collection("Lawyer").doc(uId).collection("call").doc(uId).set(callLawyer!.tomap()).then((value)
    {
      emit(AppSetCallLawyerSuccessState());
    }).catchError((err)
    {
      emit(AppSetErrorCallLawyerState(err.toString()));
    });
  }

  void createUser(
  {
    required String sandid,
    required String name,
    required String image,
    required String resaveid,
    required String imagelawyer,
    required String namelawyer,
})
  {
    emit(AppLodingSetMessageUser());
    FirebaseFirestore.instance.collection("Chat").doc(uId).set({
      "sandid":"$sandid",
      "name":"$name",
      "image":"$image",
      "resaveid":"$resaveid",
      "imagelawyer":"$imagelawyer",
      "namelawyer":"$namelawyer",
    }).then((value)
    {
      emit(AppSusccsesSetMessageUser());
    }).catchError((err)
    {
      emit(AppErrorSetMessageUser(err: err.toString()));
    });
  }

  void CreateUserLawyer(
  {
    required String sandid,
    required String name,
    required String image,
})
  {
    emit(AppLodingSetMessageLawyer());
    FirebaseFirestore.instance.collection("Chat").doc(sandid).set({
      "sandid":"$sandid",
      "name":"$name",
      "image":"$image",
    }).then((value)
    {
      emit(AppSusccsesSetMessageLawyer());
    }).catchError((err)
    {
      emit(AppErrorSetMessageLawyer(err: err.toString()));
    });
  }
  List ss=[];
  void gett()
  {
    emit(AppLodingGetMessageUser());
    FirebaseFirestore.instance.collection("Chat").get().then((value)
    {
      value.docs.forEach((element) {
        ss.add(element!.data());

      });
      emit(AppSusccsesGetMessageUser());
    }).catchError((err){
      emit(AppErrorGetMessageUser(err: err.toString()));
    });
  }
  void sendmessage({
    required String message,
    required String datetime,
    required String resaveid,

    String? messageimage,
  })
  {
    emit(AppUplodeLodingChatemessageState());
    MessageModle modle=MessageModle(

        message: message,
        messageimage: messageimage??'',
        datetime: datetime,
        sendid: uId!,
        resaveid: resaveid
    );
    FirebaseFirestore.instance.collection('Chat').doc(uId).collection('chats').doc(resaveid).collection('messages').add(modle.tomap()).then((value)
    {
      emit(AppUplodeChatemessageSuccessState());
    }).catchError((err)
    {
      emit(AppUplodeErrorChatemessageState(err.toString()));
    });
    FirebaseFirestore.instance.collection('Chat').doc(resaveid).collection('chats').doc(amodle!.uId).collection('messages').add(modle.tomap()).then((value)
    {
      emit(AppUplodeChatemessageSuccessState());
    }).catchError((err)
    {
      emit(AppUplodeErrorChatemessageState(err.toString()));
    });
  }
  MessageModle? m;
  void getsendmessage(
      {
        String? resavid,
        String? sand,
      })
  {
    emit(AppGetLodingChatemessageState());

    FirebaseFirestore.instance.collection('Chat').doc(sand).collection('chats').doc(resavid).collection('messages').orderBy('datetime').snapshots().listen((event)
    {
      message=[];
      event.docs.forEach((element)
      {

        message.add(MessageModle.formjson(element.data()));

      });
      emit(AppGeteChatemessageSuccessState());
      print("==================");
      print(message);
      print("==================");
    });
  }
  final ImagePicker chatimages = ImagePicker();
  File? profilechatimage;

  Future<void> getChatImageData() async {
    final XFile? PickedFile = await chatimages.pickImage(
        source: ImageSource.gallery);
    if (PickedFile != null) {
      this.profilechatimage = File(PickedFile.path);
      emit(AppUplodeImageChatemessageSuccessState());
    }
    else {
      print("No image Selectd");
      emit(AppUplodeImageErrorChatemessageState("خطاء في الصورة"));
    }
  }

  Future uplodeChatImageData({
    required String message,
    required String datetime,
    required String resaveid,

  }) {
    emit(AppGetLodingImageChatemessageState());
    return FirebaseStorage.instance.ref()
        .child("chatimage/${amodle!.name}/${Uri
        .file(profilechatimage!.path)
        .pathSegments
        .last}")
        .putFile(this.profilechatimage!).then((value) async
    {
      await value.ref.getDownloadURL().then((value) {
        emit(AppGeteChateImagemessageSuccessState());
        sendmessage(message: message,
          datetime: datetime,
          resaveid: resaveid,
          messageimage: value,
        );
      }).catchError((err) {
        emit(AppGetErrorImageChatemessageState(err.toString()));
      });
    }).catchError((err) {
      emit(AppGetErrorImageChatemessageState(err.toString()));
    });
  }
  void deletimage()
  {

  }



  List<File> images = [];

  Future<void> pickImages() async {
    emit(AppLodingChingmeessage());
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['jpg', 'jpeg', 'png'],
      allowMultiple: true,
    );

    if (result != null) {
      List<File> files = result.paths.map((path) => File(path!)).toList();
        images.addAll(files);
        emit(AppSusccsesChingmeessage());
    }
  }
  var FileIni;
  var nameFileIni;
  Future<void> filePicker() async {
    emit(AppLodingFilePickerIniv());
    await FilePicker.platform.pickFiles(type: FileType.custom,allowedExtensions: ["pdf","docx"]).then((value)
    {
      emit(AppSusccsesFilePickerIniv());
      FileIni=value!.paths.last;
      nameFileIni=value!.names.last;

      print(value.paths.last);

    }).catchError((err)
    {
      emit(AppErrorFilePicker(err: err));
      print(err);
    }) ;

  }
  InvitationModle? invitationModle;
  CompModle? compModle;
  var UniqueID =generateUniqueID();
  bool iscomp=false;

  void setComp_Invi({
    required String namecomp,
    required String phonecomp,
    required String addresscomp,
    required String typecomp,
    required String Datecomp,
    required String pernamecomp,
    required String disccomp,
    required String reason,


  }) {
    emit(AppLodingSetComp_Invi());

    compModle = CompModle(
      namecomp: namecomp,
      phonecomp: phonecomp,
      addresscomp: addresscomp,
      typecomp: typecomp,
      Datecomp: Datecomp,
      pernamecomp: pernamecomp,
      reason: reason,
      doccomp: UniqueID,
      uIduser: uId!,
    );
    FirebaseFirestore.instance.collection("Comp_Invi").doc(UniqueID).set(
        compModle!.tomap()).then((value) {

      emit(AppSusccsesSetComp_Invi());
    }).catchError((err) {
      print(err.toString());
      emit(AppErrorSetComp_Invi(err: err));
    });
  }

  List<CompModle> complist=[];
  void getComp()
  {
    emit(AppLodingGetComp_Invi());
    FirebaseFirestore.instance.collection("Comp_Invi").get().then((value)
    {
      value.docs.forEach((element) {

        complist.add(CompModle.formjson(element.data()));
      });
      emit(AppSusccsesGetComp_Invi());
    }).catchError((err)
    {
      print(err.toString());
      emit(AppErrorGetComp_Invi(err: err));
    });
  }
  var path;
  bool isswitch=false;

  void uplode()
  {
    emit(AppLodingUplodeIniv());
    FirebaseStorage.instance.ref()
        .child("User/$nameFileIni/${Uri.dataFromString(nameFileIni.toString())}")
        .putString(this.nameFileIni!).then((value) {
      value.ref.getDownloadURL().then((value) {
        path=value;
        emit(AppSusccsesUplodeIniv());

      }).catchError((err) {

        emit(AppErrorUplodeIniv(err: err));
        print(err);
      });
    }).catchError((err) {
      emit(AppErrorUplodeIniv(err: err));
      print(err);
    });
  }
  void chingswitch(value)
  {
    isswitch=value;
    emit(AppchingiswitchIniv());
  }

  void setInvi(
      {
        String? namelawyerInvi,
        required String discInvi,
        required String reason,
        required bool islawyerInvi,
        required String namecomp,
        required String phonecomp,
        required String addresscomp,
        required String typecomp,
        required String Datecomp,
        required String disccomp,
        required String pernamecomp,

      })
  {

    var UniqueIDIniv =generateUniqueID();

    uplode();
    invitationModle=InvitationModle(

      namelawyerInvi: namelawyerInvi!,
      discInvi: discInvi,
      FileInvi: path.toString(),
      islawyerInvi: isswitch,
    );

    emit(AppLodingSetIniv());

    setComp_Invi(namecomp: namecomp, phonecomp: phonecomp, addresscomp: addresscomp, typecomp: typecomp,
      Datecomp: Datecomp, pernamecomp: pernamecomp, disccomp: disccomp, reason: reason,);
    // ignore: avoid_single_cascade_in_expression_statements
    FirebaseFirestore.instance.collection("Comp_Invi").doc(compModle!.doccomp).collection("Invi").doc(UniqueIDIniv).set(invitationModle!.tomap()).then((value)
    {

      emit(AppSusccsesSetIniv());
    }).catchError((err)
    {
      emit(AppErrorSetIniv(err: err.toString()));
    });
  }
  
  
  List<UserMessage>umlist=[];
  UserMessage? userMessage;
  void getUserMessage()
  { 
    FirebaseFirestore.instance.collection("Chat").get().then((value)
    {
      value.docs.forEach((element) {

        umlist.add(UserMessage.formjson(element.data()));
      });
    });
  }
}

