import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/remoteconfiq/remote.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class WishlistPage extends ConsumerStatefulWidget {
  const WishlistPage({super.key});

  @override
  ConsumerState<WishlistPage> createState() =>
      _WishlistPageState();
}

class _WishlistPageState
    extends ConsumerState<WishlistPage> {

  final Remoteconfiq remoteconfiq =
      Remoteconfiq();

  @override
  void initState() {
    super.initState();
    loadTheme();
  }

  Future<void> loadTheme() async {

    await remoteconfiq.initialise();

    ref.read(themeprovider.notifier).state =
        remoteconfiq.isDarkTheme;
  }

  @override
  Widget build(BuildContext context) {

    final isDark = ref.watch(themeprovider);

    return Scaffold(

      body: Stack(
        children: [

          Container(
            decoration: BoxDecoration(

              gradient: LinearGradient(

                colors: isDark
                    ? [
                        Colors.black,
        Colors.grey.shade900,
                      ]
                    : [
                        Color.fromARGB(255, 0, 4, 78),
        Color.fromARGB(255, 0, 0, 0),
                      ],

                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          SafeArea(
            child: Column(
              children: [

                Padding(
                  padding: EdgeInsets.all(16),

                  child: Align(
                    alignment: Alignment.centerLeft,

                    child: Text(
                      "My Wishlist",

                      style: TextStyle(
                        color:  Colors.white,
                          

                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                Expanded(
                  child: StreamBuilder<QuerySnapshot>(

                    stream: FirebaseFirestore.instance
                        .collection("wishlist")
                        .snapshots(),

                    builder: (context, snapshot) {

                      if (!snapshot.hasData) {
                        return Center(
                          child:
                              CircularProgressIndicator(),
                        );
                      }

                      final items =
                          snapshot.data!.docs;

                      if (items.isEmpty) {
                        return Center(
                          child: Text(
                            "No wishlist items",

                            style: TextStyle(
                              color: isDark
                                  ? Colors.white70
                                  : Colors.black54,
                            ),
                          ),
                        );
                      }

                      return GridView.builder(

                        padding: EdgeInsets.all(12),

                        gridDelegate:
                            SliverGridDelegateWithFixedCrossAxisCount(

                          crossAxisCount: 2,
                          childAspectRatio: 0.72,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                        ),

                        itemCount: items.length,

                        itemBuilder: (context, index) {

                          final data = items[index];

                          return Container(

                            decoration: BoxDecoration(

                              borderRadius:
                                  BorderRadius.circular(20),

                              color: isDark
                                  ? Colors.white
                                      .withOpacity(0.08)
                                  : Colors.white,

                              border: Border.all(
                                color:
                                    Colors.white.withOpacity(0.1),
                              ),
                            ),

                            child: Column(

                              crossAxisAlignment:
                                  CrossAxisAlignment.start,

                              children: [

                                Expanded(
                                  child: ClipRRect(

                                    borderRadius:
                                        BorderRadius.vertical(
                                      top: Radius.circular(20),
                                    ),

                                    child: Image.network(
                                      data["image"],
                                      width: double.infinity,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),

                                Padding(
                                  padding:
                                      EdgeInsets.all(10),

                                  child: Column(

                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,

                                    children: [

                                      Text(
                                        data["name"],

                                        style: TextStyle(
                                          color: isDark
                                              ? Colors.white
                                              : Colors.black,

                                          fontWeight:
                                              FontWeight.bold,
                                        ),
                                      ),

                                      SizedBox(height: 5),

                                      Text(
                                        "₹ ${data["price"]}",

                                        style: TextStyle(
                                          color: isDark
                                              ? Colors.white70
                                              : Colors.black54,
                                        ),
                                      ),

                                      SizedBox(height: 10),

                                      Row(

                                        mainAxisAlignment:
                                            MainAxisAlignment
                                                .spaceBetween,

                                        children: [

                                          Icon(
                                            Icons.favorite,
                                            color: Colors.red,
                                            size: 20,
                                          ),

                                          GestureDetector(

                                            onTap: () async {

                                              await FirebaseFirestore
                                                  .instance
                                                  .collection(
                                                      "wishlist")
                                                  .doc(data.id)
                                                  .delete();
                                            },

                                            child: Icon(
                                              Icons.delete,

                                              color: isDark
                                                  ? Colors.white
                                                  : Colors.black,

                                              size: 20,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}