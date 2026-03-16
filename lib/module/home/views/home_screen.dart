import 'package:aajiva_project/widgets/widget_home_screen.dart';
import 'package:flutter/material.dart';

import '../../../widgets/widget_home_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          title: Row(
            children: [
              Image.asset("assets/images/aajiva.png", height: 40),

              SizedBox(width: 10),

              Expanded(
                child: SizedBox(
                  height: 40,
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "Search",
                      prefixIcon: Icon(Icons.search),
                      suffixIcon: Icon(Icons.tune),

                      contentPadding: EdgeInsets.symmetric(vertical: 0),

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide(color: Colors.black),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.black),
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(width: 10),
              Icon(Icons.notifications_none),
            ],
          ),
          bottom: TabBar(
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
              Image.asset("assets/images/gold.png"),
              SizedBox(height: 10),

              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Center(
                      child: Text(
                        "Shop by Category",
                        style: TextStyle(fontSize: 18),
                      ),
                    ),
                  ),
                  Text(
                    "View All",
                    style: TextStyle(decoration: TextDecoration.underline),
                  ),
                ],
              ),

              Row(
                children: [
                  Column(
                    children: [
                      CircleAvatar(
                        backgroundColor: Color(0XFFD9D9D9),
                        radius: 40, // Circle size
                        child: Image.asset(
                          "assets/images/again.png",
                          height: 50, // smaller image height
                          width: 50, // smaller image width
                          fit: BoxFit.contain,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text("Bracelets"),
                    ],
                  ),
                  SizedBox(width: 17),
                  Column(
                    children: [
                      CircleAvatar(
                        backgroundColor: Color(0XFFD9D9D9),
                        radius: 40, // Circle size
                        child: Image.asset(
                          "assets/images/sets.png",
                          height: 50, // smaller image height
                          width: 50, // smaller image width
                          fit: BoxFit.contain,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text("Sets"),
                    ],
                  ),
                  SizedBox(width: 17),
                  Column(
                    children: [
                      CircleAvatar(
                        backgroundColor: Color(0XFFD9D9D9),
                        radius: 40, // Circle size
                        child: Image.asset(
                          "assets/images/chain.png",
                          height: 50, // smaller image height
                          width: 50, // smaller image width
                          fit: BoxFit.contain,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text("Chains"),
                    ],
                  ),
                  SizedBox(width: 17),
                  Column(
                    children: [
                      CircleAvatar(
                        backgroundColor: Color(0XFFD9D9D9),
                        radius: 40, // Circle size
                        child: Image.asset(
                          "assets/images/earrings.png",
                          height: 50, // smaller image height
                          width: 50, // smaller image width
                          fit: BoxFit.contain,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text("Earrings"),
                    ],
                  ),
                  SizedBox(width: 17),
                ],
              ),

              SizedBox(height: 20),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Padding(
                  padding: const EdgeInsets.only(left: 10),
                  child: Row(
                    children: [
                      // categories
                    ],
                  ),
                ),
              ),

              SizedBox(height: 10),

              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Center(
                      child: Text(
                        "New Arrivals",
                        style: TextStyle(fontSize: 17),
                      ),
                    ),
                  ),
                  Text(
                    "View All",
                    style: TextStyle(decoration: TextDecoration.underline),
                  ),
                ],
              ),

              SizedBox(height: 10),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      ProductCard(
                        image: "assets/images/frame.png",
                        title: "Rosy Refresh - Set of 2",
                        price: "599",
                        oldPrice: "699",
                      ),
                      SizedBox(width: 15),
                      ProductCard(
                        image: "assets/images/blue.png",
                        title: "Kundan Gold Plated Pandal",
                        price: "800",
                        oldPrice: "950",
                      ),
                      SizedBox(width: 15),
                      ProductCard(
                        image: "assets/images/bangle.png",
                        title: "Gold Ring",
                        price: "9000",
                        oldPrice: "12500",
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 10),

              Row(
                children: [
                  Expanded(child: Center(child: Text("Trending product’s"))),
                  Text(
                    "View All",
                    style: TextStyle(decoration: TextDecoration.underline),
                  ),
                ],
              ),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    ProductCard(
                      image: "assets/images/todo.png",
                      title: "Rose | Silver  Earrings\nSize : 5-6mm ",
                      price: "9000",
                      oldPrice: "9500",
                    ),
                    SizedBox(width: 20),
                    ProductCard(
                      image: "assets/images/watch.png",
                      title: "Rose Gold Watch\nSize : 18mm ",
                      price: "800",
                      oldPrice: "950",
                    ),
                    SizedBox(width: 20),
                    ProductCard(
                      image: "assets/images/locket.png",
                      title: " Gold Plated Pendent\nSize : 15-25mm  ",
                      price: "599",
                      oldPrice: "699",
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10),
              Image.asset("assets/images/banner.png"),
              Row(
                children: [
                  Expanded(
                    child: Center(
                      child: Text(
                        "Similar Product",
                        style: TextStyle(fontSize: 17),
                      ),
                    ),
                  ),
                  Text(
                    "View All",
                    style: TextStyle(decoration: TextDecoration.underline),
                  ),
                ],
              ),
              SizedBox(height: 15),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    Column(
                      children: [
                        Container(
                          width: 183,
                          height: 160,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Image.asset("assets/images/jok.png"),
                        ),
                        Text("Studded Snail Earrings")
                      ],
                    ),
                    SizedBox(width: 20,),
                    Column(
                      children: [
                        Container(
                          width: 183,
                          height: 160,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Image.asset("assets/images/jok.png"),
                        ),
                        Text("Studded Snail Earrings")
                      ],
                    ),
                    SizedBox(width: 20,),
                    Column(
                      children: [
                        Container(
                          width: 183,
                          height: 160,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Image.asset("assets/images/jok.png"),
                        ),
                        Text("Studded Snail Earrings")
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
