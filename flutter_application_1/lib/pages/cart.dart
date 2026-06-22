import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/remoteconfiq/remote.dart';
import 'package:flutter_application_1/service/productservice.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class Cartpage extends ConsumerStatefulWidget {
  const Cartpage({super.key});

  @override
  ConsumerState<Cartpage> createState() => _CartpageState();
}

class _CartpageState extends ConsumerState<Cartpage> {
  final Productservice service = Productservice();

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
      appBar: AppBar(
        title: Text(
          "Cart",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),

        centerTitle: true,

        backgroundColor: isDark
            ? Colors.black
            : const Color.fromARGB(255, 18, 11, 49),

        elevation: 0,

        iconTheme: IconThemeData(
          color: isDark
              ? const Color.fromARGB(255, 17, 31, 65)
              : const Color.fromARGB(255, 0, 0, 0),
        ),
      ),

      body: Stack(
        children: [
          /// BACKGROUND
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: isDark
                    ? []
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
                Expanded(
                  child: StreamBuilder<QuerySnapshot>(
                    stream: FirebaseFirestore.instance
                        .collection("cart")
                        .snapshots(),

                    builder: (context, snapshot) {
                      if (!snapshot.hasData) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      final items = snapshot.data!.docs;

                      return ListView.builder(
                        itemCount: items.length,

                        itemBuilder: (context, index) {
                          final data = items[index];

                          return ListTile(
                            leading: Image.network(data["image"]),

                            title: Text(
                              data["name"],

                              style: TextStyle(
                                color: isDark ? Colors.white : Colors.black,
                              ),
                            ),

                            subtitle: Text(
                              "₹ ${data["price"]}",

                              style: TextStyle(
                                color: isDark ? Colors.white70 : Colors.black54,
                              ),
                            ),

                            trailing: IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),

                              onPressed: () async {
                                await FirebaseFirestore.instance
                                    .collection("cart")
                                    .doc(items[index].id)
                                    .delete();
                              },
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
