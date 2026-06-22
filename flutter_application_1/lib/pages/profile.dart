import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/remoteconfiq/remote.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class Profile extends ConsumerStatefulWidget {
  const Profile({super.key});

  @override
  ConsumerState<Profile> createState() => _ProfileState();
}

class _ProfileState extends ConsumerState<Profile> {
  final Remoteconfiq remoteconfiq = Remoteconfiq();

  @override
  void initState() {
    super.initState();
    loadTheme();
  }

  Future<void> loadTheme() async {
    await remoteconfiq.initialise();

    ref.read(themeprovider.notifier).state = remoteconfiq.isDarkTheme;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = ref.watch(themeprovider);

    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: isDark
          ? const Color.fromARGB(255, 0, 0, 0)
          : const Color.fromARGB(255, 17, 31, 65),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,

        title: const Text(
          "Profile",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            const SizedBox(height: 20),

            // PROFILE CARD
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(25),

              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(25),
              ),

              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 40,
                    backgroundColor: Colors.white,

                    child: Icon(Icons.person, size: 45, color: Colors.black),
                  ),

                  const SizedBox(height: 20),

                  Text(
                    user?.displayName ?? "No Name",

                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    user?.email ?? "No Email",

                    style: const TextStyle(color: Colors.white70, fontSize: 16),
                  ),

                  const SizedBox(height: 25),

                  // NOTIFICATION BUTTON
                  InkWell(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("You opened notifications"),
                        ),
                      );
                    },

                    borderRadius: BorderRadius.circular(15),

                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(15),

                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 32, 32, 32),
                        borderRadius: BorderRadius.circular(15),
                      ),

                      child: Row(
                        children: [
                          const Icon(Icons.notifications, color: Colors.white),

                          const SizedBox(width: 15),

                          const Expanded(
                            child: Text(
                              "You have 3 new notifications",

                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                              ),
                            ),
                          ),

                          const Icon(
                            Icons.arrow_forward_ios,
                            color: Colors.white54,
                            size: 18,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
