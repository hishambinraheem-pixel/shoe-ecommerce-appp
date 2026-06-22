import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

Future<void> saveToken() async {

  String? token =
      await FirebaseMessaging.instance.getToken();

  print(token);

  await FirebaseFirestore.instance
      .collection("users")
      .doc("user1")
      .set({
    "token": token,
  });

}
