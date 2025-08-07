import 'package:flutter/material.dart';
import 'package:restofood/config.dart';
import 'package:restofood/screens/product_detail.dart';
import 'package:restofood/widget/category.dart';
import 'package:restofood/widget/products.dart';
import 'package:restofood/drawer/mydrawer.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final GlobalKey<ScaffoldState> _keyDrawer = GlobalKey<ScaffoldState>();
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
  ];
  var cat_arr = [
    {
      "cat_id": "1",
      "cat_image": "assets/category/cat1.png",
      "cat_name": "cat1",
    },
    {
      "cat_id": "2",
      "cat_image": "assets/category/cat2.png",
      "cat_name": "cat2",
    },
    {
      "cat_id": "3",
      "cat_image": "assets/category/cat3.png",
      "cat_name": "cat3",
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
      key: _keyDrawer,
      endDrawer: const Mydrawer(),
      body: SafeArea(
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Container(
                alignment: Alignment.topRight,
                child: Row(
                  children: [
                    const Text(
                      "توصيل الى",
                      style: TextStyle(color: Colors.grey),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.only(
                        left: 5.0,
                      ),
                      child: Image.asset(
                        "assets/logo.png",
                        width: MediaQuery.of(context).size.width / 4,
                        height: 37,
                      ),
                    )
                  ],
                )),
            Container(
                padding: EdgeInsets.symmetric(vertical: 4.0, horizontal: 8.0),
                alignment: Alignment.topRight,
                child: Row(
                  children: [
                    const Text(
                      "الموقع الحالي",
                      style: TextStyle(
                          fontSize: 20.0, fontWeight: FontWeight.bold),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: Icon(
                        Icons.arrow_drop_down_sharp,
                        size: 30.0,
                        color: primaryColor,
                      ),
                    ),
                  ],
                )),
            Row(
              children: [
                IconButton(
                    onPressed: () {
                      _keyDrawer.currentState!.openEndDrawer();
                    },
                    icon: Icon(
                      Icons.menu,
                      color: primaryColor,
                      size: 30.0,
                    )),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.only(left: 8.0, right: 8.0),
                    width: MediaQuery.of(context).size.width - 35.0,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15.0),
                      color: Colors.grey[200],
                    ),
                    child: const TextField(
                      decoration: InputDecoration(
                        hintText: "إبحث",
                        border: InputBorder.none,
                        suffixIcon: Icon(Icons.search),
                      ),
                    ),
                  ),
                )
              ],
            ),
            const SizedBox(
              height: 10.0,
            ),
            GestureDetector(
              onTap: () {},
              child: Container(
                // width: MediaQuery.of(context).size.width,
                height: 100.0,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: cat_arr.length,
                  itemBuilder: (context, index) => SingleCategory(
                      cat_id: cat_arr[index]['cat_id']!,
                      cat_name: cat_arr[index]['cat_name']!,
                      cat_image: cat_arr[index]['cat_image']!),
                ),
              ),
            ),
            GestureDetector(
              onTap: () {
                Navigator.of(context).push(MaterialPageRoute(
                    builder: (context) => const ProductDetail()));
              },
              child: Container(
                height: (MediaQuery.of(context).size.height / 3) * 2 - 80.0,
                child: ListView.builder(
                  itemCount: pro_arr.length,
                  itemBuilder: (context, index) => SingleProduct(
                      pro_id: pro_arr[index]["pro_id"]!,
                      pro_image: pro_arr[index]["pro_image"]!,
                      pro_name: pro_arr[index]["pro_name"]!,
                      pro_desc: pro_arr[index]["pro_desc"]!),
                ),
              ),
            ),
          ]),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
          currentIndex: 0,
          selectedItemColor: primaryColor,
          selectedFontSize: 14.0,
          unselectedItemColor: Colors.grey,
          unselectedFontSize: 12.0,
          showSelectedLabels: true,
          mouseCursor: MouseCursor.defer,
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(
                icon: Icon(Icons.notifications),
                tooltip: "الاشعارات",
                label: "الاشعارات"),
            BottomNavigationBarItem(
                icon: Icon(Icons.restaurant_menu),
                tooltip: "العروض",
                label: "العروض"),
            BottomNavigationBarItem(
                icon: Icon(Icons.person), tooltip: "حسابي", label: "حسابي")
          ]),
    );
  }
}
