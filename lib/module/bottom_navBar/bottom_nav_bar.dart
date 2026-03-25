import 'package:aajiva_project/module/auth/views/login_screen.dart';
import 'package:aajiva_project/module/cart/views/cart_screen.dart';
import 'package:aajiva_project/module/categories/views/category_screen.dart';
import 'package:aajiva_project/module/home/views/home_screen.dart';
import 'package:aajiva_project/module/profile/views/profile_screen.dart';
import 'package:aajiva_project/module/wishlist/views/wishlist_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../profile/views/logout_profile.dart';

class CustomBottomNavPage extends StatefulWidget {
  const CustomBottomNavPage({super.key});

  @override
  State<CustomBottomNavPage> createState() => _CustomBottomNavPageState();
}

class _CustomBottomNavPageState extends State<CustomBottomNavPage> {
  int selectedIndex = 0;

  // 1. Updated List to include all 5 pages
  final List<Widget> _pages = [
     HomeScreen(),
     CategoryScreen(),
     WishlistScreen(),
     CartScreen() ,
    LogoutProfileScreen(),
     Center(child: Text("Profile Page")),  // Placeholder
  ];

  final List<Map<String, String>> items = [
    {"icon": "assets/icons/home.svg", "label": "Home"},
    {"icon": "assets/icons/category.svg", "label": "Categories"},
    {"icon": "assets/icons/wishlist.svg", "label": "Wishlist"},
    {"icon": "assets/icons/cart.svg", "label": "Cart"},
    {"icon": "assets/icons/profile.svg", "label": "Profile"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 2. CALL YOUR PAGES HERE using the index
      body: IndexedStack(
        index: selectedIndex,
        children: _pages,
      ),

      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        color: const Color(0XFFEFEFEF),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(items.length, (index) {
            bool isSelected = selectedIndex == index;

            return GestureDetector(
              onTap: () {
                setState(() {
                  selectedIndex = index;
                });
              },
              child: isSelected
                  ? AnimatedContainer( // Added animation for smoother feel
                duration: const Duration(milliseconds: 300),
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SvgPicture.asset(
                      items[index]["icon"]!,
                      height: 20,
                      colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      items[index]["label"]!,
                      style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              )
                  : Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPicture.asset(
                    items[index]["icon"]!,
                    height: 24,
                    colorFilter: const ColorFilter.mode(Colors.black, BlendMode.srcIn),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    items[index]["label"]!,
                    style: const TextStyle(fontSize: 10),
                  ),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }
}