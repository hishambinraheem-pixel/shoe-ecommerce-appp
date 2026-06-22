import 'package:flutter/material.dart';

import 'package:flutter_application_1/pages/Brands/adidaspage.dart';
import 'package:flutter_application_1/pages/Brands/jordanpages.dart';
import 'package:flutter_application_1/pages/Brands/nbpage.dart';
import 'package:flutter_application_1/pages/Brands/nikepage.dart';
import 'package:flutter_application_1/pages/Brands/pumapage.dart';
import 'package:flutter_application_1/pages/Brands/sketcherpage.dart';
import 'package:flutter_application_1/pages/productmodel.dart';

import 'package:flutter_application_1/pages/slider.dart';
import 'package:flutter_application_1/remoteconfiq/remote.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

class Homepage extends ConsumerStatefulWidget {
  const Homepage({super.key});

  @override
  ConsumerState<Homepage> createState() => _HomepageState();
}

class _HomepageState extends ConsumerState<Homepage> {
  TextEditingController searchController = TextEditingController();
  String searchText = "";

  final Remoteconfiq remote = Remoteconfiq();

  @override
  void initState() {
    super.initState();
    loadTheme();
  }

  Future<void> loadTheme() async {
    await remote.initialise();

    ref.read(themeprovider.notifier).state = remote.isDarkTheme;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = ref.watch(themeprovider);
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: isDark
                ? [Colors.black, Colors.grey.shade900]
                : [Color.fromARGB(255, 0, 4, 78), Color.fromARGB(255, 0, 0, 0)],

            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: MediaQuery.of(context).size.height,
              ),
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.all(20),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),

                        color: isDark ? Colors.white : Colors.white,
                      ),
                      child: TextField(
                        controller: SearchController(),
                        onChanged: (value) {
                          setState(() {
                            searchText = value.toLowerCase();
                          });
                        },
                        style: TextStyle(
                          color: const Color.fromARGB(255, 31, 12, 12),
                        ),
                        decoration: InputDecoration(
                          hintText: "Search...",
                          hintStyle: TextStyle(
                            color: const Color.fromARGB(179, 102, 98, 98),
                          ),
                          prefixIcon: Icon(
                            Icons.search,
                            color: const Color.fromARGB(255, 0, 0, 0),
                          ),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(vertical: 15),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 10),

                  AutoSlider(),
                  SizedBox(height: 10),
                  Container(
                    padding: EdgeInsets.all(40),

                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,

                          children: [
                            Column(
                              children: [
                                Column(
                                  children: [
                                    CircleAvatar(
                                      radius: 20,
                                      backgroundColor: Colors.black12,
                                      backgroundImage: AssetImage(
                                        "assets/NIKELOGO.jpg",
                                      ),
                                      child: GestureDetector(
                                        onTap: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) => Nikepage(),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                    SizedBox(height: 10),
                                    Text(
                                      "Nike",
                                      style: GoogleFonts.poppins(
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            Column(
                              children: [
                                CircleAvatar(
                                  radius: 20,
                                  backgroundColor: Colors.black12,
                                  backgroundImage: AssetImage(
                                    "assets/Adidiaslogo.jpg",
                                  ),
                                  child: GestureDetector(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => Adidaspage(),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                                SizedBox(height: 10),
                                Text(
                                  "Adidas",
                                  style: GoogleFonts.poppins(
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                            Column(
                              children: [
                                Column(
                                  children: [
                                    CircleAvatar(
                                      radius: 20,
                                      backgroundColor: Colors.black12,
                                      backgroundImage: AssetImage(
                                        "assets/PUMALOGO.jpg",
                                      ),
                                      child: GestureDetector(
                                        onTap: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) => Pumapage(),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 10),
                                Text(
                                  "Puma",
                                  style: GoogleFonts.poppins(
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(height: 30),
                        Column(
                          children: [
                            Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                  children: [
                                    Column(
                                      children: [
                                        Column(
                                          children: [
                                            CircleAvatar(
                                              radius: 20,
                                              backgroundColor: Colors.black12,
                                              backgroundImage: AssetImage(
                                                "assets/JORDANLOGO.jpg",
                                              ),
                                              child: GestureDetector(
                                                onTap: () {
                                                  Navigator.push(
                                                    (context),
                                                    MaterialPageRoute(
                                                      builder: (context) =>
                                                          Jordanpage(),
                                                    ),
                                                  );
                                                },
                                              ),
                                            ),
                                            SizedBox(height: 10),
                                            Text(
                                              "Jordan",
                                              style: GoogleFonts.poppins(
                                                color: Colors.white,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                    Column(
                                      children: [
                                        CircleAvatar(
                                          radius: 20,
                                          backgroundColor: Colors.black12,
                                          backgroundImage: AssetImage(
                                            "assets/ogonb.png",
                                          ),
                                          child: GestureDetector(
                                            onTap: () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      Nbpage(),
                                                ),
                                              );
                                            },
                                          ),
                                        ),
                                        SizedBox(height: 10),
                                        Text(
                                          "NB",
                                          style: GoogleFonts.poppins(
                                            color: Colors.white,
                                          ),
                                        ),
                                      ],
                                    ),

                                    Column(
                                      children: [
                                        CircleAvatar(
                                          radius: 20,
                                          backgroundColor: Colors.black12,
                                          backgroundImage: AssetImage(
                                            "assets/SKETCHERLOGO.jpg",
                                          ),
                                          child: GestureDetector(
                                            onTap: () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      Sketcherspage(),
                                                ),
                                              );
                                            },
                                          ),
                                        ),
                                        SizedBox(height: 10),
                                        Text(
                                          "Skechers",
                                          style: GoogleFonts.poppins(
                                            color: Colors.white,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                SizedBox(height: 10),
                                SizedBox(height: 20),
                                Text(
                                  "New Arrivals",
                                  style: GoogleFonts.poppins(
                                    fontSize: 20,
                                    color: Colors.amber,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 20),
                                SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: Row(
                                    children: [
                                      ProductCard(
                                        image: "assets/PUMMA.png",
                                        title: "Nike Shoes",
                                        subtitle: "Sneakers",
                                        price: "\$189.99",
                                      ),
                                      ProductCard(
                                        image: "assets/adidas.png",
                                        title: "Nike Kyrie",
                                        subtitle: "Letterman",
                                        price: "\$160.99",
                                      ),
                                      ProductCard(
                                        image: "assets/kd.png",
                                        title: "Alot",
                                        subtitle: "sneacker",
                                        price: "890",
                                      ),
                                      ProductCard(
                                        image: "assets/skethcers.png",
                                        title: "nihn",
                                        subtitle: "budb",
                                        price: "guysgbu",
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
