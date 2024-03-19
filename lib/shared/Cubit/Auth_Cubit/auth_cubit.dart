import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:meta/meta.dart';
import 'package:mohakma_app/Modle/Auth/AuthModle.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:google_sign_in/google_sign_in.dart';
import 'package:mohakma_app/Modle/Auth/LawyerModle.dart';
import 'package:mohakma_app/shared/components/constants.dart';
part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());

  static AuthCubit get(context)=> BlocProvider.of(context);
  AuthModle? authModle;
  void Signup(
  {
    required String name,
    required String email,
    required String password,
    required String phone,
    required String age,
    required String idcard,
    required String address,
    String?image ,
})async
  {
    emit(AppLodingSignUp());
   await FirebaseAuth.instance.createUserWithEmailAndPassword(
      email:email,
      password:password
    ).then((value)
    {
      CreateUser(
          name: name,
          email: email,
          password: password
          , phone: phone,
          age: age,
          idcard: idcard,
          address: address,
          image: image,
          uId:value.user!.uid
      );
      emit(AppSucssesSignUp(modle: authModle!));
    }).catchError((err)
    {
      print(err.toString());
      emit(AppErrorSignUp(err.toString()));
    });
  }
  void CreateUser(
  {
    required String name,
    required String email,
    required String password,
    required String phone,
    required String age,
    required String idcard,
    required String address,
    required String uId,
    String?image ,
})
  {
    emit(AppLodingCreateUser());
    authModle=AuthModle(name: name, email: email,
      phone: phone, age: age, idcard: idcard, address: address,uId:uId,image: image??"https://icons.veryicon.com/png/o/miscellaneous/ionicons-2/person-30.png",
    );
    FirebaseFirestore.instance.collection("User").doc(uId).set(authModle!.tomap()).then((value)
    {
      emit(AppSucssesCreateUser(auth: authModle!));
    }).catchError((err)
    {
      emit(AppErrorCreateUser(err.toString()));
    });
  }

  void SignIn(
  {
    required String email,
    required String password,
})
  {
    emit(AppLodingSignIn());
    FirebaseAuth.instance.signInWithEmailAndPassword(email: email, password: password).then((value)
    {
      emit(AppSucssesSignIn(auth: authModle!));
    }).catchError((err)
    {
      emit(AppErrorSignIn(err.toString()));
    });
  }


  void Passwordreset(
  {
    required String email,
})
  {
    emit(AppLodingPasswordreset());
    FirebaseAuth.instance.sendPasswordResetEmail(email: email).then((value)
    {
      emit(AppSucssesPasswordreset(auth: "'تم إرسال رسالة إعادة تعيين كلمة المرور بنجاح.'"!));
    }).catchError((err)
    {
      emit(AppErrorPasswordreset(err.toString()));
    });
  }



  final ImagePicker picker = ImagePicker();
  File? profileimage;

  Future<void> getImagePickerData() async {
    final XFile? PickedFile = await picker.pickImage(
        source: ImageSource.gallery);
    if (PickedFile != null) {
      this.profileimage = File(PickedFile.path);
      emit(AppLodingImagePicker());
    }
    else {
      print("No image Selectd");
      emit(AppErrorImagePicker("خطاء في الصورة"));
    }
  }

  Future uplodeImagePickerData({
    required String name,
    required String email,
    required String password,
    required String phone,
    required String age,
    required String idcard,
    required String address,

  }) {
    emit(AppLodingUplodeImage());
    return FirebaseStorage.instance.ref()
        .child("image/$name/${Uri
        .file(profileimage!.path)
        .pathSegments
        .last}")
        .putFile(this.profileimage!).then((value) {
      value.ref.getDownloadURL().then((value) {
        Signup(
            name: name,
            email: email,
            password: password,
            phone: phone,
            age: age, idcard: idcard, address: address,
            image: value
        );
        emit(AppSucssesUplodeImage());

      }).catchError((err) {
        emit(AppErrorUplodeImage(err.toString()));
      });
    }).catchError((err) {
      emit(AppErrorUplodeImage(err.toString()));
    });
  }

  Future<bool> checkEmailExists(String email) async {
    emit(AppLodingcheckEmail());
    try {
      QuerySnapshot query = await FirebaseFirestore.instance
          .collection('users')
          .where('email', isEqualTo: email)
          .get();
      emit(AppSucssescheckEmail());

      return query.docs.isNotEmpty;
    } catch (e) {
      emit(AppErrorcheckEmail(e.toString()));
      print('Error: $e');
      return false;
    }
  }
  late bool ispassword=true;
  late IconData icon=Icons.visibility_outlined;
  void changeispassword()
  {
    ispassword= !ispassword;
    icon=ispassword?Icons.visibility_outlined:Icons.visibility_off_outlined;
    emit(AppStateChangeVisbilet());
  }

  LawyerModle? lawyerModle;
  void Signuplawyer(
      {
        required String name,
        required String email,
        required String password,
        required String phone,
        required String age,
        required String idcard,
        required String address,
        String?image ,
        String?cv ,
      })async
  {
    emit(AppLodingSignUplawyer());
    await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email:email,
        password:password
    ).then((value)
    {
     CreateUserlawyer(
          name: name,
          email: email,
          password: password
          , phone: phone,
          age: age,
          idcard: idcard,
          address: address,
          image: image,
          cv:cv ,
       uId: value.user!.uid,

     );
      emit(AppSucssesSignUplawyer(auth: lawyerModle!));
    }).catchError((err)
    {
      print(err.toString());
      emit(AppErrorSignUplawyer(err.toString()));
    });
  }
  void CreateUserlawyer(
      {
        required String name,
        required String email,
        required String password,
        required String phone,
        required String age,
        required String idcard,
        required String address,
        required String uId,
        String?image ,
        String?cv ,
      })
  {
    emit(AppLodingCreateUserlawyer());
    lawyerModle=LawyerModle(
        name: name,
        email: email,
        password: password,
        phone: phone, age: age,
        idcard: idcard,
        address: address,
        image: image??"https://icons.veryicon.com/png/o/miscellaneous/ionicons-2/person-30.png",
        cv: cv,
      uId: uId,
    );
    FirebaseFirestore.instance.collection("Lawyer").doc(uId).set(lawyerModle!.tomap()).then((value)
    {
      emit(AppSucssesCreateUserlawyer(auth: authModle!));
    }).catchError((err)
    {
      emit(AppErrorCreateUserlawyer(err.toString()));
    });
  }


  final ImagePicker lawyerpicker = ImagePicker();
  File? lawyerimage;

  Future<void> getImagePickerDatalawyer() async {
    final XFile? PickedFile = await lawyerpicker.pickImage(
        source: ImageSource.gallery);
    if (PickedFile != null) {
      this.lawyerimage = File(PickedFile.path);
      emit(AppLodingImagePickerlawyer());
    }
    else {
      print("No image Selectd");
      emit(AppErrorImagePickerlawyer("خطاء في الصورة"));
    }
  }

  Future uplodeImagePickerDatalawyer({
    required String name,
    required String email,
    required String password,
    required String phone,
    required String age,
    required String idcard,
    required String address,
    String?cv ,
    String?rating,

  }) {
    emit(AppLodingUplodeImagelawyer());
    return FirebaseStorage.instance.ref()
        .child("lawyerimage/$name/${Uri
        .file(lawyerimage!.path)
        .pathSegments
        .last}")
        .putFile(this.lawyerimage!).then((value) {
      value.ref.getDownloadURL().then((value) {
        Signuplawyer(
            name: name,
            email: email,
            password: password,
            phone: phone,
            age: age, idcard: idcard,
          address: address,
            image: value,
            cv:cv,
        );
        emit(AppSucssesUplodeImagelawyer());

      }).catchError((err) {
        emit(AppErrorUplodeImagelawyer(err.toString()));
      });
    }).catchError((err) {
      emit(AppErrorUplodeImagelawyer(err.toString()));
    });
  }

/* Future<UserCredential> signInWithGoogle() async {

    try
    {// Trigger the authentication flow
    final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();

    // Obtain the auth details from the request
    final GoogleSignInAuthentication? googleAuth = await googleUser?.authentication;

    // Create a new credential
    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth?.accessToken,
      idToken: googleAuth?.idToken,
    );


       return await FirebaseAuth.instance.signInWithCredential(credential);/ Once signed in, return the UserCredential
    }
    catch (err)
    {
      return em;
    }

  }*/
}

