import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:flutter_application_1/custom/auth_model.dart';
import 'package:google_sign_in/google_sign_in.dart';

class Googleservice {
  final FirebaseAuth auth = FirebaseAuth.instance;
  final GoogleSignIn googleSignIn = GoogleSignIn.instance;

  Future<String?> signInWithGoogle() async {
    try {
      await googleSignIn.initialize(
        clientId:
            '123433905446-f6nsbj8h7dljsaq5dv1dgf88cek8i2nc.apps.googleusercontent.com',
      );
      final GoogleSignInAccount googleSignInAccount = await googleSignIn
          .authenticate();
      final GoogleSignInAuthentication googleauth =
          googleSignInAccount.authentication;
      final credential = GoogleAuthProvider.credential(
        idToken: googleauth.idToken,
      );
      final UserCredential userData = await auth.signInWithCredential(
        credential,
      );

      if (userData.additionalUserInfo!.isNewUser) {
        final user = userData.user;

        if (user == null) {
          return "failed";
        }
        final model = Authmodel(
          id: user.uid,
          name: user.displayName!,
          email: user.email!,
          createdate: DateTime.now().toString(),
        );
        await FirebaseFirestore.instance
            .collection("authusers")
            .doc(user.uid)
            .set(model.toMap());
        return null;
      }
    } on FirebaseAuthException catch (e) {
      return "${e.message}";
    }
  }
}
