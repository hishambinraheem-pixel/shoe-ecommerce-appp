import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/product.dart';
import 'package:flutter_application_1/pages/cart.dart';
import 'package:flutter_application_1/service/productservice.dart';

class Productview extends StatefulWidget {
  final Productservice service = Productservice();
  final ProductModel product;

  Productview({super.key, required this.product});

  @override
  State<Productview> createState() => _ProductviewState();
}

class _ProductviewState extends State<Productview> {
  int selectedSize = 8;
  Color bgColor = Colors.black;

  List<int> sizes = [6, 7, 8, 9, 10];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      body: Stack(
        children: [
    
          AnimatedContainer(
            duration: Duration(milliseconds: 500),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [bgColor, const Color.fromARGB(255, 24, 0, 134)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

        
          Center(
            child: AnimatedContainer(
              duration: Duration(milliseconds: 500),
              child: Transform.rotate(
                angle: -0.2,
                child: Image.network(widget.product.image, height: 280),
              ),
            ),
          ),

        
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  /// BACK
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Icon(Icons.arrow_back, color: Colors.white),
                  ),

    
                  GestureDetector(
                    onTap: () async {
                      await widget.service.addToWishlist(widget.product);

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Added to Wishlist")),
                      );
                    },
                    child: Icon(Icons.favorite_border, color: Colors.white),
                  ),
                ],
              ),
            ),
          ),

          Align(
            alignment: Alignment.bottomCenter,
            child: ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                child: Container(
                  height: 300,
                  padding: EdgeInsets.all(20),
                  color: Colors.white.withOpacity(0.1),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
               
                      Text(
                        widget.product.name,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 10),

                    
                      Text(
                        "₹${widget.product.price}",
                        style: TextStyle(color: Colors.white70, fontSize: 18),
                      ),

                      SizedBox(height: 20),

               
                      Row(
                        children: sizes.map((size) {
                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedSize = size;
                              });
                            },
                            child: Container(
                              margin: EdgeInsets.only(right: 10),
                              padding: EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: selectedSize == size
                                    ? Colors.white
                                    : Colors.white24,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                size.toString(),
                                style: TextStyle(
                                  color: selectedSize == size
                                      ? Colors.black
                                      : Colors.white,
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),

                      SizedBox(height: 30),

                      /// 🛒 ADD TO CART
                      GestureDetector(
                        onTap: () async {
                          await widget.service.addtocart(widget.product);

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Added To Cart")),
                          );

                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => Cartpage()),
                          );
                        },
                        child: Container(
                          height: 35,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Center(
                            child: Text(
                              "Add to Cart",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 5),

                      Container(
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.white24,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Center(
                          child: Text(
                            "Buy now",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
