import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:google_fonts/google_fonts.dart';

class CategoryScreen extends StatefulWidget {
  const CategoryScreen({super.key});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  final List<Map<String, String>> categories = [
    {"image": "assets/images/earrings1.png", "title": "Earrings"},
    {"image": "assets/images/snake.png", "title": "Chain"},
    {"image": "assets/images/pika.png", "title": "Pendant"},
    {"image": "assets/images/brass.png", "title": "Bracelets"},
    {"image": "assets/images/bangal.png", "title": "Bangles"},
    {"image": "assets/images/anklets.png", "title": "Anklets"},
    {"image": "assets/images/choker.png", "title": "Choker"},
    {"image": "assets/images/rings.png", "title": "Couple Ring"},
  ];

  final List<Map<String, String>> another = [
    {"image": "assets/images/ringa.png", "title": "Rings"},
    {"image": "assets/images/chain123.png", "title": "Chain"},
    {"image": "assets/images/kada.png", "title": "Bracelets"},
    {"image": "assets/images/ringa.png", "title": "Pendants"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(

        backgroundColor: Color(0XFFEDD0D0),
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            Text(
              'Categories',
              style: GoogleFonts.nunitoSans(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            const Spacer(),
            const Icon(Icons.favorite_border, color: Colors.black),
            const SizedBox(width: 10),
            const Icon(Icons.search, color: Colors.black),
          ],
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.asset(
              'assets/images/banner111.png',
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 10),

            // ── First Grid (categories) ──
            GridView.builder(
              itemCount: categories.length,
              shrinkWrap: true,
              physics:  NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 8),
              gridDelegate:  SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 0.75,
              ),
              itemBuilder: (context, index) {
                return Column(
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.asset(
                          categories[index]["image"]!,
                          fit: BoxFit.cover,
                          width: double.infinity,
                        ),
                      ),
                    ),
                     SizedBox(height: 4),
                    Text(
                      categories[index]["title"]!, // ✅ removed space from key
                      style:  TextStyle(fontSize: 10),
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                );
              },
            ),

             SizedBox(height: 10),







            // ── Men's Collection Banner ──
            Stack(
              children: [
                Image.asset(
                  "assets/images/banner123.png",
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Positioned(
                  right: 20,
                  top: 30,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        "Men's\nCollection",
                        textAlign: TextAlign.center,
                        style:  TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                       SizedBox(height: 1),
                      SizedBox(
                        width: 100,
                        height: 32,
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor:  Color(0xFF93857885),
                            foregroundColor: Colors.black,
                            padding: EdgeInsets.zero,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                          child: Text(
                            "Explore",),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

             SizedBox(height: 10),

            // ── Second Grid (another) ──
            GridView.builder(
              itemCount: another.length,
              shrinkWrap: true,
              physics:  NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 8),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 0.75,
              ),
              itemBuilder: (context, index) {
                return Column(
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.asset(
                          another[index]["image"]!,
                          fit: BoxFit.cover,
                          width: double.infinity,
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      another[index]["title"]!,
                      style: const TextStyle(fontSize: 10),
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                );
              },
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
