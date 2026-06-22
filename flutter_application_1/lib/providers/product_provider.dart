import 'package:flutter_application_1/models/product.dart';

import 'package:flutter_application_1/service/productservice.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final productServiceProvider = Provider<Productservice>((ref) {
  return Productservice();
});

final productsProvider = FutureProvider<List<ProductModel>>((ref) async {
  final data = ref.read(productServiceProvider);
   final d = await data.getallproducts();
  return d.where((e) => e.brand == "nike").toList();
});
final adidasproductsProviders = FutureProvider<List<ProductModel>>((ref) async {
  final data = ref.read(productServiceProvider);
  final d = await data.getallproducts();
  return d.where((e) => e.brand == "adidas").toList();
});
final pumaproductsproviders = FutureProvider<List<ProductModel>>((ref) async {
  final datas = ref.read(productServiceProvider);
  final d = await datas.getallproducts();
  return d.where((e) => e.brand == "puma").toList();
});
final jordanproductsproviders = FutureProvider<List<ProductModel>>((ref) async {
  final data = ref.read(productServiceProvider);
  final d = await data.getallproducts();
  return d.where((e) => e.brand == "jordan").toList();
});
final nbproductsproviders = FutureProvider<List<ProductModel>>((ref) async {
  final data = ref.read(productServiceProvider);
  final d = await data.getallproducts();
  return d.where((e) => e.brand == "nb").toList();
});
final sketcherproductproviders = FutureProvider<List<ProductModel>>((
  ref,
) async {
  final data = ref.read(productServiceProvider);
  final d = await data.getallproducts();
  return d.where((e) => e.brand == "sketchers").toList();
});
