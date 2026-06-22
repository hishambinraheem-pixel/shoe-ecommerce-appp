import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/product.dart';
import 'package:flutter_application_1/services.dart';

class ProductViewPage extends StatelessWidget {
  const ProductViewPage({super.key});

  @override
  Widget build(BuildContext context) {
    final products = Productadding();
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(backgroundColor: Colors.black, title: Text("Products")),

      body: StreamBuilder<List<ProductModel>>(
        stream: products.getAllProducts(),

        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData) {
            return Center(
              child: Text("No Products", style: TextStyle(color: Colors.white)),
            );
          }

          final products = snapshot.data!;

          return ListView.builder(
            itemCount: products.length,

            itemBuilder: (context, index) {
              final data = products[index];

              return Card(
                color: Colors.white10,
                margin: EdgeInsets.all(10),

                child: ListTile(
                  leading: Image.network(
                    data.image,
                    width: 60,
                    fit: BoxFit.cover,
                  ),

                  title: Text(data.name, style: TextStyle(color: Colors.white)),

                  subtitle: Text(
                    "₹${data.price}",

                    style: TextStyle(color: Colors.white70),
                  ),
                  trailing: IconButton(
                    onPressed: () async {
                      await FirebaseFirestore.instance
                          .collection("products")
                          .doc(products[index].id)
                          .delete();
                    },
                    icon: Icon(Icons.delete),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
