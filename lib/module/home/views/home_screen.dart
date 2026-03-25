import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import '../../../widgets/widget_home_screen.dart'; // Ensure ProductCard is here

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Colors.white,
        // CRITICAL FIX: Removed CustomBottomNavPage() from here to prevent infinite loop.
        // The bottom nav should only be in your main CustomBottomNavPage wrapper.
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          automaticallyImplyLeading: false, // Prevents accidental back arrows
          title: Row(
            children: [
              Image.asset("assets/images/aajiva.png", height: 35),
              const SizedBox(width: 10),
              Expanded(
                child: SizedBox(
                  height: 40,
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "Search",
                      prefixIcon: const Icon(Icons.search, size: 20),
                      suffixIcon: const Icon(Icons.tune, size: 20),
                      contentPadding: EdgeInsets.zero,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: const BorderSide(color: Colors.black12),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: const BorderSide(color: Colors.black),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              const Icon(Icons.notifications_none, color: Colors.black),
            ],
          ),
          bottom: const TabBar(
            labelColor: Colors.black,
            unselectedLabelColor: Colors.grey,
            indicatorColor: Colors.black,
            indicatorWeight: 3,
            tabs: [
              Tab(text: "Unique"),
              Tab(text: "Gold"),
              Tab(text: "Silver"),
            ],
          ),
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              // 1. Banner
              Image.asset(
                "assets/images/gold.png",
                width: double.infinity,
                fit: BoxFit.cover,
              ),
              const SizedBox(height: 20),

              // 2. Shop by Category
              _sectionHeader("Shop by Category"),
              const SizedBox(height: 15),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    _categoryItem("assets/images/again.png", "Bracelets"),
                    _categoryItem("assets/images/sets.png", "Sets"),
                    _categoryItem("assets/images/chain.png", "Chains"),
                    _categoryItem("assets/images/earrings.png", "Earrings"),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // 3. New Arrivals
              _sectionHeader("New Arrivals"),
              _horizontalProductList([
                ProductCard(
                  image: "assets/images/frame.png",
                  title: "Rosy Refresh - Set of 2",
                  price: "599",
                  oldPrice: "699",
                ),
                ProductCard(
                  image: "assets/images/blue.png",
                  title: "Kundan Gold Pandal",
                  price: "800",
                  oldPrice: "950",
                ),
                ProductCard(
                  image: "assets/images/bangle.png",
                  title: "Gold Ring",
                  price: "9000",
                  oldPrice: "12500",
                ),
              ]),

              const SizedBox(height: 20),
              Image.asset("assets/images/banner.png", width: double.infinity),
              const SizedBox(height: 20),

              // 4. Similar Products
              _sectionHeader("Similar Product"),
              _horizontalSimilarProducts(),

              const SizedBox(height: 25),

              // 5. Best Seller
              Text("Best Seller"),
              _horizontalBestSellers(),

              const SizedBox(height: 20),
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.9,
                child: OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.black),
                  ),
                  child: GestureDetector(
                    onTap: (){
                      Get.toNamed("/category");
                    },
                    child: const Text(
                      "Explore More",
                      style: TextStyle(color: Colors.black),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // 6. Shop by Occasion
              Text("Shop by Occasion"),
              _horizontalOccasions(),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  // --- REUSABLE UI HELPERS (Prevents Memory Bloat) ---

  Widget _sectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          GestureDetector(
            onTap: (){
              Get.toNamed("/bottomnav");
            },
            child: const Text(
              "View All",
              style: TextStyle(
                decoration: TextDecoration.underline,
                fontSize: 13,
                color: Colors.grey,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _categoryItem(String img, String label) {
    return Padding(
      padding: const EdgeInsets.only(right: 20),
      child: Column(
        children: [
          CircleAvatar(
            backgroundColor: const Color(0XFFD9D9D9),
            radius: 38,
            child: Image.asset(img, height: 45, width: 45, fit: BoxFit.contain),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  Widget _horizontalProductList(List<Widget> cards) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.all(16),
      child: Row(
        children: cards
            .map(
              (c) =>
                  Padding(padding: const EdgeInsets.only(right: 15), child: c),
            )
            .toList(),
      ),
    );
  }

  Widget _horizontalSimilarProducts() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.all(16),
      child: Row(
        children: List.generate(
          3,
          (index) => Padding(
            padding: const EdgeInsets.only(right: 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    Container(
                      width: 160,
                      height: 140,
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Image.asset("assets/images/jok.png"),
                    ),
                    const Positioned(
                      bottom: 8,
                      right: 8,
                      child: CircleAvatar(
                        radius: 14,
                        backgroundColor: Color(0XFFD9D9D9),
                        child: Icon(
                          Icons.favorite_border,
                          size: 18,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                const Text(
                  "Studded Snail Earrings",
                  style: TextStyle(fontSize: 13),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _horizontalBestSellers() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          _bestSellerItem("assets/images/poop.png", "Gold Bracelet"),
          _bestSellerItem("assets/images/pendant.png", "Pendant Set"),
          _bestSellerItem("assets/images/classic.png", "Classic Chain"),
        ],
      ),
    );
  }

  Widget _bestSellerItem(String img, String label) {
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: Column(
        children: [
          Container(
            width: 120,
            height: 140,
            decoration: BoxDecoration(
              color: Colors.grey[50],
              borderRadius: BorderRadius.circular(10),
            ),
            child: Image.asset(img),
          ),
          const SizedBox(height: 5),
          Text(label, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  Widget _horizontalOccasions() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          _occasionCard("assets/images/set.png", "Wedding"),
          _occasionCard("assets/images/haar.png", "Party"),
          _occasionCard("assets/images/hairs.png", "Casual"),
        ],
      ),
    );
  }

  Widget _occasionCard(String img, String label) {
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.asset(img, width: 150, height: 120, fit: BoxFit.cover),
          ),
          const SizedBox(height: 5),
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
