import 'package:flutter/material.dart';
import 'package:flutter_application_1/pages/Brands/productview.dart';
import 'package:flutter_application_1/providers/product_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class Sketcherspage extends ConsumerWidget {
  const Sketcherspage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final products = ref.watch(sketcherproductproviders);

    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        title: Text(
          "Sketchers Shoes",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.black,
        elevation: 0,
      ),

      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.black, Color(0xFF180086)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),

        child: products.when(
          loading: () => const Center(
            child: CircularProgressIndicator(color: Colors.white),
          ),

          error: (error, _) => Center(
            child: Text(
              error.toString(),
              style: TextStyle(color: Colors.white),
            ),
          ),

          data: (data) {
            return GridView.builder(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),

              itemCount: data.length,

              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // try 3 if you want tighter
                childAspectRatio: 0.75,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
              ),

              itemBuilder: (context, index) {
                final value = data[index];

                return InkWell(
                  borderRadius: BorderRadius.circular(15),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Productview(product: value),
                      ),
                    );
                  },

                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(15),
                    ),

                    child: Padding(
                      padding: EdgeInsets.all(8),

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          /// IMAGE
                          Expanded(
                            child: Center(
                              child: Image.network(
                                value.image,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),

                          SizedBox(height: 6),

                          Text(
                            value.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 2),

                          Text(
                            "₹${value.price}",
                            style: const TextStyle(
                              color: Colors.blueAccent,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
