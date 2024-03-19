import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:velocity_x/velocity_x.dart';

import '../styles/firebase_contes.dart';

class AuthController extends GetxController {
  var isloding = false.obs;
  Future<UserCredential?> loginMethod({email, password, context}) async {
    UserCredential? userCredential;
    try {
      userCredential = await auth.signInWithEmailAndPassword(
          email: email, password: password);
    } on FirebaseAuthException catch (e) {
      VxToast.show(context, msg: e.toString());
    }
    return userCredential;
  }

  Future<UserCredential?> signupMethod({email, password, context}) async {
    UserCredential? userCredential;
    try {
      userCredential = await auth.createUserWithEmailAndPassword(
          email: email, password: password);
    } on FirebaseAuthException catch (e) {
      VxToast.show(context, msg: e.toString());
    }
    return userCredential;
  }

  storeUserData({name, password, email}) async {
    DocumentReference store =
        firestore.collection(userCollection).doc(currentUser!.uid);
    await store.set({
      'name': name,
      'email': email,
      'password': password,
      'imgUrl': '',
      'id': currentUser!.uid,
      'cart_count': '00',
      'order_count': '00',
      'wishlist_count': '00'
    });
  }

  storeUserDatas(Map<String, String> map,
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
    firestore.collection(compCollection).doc(currentUser!.uid).set({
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

  signoutMethod(context) async {
    try {
      await auth.signOut();
    } catch (e) {
      VxToast.show(context, msg: e.toString());
    }
  }
}
