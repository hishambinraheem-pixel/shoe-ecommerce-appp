import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:flutter_application_1/models/product.dart';
import 'package:flutter_application_1/remoteconfiq/remote.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class Productservice {
  final SupabaseClient supabase = Supabase.instance.client;
  final FirebaseFirestore store = FirebaseFirestore.instance;

  Future<List<ProductModel>> getproducts() async {
    try {
      final data = await store
          .collection("products")
          .doc("nike")
          .collection("nikeproducts")
          .get();
      print('data: ${data.docs}');
      return data.docs
          .map((e) => ProductModel.fromMap(e.data(), e.id))
          .toList();
    } on FirebaseException catch (e) {
      print('fire error:${e.message}');
      throw Exception('error: ${e.message}');
    } catch (e) {
      print('catch error:${e.toString()}');
      throw Exception('error: ${e.toString()}');
    }
  }

  Future<void> addtocart(ProductModel product) async {
    try {
      await store.collection("cart").add({
        "name": product.name,
        "price": product.price,
        "image": product.image,
        "createdAt": FieldValue.serverTimestamp(),
      });
    } catch (e) {
      print("Cart error: $e");
      throw Exception("Failed to add to cart");
    }
  }

  Future<void> cartDelete(String docId) async {
    try {
      await FirebaseFirestore.instance.collection("cart").doc(docId).delete();
    } catch (e) {
      print("Delete error: $e");
    }
  }

  Future<void> addToWishlist(ProductModel product) async {
    await FirebaseFirestore.instance.collection("wishlist").add({
      "name": product.name,
      "price": product.price,
      "image": product.image,
      "createdAt": FieldValue.serverTimestamp(),
    });
  }

  Future<List<ProductModel>> getallproducts() async {
    try {
      final datas = await store.collection("products").get();
      print('data: ${datas.docs}');
      return datas.docs
          .map((e) => ProductModel.fromMap(e.data(), e.id))
          .toList();
    } on FirebaseException catch (e) {
      print('fire error:${e.message}');
      throw Exception('error: ${e.message}');
    } catch (e) {
      print('catch error:${e.toString()}');
      throw Exception('error: ${e.toString()}');
    }
  }
}


class ImageService {
  Future<void> pickimage(WidgetRef ref) async {
    final picker = ImagePicker();

    final pickedimage = await picker.pickImage(source: ImageSource.gallery);

    if (pickedimage != null) {
      ref.read(imageProvider.notifier).state = File(pickedimage.path);
    }
  }
}
