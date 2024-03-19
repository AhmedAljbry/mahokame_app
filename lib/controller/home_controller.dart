import 'package:get/get.dart';

import '../styles/firebase_contes.dart';

class HomeController extends GetxController {
  @override
  void onInit() {
    // TODO: implement onInit

    super.onInit();
  }

  var currentNavIndex = 0.obs;
  var username = '';
  getUsername() async {
    var n = await firestore
        .collection(userCollection)
        .where('id', isEqualTo: currentUser!.uid)
        .get()
        .then((value) {
      if (value.docs.isNotEmpty) {
        return value.docs.single['name'];
      }
    });
    username = n.toString();
  }
}
