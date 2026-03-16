import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ProductCard extends StatelessWidget {
  final String image;
  final String title;
  final String price;
  final String oldPrice;

  const ProductCard({
    super.key,
    required this.image,
    required this.title,
    required this.price,
    required this.oldPrice,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
            Container(
              width: 147,
              height: 100,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  image,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Positioned(
              bottom: 10,
              right: 10,
              child: Container(
                height: 20,
                width: 20,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(3),
                  color: Color(0XFFD9D9D9),
                ),
                child: Icon(
                  Icons.favorite_border,
                  color: Colors.black,
                  size: 18,
                ),
              ),
            ),
          ],
        ),

        SizedBox(height: 5),

        Text(
          title,
          style: TextStyle(fontSize: 13),
        ),

        Row(
          children: [
            Icon(Icons.currency_rupee, size: 16),
            Text(
              price,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SizedBox(width: 5),
            Icon(Icons.currency_rupee, size: 14, color: Color(0XFF838383)),
            Text(
              oldPrice,
              style: TextStyle(
                color: Color(0XFF838383),
                fontSize: 12,
                fontWeight: FontWeight.bold,
                decoration: TextDecoration.lineThrough,
              ),
            ),
          ],
        ),

        Row(
          children: [
            Container(
              height: 26,
              width: 59,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(3),
                color: Colors.black,
              ),
              child: Image.asset(
                "assets/images/trans.png",
                height: 20,
              ),
            ),
            SizedBox(width: 5),
            Container(
              height: 26,
              width: 59,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(3),
                color: Colors.white,
                border: Border.all(color: Colors.grey),
              ),
              child: Image.asset("assets/images/bag.png"),
            ),
          ],
        ),
      ],
    );
  }
}