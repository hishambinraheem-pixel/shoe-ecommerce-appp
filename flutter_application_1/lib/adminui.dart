import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_application_1/adminsideview.dart';
import 'package:flutter_application_1/remoteconfiq/remote.dart';
import 'package:flutter_application_1/service/productservice.dart';
import 'package:flutter_application_1/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class Adminpage extends ConsumerStatefulWidget {
  const Adminpage({super.key});

  @override
  ConsumerState<Adminpage> createState() => _AdminpageState();
}

class _AdminpageState extends ConsumerState<Adminpage> {
  String brand = 'nike';
  final TextEditingController namecontroller = TextEditingController();

  final TextEditingController pricecontroller = TextEditingController();
  final List<String> brands = [
    "nike",
    "adidas",
    "jordan",
    "puma",
    "sketchers",
    "nb",
  ];

  String selectedBrand = "nike";

  Future<void> addproductt() async {
    try {
      final image = ref.read(imageProvider);

      if (image == null) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Please select image")));

        return;
      }

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Uploading...")));

      await Productadding().addproductt(
        image: image,

        name: namecontroller.text,

        price: pricecontroller.text,

        brand: selectedBrand,
      );

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Product Added Successfully")));

      print("SUCCESS");
    } catch (e) {
      print("ERROR = $e");

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  @override
  Widget build(BuildContext context) {
    final image = ref.watch(imageProvider);

    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF0F2027),
                  Color(0xFF203A43),
                  Color(0xFF2C5364),
                ],
              ),
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(20),

              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,

                    children: [
                      Text(
                        "Admin Panel",

                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Icon(Icons.dashboard, color: Colors.white),
                    ],
                  ),

                  SizedBox(height: 30),

                  ClipRRect(
                    borderRadius: BorderRadius.circular(25),

                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),

                      child: Container(
                        padding: EdgeInsets.all(20),

                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.08),

                          borderRadius: BorderRadius.circular(25),

                          border: Border.all(color: Colors.white24),
                        ),

                        child: Column(
                          children: [
                            GestureDetector(
                              onTap: () {
                                ImageService().pickimage(ref);
                              },

                              child: Container(
                                height: 160,
                                width: double.infinity,

                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),

                                  border: Border.all(color: Colors.white24),

                                  gradient: LinearGradient(
                                    colors: [
                                      Colors.white10,
                                      Colors.white.withOpacity(0.05),
                                    ],
                                  ),
                                ),

                                child: image != null
                                    ? ClipRRect(
                                        borderRadius: BorderRadius.circular(20),

                                        child: Image.file(
                                          image,

                                          fit: BoxFit.cover,
                                        ),
                                      )
                                    : Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,

                                        children: [
                                          Icon(
                                            Icons.add_a_photo,

                                            color: Colors.white,

                                            size: 40,
                                          ),

                                          SizedBox(height: 10),

                                          Text(
                                            "Upload Image",

                                            style: TextStyle(
                                              color: Colors.white70,
                                            ),
                                          ),
                                        ],
                                      ),
                              ),
                            ),

                            SizedBox(height: 20),

                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 15),

                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.05),

                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: DropdownButton<String>(
                                value: brands.contains(selectedBrand)
                                    ? selectedBrand
                                    : brands.first,

                                dropdownColor: Colors.black,

                                isExpanded: true,

                                underline: SizedBox(),

                                style: TextStyle(color: Colors.white),

                                items: brands.map((brand) {
                                  return DropdownMenuItem<String>(
                                    value: brand,

                                    child: Text(brand),
                                  );
                                }).toList(),

                                onChanged: (value) {
                                  setState(() {
                                    selectedBrand = value!;
                                  });
                                },
                              ),
                            ),

                            SizedBox(height: 15),

                            _field("Product Name", namecontroller),

                            SizedBox(height: 15),

                            _field("Price", pricecontroller),

                            SizedBox(height: 25),

                            GestureDetector(
                              onTap: () async {
                                await addproductt();

                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => ProductViewPage(),
                                  ),
                                );
                              },

                              child: Container(
                                height: 60,
                                width: double.infinity,

                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),

                                  gradient: LinearGradient(
                                    colors: [
                                      Colors.blueAccent,
                                      Colors.purpleAccent,
                                    ],
                                  ),
                                ),

                                child: Center(
                                  child: Text(
                                    "Add Product",

                                    style: TextStyle(
                                      color: Colors.white,

                                      fontSize: 16,

                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _field(String hint, TextEditingController controller) {
    return TextField(
      controller: controller,

      style: TextStyle(color: Colors.white),

      decoration: InputDecoration(
        hintText: hint,

        hintStyle: TextStyle(color: Colors.white54),

        filled: true,

        fillColor: Colors.white.withOpacity(0.05),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),

          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
