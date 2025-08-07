import 'package:flutter/material.dart';
import 'package:restofood/config.dart';
import 'package:restofood/shopping/shopping_cart.dart';

class ProductDetail extends StatefulWidget {
  const ProductDetail({super.key});

  @override
  State<ProductDetail> createState() => _ProductDetailState();
}

class _ProductDetailState extends State<ProductDetail> {
  Widget HeaderBuilder() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          // padding: EdgeInsets.all(.0),
          margin: EdgeInsets.only(right: 25.0, top: 12),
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
          ),
          child: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(
                Icons.arrow_back_ios_new,
                color: primaryColor,
              )),
        ),
        const Spacer(),
        Container(
          //  padding: EdgeInsets.all(6.0),
          margin: EdgeInsets.only(left: 25.0, top: 12),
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
          ),
          child: IconButton(
              onPressed: () {
                Navigator.of(context).push(MaterialPageRoute(
                    builder: (context) => const ShoppingCart()));
              },
              icon: Icon(
                Icons.shopping_bag,
                color: primaryColor,
              )),
        )
      ],
    );
  }

  Widget BottomBuilder() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      //  crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 35.0,
          height: 35.0,
          // padding: EdgeInsets.only(right: .0),
          margin: EdgeInsets.only(right: 25.0, top: 12),
          decoration: BoxDecoration(
            boxShadow: const [
              BoxShadow(
                color: Colors.white,
                offset: Offset(0, 5),
                blurRadius: 12.0,
                spreadRadius: -5.0,
                blurStyle: BlurStyle.outer,
              )
            ],
            borderRadius: BorderRadius.circular(10.0),
            color: primaryColor,
          ),
          child: IconButton(
              onPressed: () {},
              icon: Icon(
                size: 21.0,
                Icons.add,
                color: Colors.white,
              )),
        ),
        Container(
          padding: EdgeInsets.all(4.0),
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.horizontal(
                  right: Radius.circular(20.0), left: Radius.circular(20.0))),
          child: Text(
            "4 طلبية",
            style: TextStyle(color: primaryColor, fontWeight: FontWeight.bold),
          ),
        ),
        Container(
            width: 35.0,
            height: 35.0,
            //  padding: EdgeInsets.all(6.0),
            margin: EdgeInsets.only(left: 25.0, top: 12),
            decoration: BoxDecoration(
              boxShadow: const [
                BoxShadow(
                  color: Colors.white,
                  offset: Offset(0, 5),
                  blurRadius: 15.0,
                  spreadRadius: -5.0,
                  blurStyle: BlurStyle.outer,
                )
              ],
              borderRadius: BorderRadius.circular(10.0),
              color: primaryColor,
            ),
            child: IconButton(
              onPressed: () {},
              icon: const Image(
                width: 15.0,
                height: 15.0,
                image: AssetImage("assets/icons/minus.png"),
              ),
            ))
      ],
    );
  }

  // ignore: non_constant_identifier_names
  Widget RateReview() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Image(
              width: 25.0,
              height: 25.0,
              image: AssetImage(
                "assets/icons/fire.png",
              )),
          const Text(
            "data",
            style: TextStyle(color: Colors.grey),
          ),
          const Spacer(),
          Icon(
            Icons.star,
            color: Colors.yellow.withAlpha(230),
          ),
          const Text(
            "data",
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget BottomScaffold() {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
        padding: EdgeInsets.all(10.0),
        margin: EdgeInsets.only(bottom: 5.0),
        decoration: BoxDecoration(
          boxShadow: const [
            BoxShadow(
              color: Colors.grey,
              offset: const Offset(0, 5),
              blurRadius: 12.0,
              spreadRadius: -5.0,
              blurStyle: BlurStyle.outer,
            )
          ],
          color: primaryColor,
          borderRadius: const BorderRadius.horizontal(
              left: Radius.circular(30.0), right: Radius.circular(30.0)),
        ),
        child: Row(
          children: [
            const Padding(padding: EdgeInsets.only(left: 20.0)),
            const Text(
              '15\$',
              style: TextStyle(color: Colors.white, fontSize: 30.0),
            ),
            const Spacer(),
            Container(
              width: MediaQuery.of(context).size.width / 2,
              decoration: BoxDecoration(
                  color: Colors.orange[400],
                  borderRadius: BorderRadius.circular(20.0)),
              child: Row(
                children: [
                  Container(
                    child: Image.asset("assets/icons/shoppingBag.png"),
                    width: 38.0,
                    height: 38.0,
                    padding: EdgeInsets.all(8.0),
                    decoration: BoxDecoration(
                        color: Colors.orange,
                        borderRadius: BorderRadius.circular(20.0)),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12.0),
                    child: const Text(
                      "إضافة الى الكرت",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Directionality(
        textDirection: TextDirection.rtl,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              height: MediaQuery.of(context).size.height / 2,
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
                image: const DecorationImage(
                    image: AssetImage("assets/products/pro1.jpg"),
                    fit: BoxFit.fill),
                borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(30.0),
                    bottomRight: Radius.circular(30.0)),
              ),
              child: Stack(
                children: [
                  Positioned(
                    child: HeaderBuilder(),
                  ),
                  Positioned(
                    child: BottomBuilder(),
                    bottom: 30,
                    left: 50,
                    right: 50,
                  )
                ],
              ),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                      padding: EdgeInsets.all(15.0),
                      child: Text(
                        "الوجبة 1",
                        style: TextStyle(
                            fontSize: 30.0,
                            fontWeight: FontWeight.bold,
                            color: primaryColor.withAlpha(250)),
                      )),
                  RateReview(),
                  Container(
                      padding: EdgeInsets.all(15.0),
                      child: const Text(
                        'describtion describtion \ndescribtion describtion describtion describtiondescribtiondescribtiondescribtiondescribtiondescribtiondescribtiondescribtiondescribtiondescribtion',
                        style: TextStyle(
                            fontSize: 15.0,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey),
                      )),
                ],
              ),
            )
          ],
        ),
      )),
      bottomNavigationBar: BottomScaffold(),
    );
  }
}
