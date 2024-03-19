import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mohakma_app/styles/consts.dart';
import 'package:path/path.dart';

import '../styles/firebase_contes.dart';

class ProfileController extends GetxController {
  var profileImage = ''.obs;
  var profileImageLink = '';
  var name = TextEditingController();
  var password = TextEditingController();
  var newpassword = TextEditingController();
  var isloding = false.obs;
  changeImage(context) async {
    try {
      final img = await ImagePicker()
          .pickImage(source: ImageSource.gallery, imageQuality: 70);
      if (img == null) return;
      profileImage.value = img.path;
      print(profileImage.value);
    } on PlatformException catch (e) {
      VxToast.show(context, msg: e.toString());
    }
  }

  storeUserDatass(par0,
      {name,
      phone,
      id,
      ntio,
      stat,
      nameo,
      phoneo,
      ido,
      ntioo,
      stato,
      context}) async {
    DocumentReference store =
        firestore.collection(compCollection).doc(currentUser!.uid);
    store.set({
      'name': name,
      'phone': phone,
      'id': id,
      'ntio': ntio,
      'stat': stat,
      'nameo': nameo,
      'phoneo': phoneo,
      'ido': ido,
      'ntioo': ntioo,
      'stato': stato,
      'imgUrl': '',
      'user': currentUser!.uid,
    }).catchError((e) {
      VxToast.show(context, msg: e.toString());
    });
  }

  uploedProfileImg() async {
    var filename = basename(profileImage.value);
    var destination = 'images/${currentUser!.uid}/$filename';
    Reference re = FirebaseStorage.instance.ref().child(destination);
    final metadata = SettableMetadata(contentType: "image/jpg");
    await re.putFile(File(profileImage.value), metadata);
    profileImageLink = await re.getDownloadURL();
    return profileImageLink;
  }

  upludeProfile({name, password, imgUrl}) async {
    var store = firestore.collection(userCollection).doc(currentUser!.uid);
    await store.set({'name': name, 'password': password, 'imgUrl': imgUrl},
        SetOptions(merge: true));
    isloding(false);
  }

  changeAuthPassword({email, password, newpassword}) async {
    final crud = EmailAuthProvider.credential(email: email, password: password);
    await currentUser!.reauthenticateWithCredential(crud).then((value) {
      currentUser!.updatePassword(newpassword);
    }).catchError((e) {
      print(e.toString());
    });
  }
}
