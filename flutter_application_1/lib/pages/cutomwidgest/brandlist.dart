import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/product.dart';
import 'package:flutter_application_1/pages/Brands/productview.dart';

import 'package:google_fonts/google_fonts.dart';

class Brandlist extends StatefulWidget {
  final String image;
  final String title;
  final String price;
  final String brand;

  const Brandlist({
    super.key,
    required this.image,
    required this.title,
    required this.price,
    required this.brand
  });

  @override
  State<Brandlist> createState() => _BrandlistState();
}

class _BrandlistState extends State<Brandlist> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        final product = ProductModel(
          brand: widget.brand,
          image: widget.image,
          price: widget.price,
          name: widget.title,
        );
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => Productview(product: product),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(255, 0, 34, 79),

              Color.fromARGB(255, 0, 0, 0),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),

          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: const Color.fromARGB(255, 207, 0, 0).withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              height: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(40),
                image: DecorationImage(
                  image: CachedNetworkImageProvider(widget.image),

                  fit: BoxFit.contain,
                ),
              ),
              child: Align(
                alignment: Alignment.topCenter,
                child: Padding(
                  padding: EdgeInsets.only(top: 12),
                  child: Text(
                    widget.title,
                    style: TextStyle(
                      color: Color.fromARGB(255, 222, 222, 222),
                      fontSize: 500,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),

            Text(
              widget.price,
              style: GoogleFonts.abel(
                textStyle: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
