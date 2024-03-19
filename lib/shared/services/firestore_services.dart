import '../../styles/firebase_contes.dart';

class FireStoreSrvices {
  static getUser(uid) {
    return firestore
        .collection("User")
        .where('id', isEqualTo: uid)
        .snapshots();
  }

  // get methode according categry
  static getProdcuts(category) {
    return firestore
        .collection(productCollection)
        .where('p_category', isEqualTo: category)
        .snapshots();
  }

// get methode according uid
  static getCart(uid) {
    return firestore
        .collection(cartCollection)
        .where('add_by', isEqualTo: uid)
        .snapshots();
  }

  static deletDocument(docId) {
    return firestore.collection(cartCollection).doc(docId).delete();
  }

  //get all chat messges
  static getChatMessges(docId) {
    return firestore
        .collection(chatCollection)
        .doc(docId)
        .collection(messgeCollection)
        .orderBy('created_on', descending: false)
        .snapshots();
  }
}
