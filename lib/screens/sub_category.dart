import 'package:flutter/material.dart';
import 'package:restofood/config.dart';
import 'package:restofood/screens/product_a.dart';

class SubCategory extends StatefulWidget {
  final String cat_id;
  final String cat_name;
  const SubCategory({super.key, required this.cat_id, required this.cat_name});

  @override
  State<SubCategory> createState() => _SubCategoryState();
}

class _SubCategoryState extends State<SubCategory> {
  var sub_arr = [
    {
      "sub_id": "1",
      "sub_image": "assets/category/cat1.png",
      "sub_name": "سمك",
    },
    {
      "sub_id": "2",
      "sub_image": "assets/category/cat2.png",
      "sub_name": "قريدس ",
    },
    {
      "sub_id": "3",
      "sub_image": "assets/category/cat3.png",
      "sub_name": "جمبري",
    },
    {
      "sub_id": "4",
      "sub_image": "assets/category/cat4.png",
      "sub_name": "كالميري",
    },
    {
      "sub_id": "5",
      "sub_image": "assets/category/cat5.png",
      "sub_name": "cat5",
    },
    {
      "sub_id": "6",
      "sub_image": "assets/category/cat6.png",
      "sub_name": "cat6",
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.cat_name),
      ),
      body: Container(
        child: ListView.builder(
          itemCount: sub_arr.length,
          itemBuilder: (context, index) => Card(
            color: Colors.orange[50],
            child: SingleSubCategory(
                sub_id: sub_arr[index]['sub_id']!,
                sub_name: sub_arr[index]['sub_name']!,
                sub_image: sub_arr[index]['sub_image']!),
          ),
        ),
      ),
    );
  }
}

class SingleSubCategory extends StatelessWidget {
  const SingleSubCategory(
      {super.key,
      required this.sub_id,
      required this.sub_name,
      required this.sub_image});
  final String sub_id;
  final String sub_name;
  final String sub_image;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => ProductA(pro_name: sub_name)));
      },
      child: ListTile(
        leading: Container(
          margin: EdgeInsets.all(8.0),
          padding: EdgeInsets.all(8.0),
          width: 60.0,
          height: 60.0,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(25.0),
            color: primaryColor.withAlpha(30),
          ),
          child: Image.asset(sub_image),
        ),
        title: Text(
          sub_name,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12.0),
        ),
        trailing: Icon(Icons.arrow_forward_ios),
      ),
    );
  }
}
