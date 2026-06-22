class ProductModel {
  final String? id;
  final String brand;
  final String image;
  final String price;
  final String name;

  ProductModel({
    this.id,
    required this.brand,
    required this.image,
    required this.price,
    required this.name,
  });

  factory ProductModel.fromMap(Map<String, dynamic> fromMap, String id) {
    return ProductModel(
      id: id,
      brand: fromMap['brand'],
      image: fromMap["imageurl"] ?? '',
      price: fromMap["price"] ?? '',
      name: fromMap["productname"] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "brand": brand,
      "imageurl": image,
      "price": price,
      "productname": name,
    };
  }
}
