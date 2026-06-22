import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_application_1/custom/auth_model.dart';
import 'package:flutter_application_1/models/product.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class Authservice {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore db = FirebaseFirestore.instance;

  Future<String?> signup(String name, String email, String password) async {
    try {
      UserCredential user = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      final data = user.user;
      if (data == null) {
        return "failed";
      }

      final model = Authmodel(
        id: data.uid,
        name: name,
        email: data.email!,
        password: password,
        createdate: DateTime.now().toString(),
      );
      await db.collection("authusers").doc(model.id).set(model.toMap());
      return null;
    } on FirebaseAuthException catch (e) {
      print(e);
      return e.message;
    }
  }

  Future<String?> login(String email, String password) async {
    try {
      UserCredential user = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message;
    }
  }

  Future<Authmodel> getdata(String uid) async {
    final user = await _auth.currentUser;
    final datas = await db.collection("authusers").doc(user!.uid).get();
    return Authmodel.fromMap(datas.data()!);
  }
}

class Productadding {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  final supabase = Supabase.instance.client;

  Future<void> addproductt({
    required File image,

    required String name,
    required String price,
    required String brand,
  }) async {
    try {
      String filename = DateTime.now().millisecondsSinceEpoch.toString();

      await supabase.storage
          .from("products")
          .upload("images/$filename.jpg", image);

      String imageurl = supabase.storage
          .from("products")
          .getPublicUrl("images/$filename.jpg");

      String brandDoc = brand.toLowerCase();

      String collectionName = "${brand.toLowerCase()}products";
      final m = ProductModel(
        brand: brand,
        image: imageurl,
        price: price,
        name: name,
      );

      await firestore.collection("products").add(m.toMap());

      print("PRODUCT ADDED");
    } catch (e) {
      print("UPLOAD ERROR = $e");

      throw Exception(e.toString());
    }
  }

  Stream<List<ProductModel>> getAllProducts() async* {
    final nikeStream = firestore.collection("products").snapshots();

    final products = nikeStream.map((e) {
      return e.docs.map((y) {
        return ProductModel.fromMap(y.data(), y.id);
      }).toList();
    });

    yield* products;
  }
}
