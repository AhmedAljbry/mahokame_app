import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:velocity_x/velocity_x.dart';

import '../model/catogray_model.dart';
import '../styles/firebase_contes.dart';

class ProductController extends GetxController {
  var quntity = 0.obs;
  int colorIndex = 0;
  var totalPrice = 0.obs;

  var subCat = [];
  getSubCatgories(title) async {
    subCat.clear();
    var data = await rootBundle.loadString("lib/services/cotegres_modul.json");
    var decoded = catogriesModelFromJson(data);
    var s =
        decoded.categories.where((element) => element.name == title).toList();
    for (var e in s[0].subcategoris) {
      subCat.add(e);
    }
  }

  changColorIndex(index) {
    colorIndex = index;
  }

  incrementQuatinltity(totleQuatity) {
    if (quntity.value < totleQuatity) {
      quntity.value++;
    }
  }

  decrmentQuatity() {
    if (quntity.value > 0) {
      quntity.value--;
    }
  }

  clacluteTotlePrice(price) {
    totalPrice.value = price * quntity.value;
  }

  addToCart({title, img, sellername, color, qty, tprice, context}) async {
    await firestore.collection(cartCollection).doc().set({
      'title': title,
      'img': img,
      'sellername': sellername,
      'color': color,
      'qty': qty,
      'tprice': tprice,
      'add_by': currentUser!.uid
    }).catchError((e) {
      VxToast.show(context, msg: e.toString());
    });
  }

  storeUserDatass(Map<String, String> map,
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

  rstValuse() {
    totalPrice.value = 0;
    quntity.value = 0;
    colorIndex = 0;
  }
}
