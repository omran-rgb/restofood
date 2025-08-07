import 'package:flutter/material.dart';
import 'package:restofood/screens/product_detail.dart';
import 'package:restofood/config.dart';

class Favorite extends StatefulWidget {
  const Favorite({super.key});

  @override
  State<Favorite> createState() => _FavoriteState();
}

class _FavoriteState extends State<Favorite> {
  var pro_arr = [
    {
      "pro_id": "1",
      "pro_image": "assets/products/pro1.jpg",
      "pro_name": "pro1",
      "pro_desc": "desc desc desc desc desc desc",
    },
    {
      "pro_id": "2",
      "pro_image": "assets/products/pro2.jpg",
      "pro_name": "pro2",
      "pro_desc": "desc desc desc desc desc desc",
    },
    {
      "pro_id": "3",
      "pro_image": "assets/products/pro3.jpg",
      "pro_name": "pro3",
      "pro_desc": "desc desc desc desc desc desc",
    },
    {
      "pro_id": "3",
      "pro_image": "assets/products/pro3.jpg",
      "pro_name": "pro3",
      "pro_desc": "desc desc desc desc desc desc",
    },
    {
      "pro_id": "3",
      "pro_image": "assets/products/pro3.jpg",
      "pro_name": "pro3",
      "pro_desc": "desc desc desc desc desc desc",
    },
    {
      "pro_id": "3",
      "pro_image": "assets/products/pro3.jpg",
      "pro_name": "pro3",
      "pro_desc": "desc desc desc desc desc desc",
    },
    {
      "pro_id": "3",
      "pro_image": "assets/products/pro3.jpg",
      "pro_name": "pro3",
      "pro_desc": "desc desc desc desc desc desc",
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("المفضلة"),
      ),
      body: GridView.builder(
          itemCount: pro_arr.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, mainAxisSpacing: 5.0, childAspectRatio: 0.75),
          itemBuilder: (context, index) {
            return SingleProduct(
                pro_id: pro_arr[index]["pro_id"]!,
                pro_image: pro_arr[index]["pro_image"]!,
                pro_name: pro_arr[index]["pro_name"]!,
                pro_desc: pro_arr[index]["pro_desc"]!);
          }),
    );
  }
}

class SingleProduct extends StatelessWidget {
  const SingleProduct(
      {super.key,
      required this.pro_id,
      required this.pro_image,
      required this.pro_name,
      required this.pro_desc});
  final String pro_id;
  final String pro_image;
  final String pro_name;
  final String pro_desc;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8.0),
      margin: EdgeInsets.all(5.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.0),
        color: Colors.white,
      ),
      child: GestureDetector(
        onTap: () {
          Navigator.push(context,
              MaterialPageRoute(builder: (context) => ProductDetail()));
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              Icons.favorite_border,
              color: primaryColor,
            ),
            Container(
              margin: const EdgeInsets.all(8.0),
              width: MediaQuery.of(context).size.width / 2.5,
              height: 120,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15.0),
                image: DecorationImage(
                    fit: BoxFit.cover, image: AssetImage(pro_image)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 12.0, right: 12.0),
              child: Text(
                pro_name,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Row(
              children: [
                Text(pro_id),
                const Spacer(),
                const Text("data"),
                const Icon(
                  Icons.star_border,
                  color: Colors.yellow,
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}
