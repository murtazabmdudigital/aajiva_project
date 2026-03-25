import 'package:flutter/material.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

class WishlistScreen extends StatefulWidget {
  const WishlistScreen({super.key});

  @override
  State<WishlistScreen> createState() => _WishlistScreenState();
}

class _WishlistScreenState extends State<WishlistScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0XFFEDD0D0),
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            GestureDetector(
              onTap: (){
                Get.toNamed('/logoutprofile');
              },
                child: Icon(Icons.arrow_back)),
            Text("WishList"),
          ],
        ),

      ),
      body: Column(
        children: [
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Column(
                      children: [
                        Container(
                          width: 178,
                          height: 115,
                          child: ClipRRect(
                            borderRadius: BorderRadiusGeometry.circular(10),
                            child: Image.asset("assets/images/frame.png"),
                          ),
                        ),
                        SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Gold Bracelet",
                              style: TextStyle(fontSize: 20),
                            ),
                            SizedBox(width: 15),
                            Icon(Icons.delete, color: Colors.red),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,

                          children: [
                            Icon(Icons.currency_rupee),
                            Text("26,000", style: TextStyle(fontSize: 18)),
                            Icon(Icons.currency_rupee, size: 15),
                            Text(
                              "32,500",
                              style: TextStyle(
                                fontSize: 12,
                                decoration: TextDecoration.lineThrough,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        SizedBox(
                          width: 170,
                          child: OutlinedButton(
                            onPressed: () {},
                            child: Text("Add to Cart"),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.black,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadiusGeometry.circular(10),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(width: 10),

                    Column(
                      children: [
                        Container(
                          width: 178,
                          height: 115,
                          child: ClipRRect(
                            borderRadius: BorderRadiusGeometry.circular(10),
                            child: Image.asset("assets/images/frame.png"),
                          ),
                        ),
                        SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Gold Bracelet",
                              style: TextStyle(fontSize: 20),
                            ),
                            SizedBox(width: 15),
                            Icon(Icons.delete, color: Colors.red),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,

                          children: [
                            Icon(Icons.currency_rupee),
                            Text("26,000", style: TextStyle(fontSize: 18)),
                            Icon(Icons.currency_rupee, size: 15),
                            Text(
                              "32,500",
                              style: TextStyle(
                                fontSize: 12,
                                decoration: TextDecoration.lineThrough,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        SizedBox(
                          width: 170,
                          child: OutlinedButton(
                            onPressed: () {},
                            child: Text("Add to Cart"),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.black,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadiusGeometry.circular(10),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          Spacer(),
          Container(
            width: double.infinity,
            height: 60,
            color: Color(0XFFEDD0D0),
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: Text(
                    " Send your wishlist to friends",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                Spacer(),
                Padding(
                  padding: const EdgeInsets.only(right: 20),
                  child: ElevatedButton(
                    onPressed: () {},
                    child: Row(
                      children: [
                        Text("Share"),
                        SizedBox(width: 10),
                        Icon(Icons.share),
                      ],
                    ),

                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0XFFC07070),
                      foregroundColor: Colors.white,
                    ),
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
