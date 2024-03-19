import 'dart:io';
import 'dart:typed_data';

import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';
import 'package:mohakma_app/Modle/Auth/AuthModle.dart';
import 'package:mohakma_app/Modle/Auth/LawyerModle.dart';
import 'package:mohakma_app/Modle/Comp/CompModle.dart';
import 'package:mohakma_app/shared/components/constants.dart';

part 'comp_state.dart';

class CompCubit extends Cubit<CompState> {
  CompCubit() : super(CompInitial());

  static CompCubit get(context) => BlocProvider.of(context);
  CompModle? compModle;

  final List<String> items = [
    "شخصية",
    "مدني",
    "جنائي",
  ];
  String? selectedValue;

  void chingDropdownButton(String value) {
    selectedValue = value;
    emit(AppChingeComp());
  }

  AuthModle? auth;

  void getUser() {
    emit(AppLodingGetUser());
    FirebaseFirestore.instance.collection("User").doc(uId).get().then((value) {
      auth = AuthModle.formjson(value.data()!);
      emit(AppSusccsesGetUser());
    }).catchError((err) {
      emit(AppErrorGetUser(err: err.toString()));
      print(err.toString());
    });
  }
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
      emit(AppErrorGetUser(err: err));
    });
  }
  Callcompmodle? callcompmodle;

void setcallComp(
  {
    required String namecomp,
    required String phonecomp,
    required String addresscomp,
    required String typecomp,
    required String Datecomp,
    required String disccomp,
    required String pernamecomp,
    required String reason,
})
{

  var UniqueIDComp =generateUniqueID();
  setComp_Invi(namecomp: namecomp, phonecomp: phonecomp, addresscomp: addresscomp, typecomp: typecomp,
      Datecomp: Datecomp, pernamecomp: pernamecomp, disccomp: disccomp, reason: reason,);

  emit(AppLodingSetComp());
  callcompmodle = Callcompmodle(
      disccomp: disccomp,
      docccomp: UniqueIDComp,
  );
 FirebaseFirestore.instance.collection("Comp_Invi").doc(compModle!.doccomp).collection("Callcomp").doc(UniqueIDComp).set(callcompmodle!.tomap()).then((value) {
    emit(AppSusccsesSetComp());
  }).catchError((err) {
    emit(AppErrorSetComp(err: err));
  });
}

 InvitationModle? invitationModle;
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
  List<LawyerModle>lmodle=[];

  void getUserLaywyer()
  {
    emit(AppLodingGetlawyer());
    FirebaseFirestore.instance.collection("Lawyer").get().then((value)
    {
      value.docs.forEach((element) {
        lmodle.add(LawyerModle.formjson(element.data()));
      });

      emit(AppSusccsesGetlawyer());
    }).catchError((err)
    {
      print(err);
      emit(AppErrorGetlawyer(err: err.toString()));
    });
  }
  bool? isdisclawyer=false;
  void chingShowe()
  {
    isdisclawyer= !isdisclawyer!;
    emit(AppchingiswitchIniv());
  }
}
