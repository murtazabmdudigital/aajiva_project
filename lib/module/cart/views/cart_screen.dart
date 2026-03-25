import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final List<Map<String, dynamic>> products = [
    {
      "images": "assets/images/sandal.png",
      "title": "Rose|Silver Earrings",
      "size": "Size : 5-6mm",
      "Price": "499",
      "OldPrice": "600",
      "tag": "null",
      "isfav": "false",
    },

    {
      "images": "assets/images/watch.png",
      "title": "Rose Gold Watch",
      "size": "Size : 18mm",
      "Price": "599",
      "OldPrice": "700",
      "tag": "null",
      "isfav": "false",
    },

    {
      "images": "assets/images/pand.png",
      "title": " Gold Plated Pendent",
      "size": "Size : 15-25mm ",
      "Price": "499",
      "OldPrice": "600",
      "tag": "null",
      "isfav": "false",
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
           automaticallyImplyLeading: false,
          title: Row(
            children: [
              Text("Cart"),
            ],
          ),
          backgroundColor: Color(0XFFEDD0D0)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text("Secure Checkout", style: TextStyle(fontSize: 20)),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    SizedBox(
                      child: Container(
                        height: 117,
                        width: 162,
                        child: ClipRRect(
                          borderRadius: BorderRadiusGeometry.circular(10),
                          child: Image.asset("assets/images/frame.png"),
                        ),
                      ),
                    ),
                    SizedBox(width: 20),
                    Container(
                      height: 117,
                      width: 200,
                      child: ClipRRect(
                        child: Center(
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Text(
                                    "Gold Bracelet",
                                    style: TextStyle(fontSize: 18),
                                  ),
                                  SizedBox(width: 50),
                                  Icon(Icons.delete, color: Colors.red),
                                ],
                              ),
                              SizedBox(height: 5),
                              Row(
                                children: [
                                  Icon(Icons.currency_rupee, size: 20),
                                  Text(
                                    "26,000",
                                    style: TextStyle(fontSize: 17),
                                  ),
                                  SizedBox(width: 5),
                                  Icon(Icons.currency_rupee, size: 15),
                                  Text(
                                    "32,500",
                                    style: TextStyle(
                                      decoration: TextDecoration.lineThrough,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 10),
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Stack(
                                  children: [
                                    Container(
                                      width: 72,
                                      height: 23,
                                      decoration: BoxDecoration(
                                        borderRadius:
                                            BorderRadiusGeometry.circular(50),
                                        border: Border.all(
                                          color: Color(0XFFD9D9D9),
                                        ),
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        Container(
                                          width: 22,
                                          height: 22,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadiusGeometry.circular(
                                                  50,
                                                ),
                                            color: Color(0XFFD9D9D9),
                                          ),
                                          child: Icon(
                                            Icons.add,
                                            color: Colors.grey.shade100,
                                          ),
                                        ),
                                        SizedBox(width: 10),
                                        Text('1'),
                                        SizedBox(width: 10),
                                        Container(
                                          width: 22,
                                          height: 22,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadiusGeometry.circular(
                                                  50,
                                                ),
                                            color: Color(0XFFD9D9D9),
                                          ),
                                          child: Icon(
                                            Icons.remove,
                                            color: Colors.grey.shade100,
                                          ),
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
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            GridView.builder(
              itemCount: products.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 0.72,
              ),
              itemBuilder: (context, index) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 110,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: Colors.grey.shade100,
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.asset(
                          products[index]["images"],
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),

                    const SizedBox(height: 4),

                    // ── Title ──
                    Text(
                      products[index]["title"],
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),

                    // ── Size ──
                    Text(
                      products[index]["size"],
                      style: const TextStyle(fontSize: 9, color: Colors.grey),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),

                    // ── Price Row ──
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        const Icon(Icons.currency_rupee, size: 10),
                        Text(
                          products[index]["Price"],
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 3),
                        const Icon(
                          Icons.currency_rupee,
                          size: 9,
                          color: Colors.grey,
                        ),
                        Text(
                          products[index]["OldPrice"],
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                      ],
                    ),
                  ],
                );
              },
            ),

            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 250, top: 20),
                  child: Text('Price Details', style: TextStyle(fontSize: 20)),
                ),
                Divider(),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Text('Total MRP:', style: TextStyle(fontSize: 16)),
                      Spacer(),
                      Padding(
                        padding: const EdgeInsets.only(right: 30),
                        child: Text('32,500', style: TextStyle(fontSize: 16)),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Text('Shipping Charges:', style: TextStyle(fontSize: 16)),
                      Spacer(),
                      Padding(
                        padding: const EdgeInsets.only(right: 40),
                        child: Text('Free', style: TextStyle(fontSize: 16)),
                      ),
                    ],
                  ),
                ),
                Divider(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text('  Estimated Amount:', style: TextStyle(fontSize: 16)),
                    Spacer(),
                    Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(right: 10),
                          child: Text('26,000', style: TextStyle(fontSize: 16)),
                        ),
                        Text('(incl. of all taxes)'),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 50),
                Container(
                  width: double.infinity,
                  height: 60,
                  color: Color(0XFFEDD0D0),
                  child: Row(
                    children: [
                      Icon(Icons.currency_rupee),
                      Text("26,000",style: TextStyle(fontSize: 20),),
                      Spacer(),
                      ElevatedButton(
                        onPressed: () {},
                        child: Text("Continue"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0XFFC07070),
                          foregroundColor: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
