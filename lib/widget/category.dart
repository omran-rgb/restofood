import 'package:flutter/material.dart';
import 'package:restofood/config.dart';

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
    return Column(
      children: [
        Container(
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
        Text(
          cat_name,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12.0),
        ),
      ],
    );
  }
}
