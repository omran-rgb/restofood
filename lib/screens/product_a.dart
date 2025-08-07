import 'package:flutter/material.dart';
import 'package:restofood/config.dart';

class ProductA extends StatefulWidget {
  final String pro_name;
  const ProductA({super.key, required this.pro_name});

  @override
  State<ProductA> createState() => _ProductAState();
}

class _ProductAState extends State<ProductA> {
  var pro_arr = [
    {
      "pro_id": "1",
      "pro_image": "assets/products/pro1.jpg",
      "pro_name": "pro1",
      "pro_desc": "desc desc desc desc desc desc",
      "pro_Fav": "1",
    },
    {
      "pro_id": "2",
      "pro_image": "assets/products/pro2.jpg",
      "pro_name": "pro2",
      "pro_desc": "desc desc desc desc desc desc",
      "pro_Fav": "1",
    },
    {
      "pro_id": "3",
      "pro_image": "assets/products/pro3.jpg",
      "pro_name": "pro3",
      "pro_desc": "desc desc desc desc desc desc",
      "pro_Fav": "0",
    },
    {
      "pro_id": "3",
      "pro_image": "assets/products/pro3.jpg",
      "pro_name": "pro3",
      "pro_desc": "desc desc desc desc desc desc",
      "pro_Fav": "0",
    },
    {
      "pro_id": "3",
      "pro_image": "assets/products/pro3.jpg",
      "pro_name": "pro3",
      "pro_desc": "desc desc desc desc desc desc",
      "pro_Fav": "1",
    },
    {
      "pro_id": "3",
      "pro_image": "assets/products/pro3.jpg",
      "pro_name": "pro3",
      "pro_desc": "desc desc desc desc desc desc",
      "pro_Fav": "0",
    },
    {
      "pro_id": "3",
      "pro_image": "assets/products/pro3.jpg",
      "pro_name": "pro3",
      "pro_desc": "desc desc desc desc desc desc",
      "pro_Fav": "1",
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text(widget.pro_name),
      ),
      body: ListView.builder(
        itemCount: pro_arr.length,
        itemBuilder: (context, index) {
          return SingleProduct(
            pro_id: pro_arr[index]["pro_id"]!,
            pro_image: pro_arr[index]["pro_image"]!,
            pro_name: pro_arr[index]["pro_name"]!,
            pro_desc: pro_arr[index]["pro_desc"]!,
            pro_Fav: pro_arr[index]["pro_Fav"]!,
          );
        },
      ),
    );
  }
}

class SingleProduct extends StatelessWidget {
  const SingleProduct(
      {super.key,
      required this.pro_id,
      required this.pro_image,
      required this.pro_name,
      required this.pro_desc,
      required this.pro_Fav});
  final String pro_id;
  final String pro_image;
  final String pro_name;
  final String pro_desc;
  final String pro_Fav;

  @override
  Widget build(BuildContext context) {
    bool _isPortrait =
        MediaQuery.of(context).orientation == Orientation.portrait;
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
          width: MediaQuery.of(context).size.width,
          height: _isPortrait
              ? MediaQuery.of(context).size.height / 6
              : MediaQuery.of(context).size.height / 3,
          child: Card(
            color: Colors.white,
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Row(
                children: [
                  Container(
                    width: 100.0,
                    height: 100.0,
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color: primaryColor,
                          offset: const Offset(0, 5),
                          blurRadius: 12.0,
                          spreadRadius: -5.0,
                          blurStyle: BlurStyle.outer,
                        )
                      ],
                      borderRadius: BorderRadius.circular(15.0),
                      color: Colors.white,
                      image: DecorationImage(
                          image: AssetImage(pro_image), fit: BoxFit.cover),
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(right: 10.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          pro_name,
                          style: const TextStyle(fontSize: 25.0),
                        ),
                        RichText(
                          overflow: TextOverflow.clip,
                          maxLines: 2,
                          text: const TextSpan(children: [
                            TextSpan(
                              text: "اطيب الاطعمة ستجدها لدينا دائماً",
                              style: TextStyle(
                                fontSize: 12.0,
                                color: Colors.grey,
                              ),
                            )
                          ]),
                        )
                      ],
                    ),
                  ),
                  const Spacer(),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Icon(Icons.favorite_border),
                      _isOffer(pro_Fav),
                    ],
                  ),
                ],
              ),
            ),
          )),
    );
  }
}

Widget _isOffer(pro_Fav) {
  return pro_Fav == "1"
      ? Container(
          padding: EdgeInsets.symmetric(horizontal: 7.0),
          decoration: BoxDecoration(
              color: primaryColor,
              borderRadius: const BorderRadius.horizontal(
                  left: Radius.circular(10.0), right: Radius.circular(10.0))),
          child: const Text(
            "عرض",
            style: TextStyle(color: Colors.white),
          ))
      : const Text("");
}
