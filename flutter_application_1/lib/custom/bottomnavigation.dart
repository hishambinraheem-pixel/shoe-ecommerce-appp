import 'package:flutter/material.dart';
import 'package:flutter_application_1/pages/cart.dart';
import 'package:flutter_application_1/pages/homepage.dart';
import 'package:flutter_application_1/pages/profile.dart';
import 'package:flutter_application_1/pages/wishlist.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:water_drop_nav_bar/water_drop_nav_bar.dart';


final bottomNavProvider = StateProvider<int>((ref) => 0);

class Bottomnavigation extends ConsumerStatefulWidget {
  const Bottomnavigation({super.key});

  @override
  ConsumerState<Bottomnavigation> createState() =>
      _BottomnavigationState();
}

class _BottomnavigationState
    extends ConsumerState<Bottomnavigation> {
  late PageController pageController;

  final pages = [
    Homepage(),
    WishlistPage(),
    Cartpage(),
    Profile(),
  ];

  @override
  void initState() {
    super.initState();

    pageController = PageController(
      initialPage: ref.read(bottomNavProvider),
    );
  }

  @override
  Widget build(BuildContext context) {
    final selectedIndex = ref.watch(bottomNavProvider);

    return Scaffold(
      backgroundColor: Colors.black,

      body: PageView(
        controller: pageController,
        physics:  NeverScrollableScrollPhysics(),
        children: pages,
      ),

      bottomNavigationBar: WaterDropNavBar(
        backgroundColor: Colors.black,

        waterDropColor: const Color.fromARGB(
          255,
          223,
          255,
          223,
        ),

        selectedIndex: selectedIndex,

        onItemSelected: (index) {
          /// Update Riverpod state
          ref.read(bottomNavProvider.notifier).state = index;

          /// Animate page
          pageController.animateToPage(
            index,
            duration:  Duration(milliseconds: 300),
            curve: Curves.easeOut,
          );
        },

        barItems:  [
          BarItem(
            filledIcon: Icons.home,
            outlinedIcon: Icons.home_outlined,
          ),

          BarItem(
            filledIcon: Icons.favorite,
            outlinedIcon: Icons.favorite_border,
          ),

          BarItem(
            filledIcon: Icons.shopping_cart,
            outlinedIcon: Icons.shopping_cart_outlined,
          ),

          BarItem(
            filledIcon: Icons.person,
            outlinedIcon: Icons.person_outline,
          ),
        ],
      ),
    );
  }
}