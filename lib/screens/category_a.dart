import 'package:flutter/material.dart';
import 'package:restofood/config.dart';
import 'package:restofood/screens/sub_category.dart';

class CategoryA extends StatefulWidget {
  const CategoryA({super.key});

  @override
  State<CategoryA> createState() => _CategoryAState();
}

class _CategoryAState extends State<CategoryA> {
  var cat_arr = [
    {
      "cat_id": "1",
      "cat_image": "assets/category/cat1.png",
      "cat_name": "مأكولات بحرية ",
    },
    {
      "cat_id": "2",
      "cat_image": "assets/category/cat2.png",
      "cat_name": "مقبلات ",
    },
    {
      "cat_id": "3",
      "cat_image": "assets/category/cat3.png",
      "cat_name": "مشاوي",
    },
    {
      "cat_id": "4",
      "cat_image": "assets/category/cat4.png",
      "cat_name": "cat4",
    },
    {
      "cat_id": "5",
      "cat_image": "assets/category/cat5.png",
      "cat_name": "cat5",
    },
    {
      "cat_id": "6",
      "cat_image": "assets/category/cat6.png",
      "cat_name": "cat6",
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("قائمة المأكولات"),
      ),
      body: Container(
        child: ListView.builder(
          itemCount: cat_arr.length,
          itemBuilder: (context, index) => Card(
            child: SingleCategory(
                cat_id: cat_arr[index]['cat_id']!,
                cat_name: cat_arr[index]['cat_name']!,
                cat_image: cat_arr[index]['cat_image']!),
          ),
        ),
      ),
    );
  }
}

class SingleCategory extends StatelessWidget {
  const SingleCategory(
      {super.key,
      required this.cat_id,
      required this.cat_name,
      required this.cat_image});
  final String cat_id;
  final String cat_name;
  final String cat_image;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) =>
                    SubCategory(cat_id: cat_id, cat_name: cat_name)));
      },
      child: ListTile(
        leading: Container(
          margin: EdgeInsets.all(8.0),
          padding: EdgeInsets.all(8.0),
          width: 60.0,
          height: 60.0,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15.0),
            color: primaryColor.withAlpha(70),
          ),
          child: Image.asset(cat_image),
        ),
        title: Text(
          cat_name,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12.0),
        ),
        trailing: Icon(Icons.arrow_forward_ios),
      ),
    );
  }
}
