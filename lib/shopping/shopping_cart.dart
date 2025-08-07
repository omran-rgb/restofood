import 'package:flutter/material.dart';
import 'package:restofood/config.dart';

class ShoppingCart extends StatefulWidget {
  const ShoppingCart({super.key});

  @override
  State<ShoppingCart> createState() => _ShoppingCartState();
}

class _ShoppingCartState extends State<ShoppingCart> {
  void _showSheetMessage(context) {
    showModalBottomSheet(
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(25.0),
                topRight: Radius.circular(25.0))),
        context: context,
        builder: (BuildContext bc) {
          return ListView(
            children: <Widget>[
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                      margin: const EdgeInsets.only(top: 30.0, bottom: 30.0),
                      child: Icon(Icons.done, size: 55.0, color: primaryColor)),
                  Text(
                    "شكرا لطلبك",
                    style: TextStyle(
                        color: primaryColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 25.0),
                  ),
                  const Text(
                    "يمكنك تتبع الطلبية من خلال الضغط\n على الزر في الاسفل",
                    style: TextStyle(color: Colors.grey, fontSize: 16.0),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 50.0),
                    child: Container(
                      margin: const EdgeInsets.all(15.0),
                      width: MediaQuery.of(context).size.width,
                      decoration: BoxDecoration(
                        color: primaryColor,
                        borderRadius: BorderRadius.circular(15.0),
                      ),
                      child: MaterialButton(
                          child: const Text("تابع الطلبية",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 20.0,
                                color: Colors.white,
                              )),
                          onPressed: () {}),
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.all(15.0),
                    width: MediaQuery.of(context).size.width,
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(15.0),
                    ),
                    child: MaterialButton(
                        child: const Text("الانتقال الى المأكولات",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 16.0,
                              color: Colors.grey,
                            )),
                        onPressed: () {}),
                  ),
                ],
              )
            ],
          );
        });
  }

  Widget HeaderBuilder() {
    return Container(
      // padding: EdgeInsets.all(.0),
      margin: EdgeInsets.only(right: 25.0, top: 7),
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
    );
  }

  Widget BottomScaffold() {
    return SizedBox(
      height: 210.0,
      child: Column(
        children: [
          Card(
            child: Container(
              padding: const EdgeInsets.all(5.0),
              child: const Column(
                children: [
                  Row(
                    children: [
                      Text("اجمالي المبلغ"),
                      Expanded(child: Text("")),
                      Text("55")
                    ],
                  ),
                  Divider(
                    color: Colors.black,
                  ),
                  Row(
                    children: [
                      Text("دلفري"),
                      Expanded(child: Text("")),
                      Text("0")
                    ],
                  ),
                  Divider(
                    color: Colors.black,
                  ),
                  Row(
                    children: [
                      Text("الاجمالي الكلي"),
                      Expanded(child: Text("")),
                      Text('100')
                    ],
                  )
                ],
              ),
            ),
          ),
          Container(
            margin: const EdgeInsets.only(bottom: 5.0),
            alignment: Alignment.center,
            height: 40.0,
            decoration: BoxDecoration(
                color: primaryColor, borderRadius: BorderRadius.circular(40)),
            child: GestureDetector(
              onTap: () {},
              child: const Text(
                "اضافة الى السلة",
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
          ),
          Container(
            alignment: Alignment.center,
            height: 40.0,
            decoration: BoxDecoration(
                color: primaryColor, borderRadius: BorderRadius.circular(40)),
            child: GestureDetector(
              onTap: () {
                _showSheetMessage(context);
              },
              child: const Text(
                "تأكيد الطلبية",
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
          ),
        ],
      ),
    );
  }

  var mypro = [
    {
      "pro_id": "1",
      "pro_name": "مشاوي",
      "pro_price": "100",
      "pro_image": "assets/category/cat3.png",
      "pro_qty": "3",
    },
    {
      "pro_id": "1",
      "pro_name": "مشاوي",
      "pro_price": "100",
      "pro_image": "assets/category/cat3.png",
      "pro_qty": "3",
    },
    {
      "pro_id": "1",
      "pro_name": "مشاوي",
      "pro_price": "100",
      "pro_image": "assets/category/cat3.png",
      "pro_qty": "3",
    },
    {
      "pro_id": "1",
      "pro_name": "مشاوي",
      "pro_price": "100",
      "pro_image": "assets/category/cat3.png",
      "pro_qty": "3",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SafeArea(
          child: Directionality(
        textDirection: TextDirection.rtl,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HeaderBuilder(),
            Expanded(
              child: ListView.builder(
                  itemCount: mypro.length,
                  itemBuilder: (context, index) => (SingleProducts(
                      pro_id: mypro[index]["pro_id"]!,
                      pro_name: mypro[index]["pro_name"]!,
                      pro_price: mypro[index]["pro_price"]!,
                      pro_qty: mypro[index]["pro_qty"]!,
                      pro_image: mypro[index]["pro_image"]!))),
            )
          ],
        ),
      )),
      bottomNavigationBar: BottomScaffold(),
    );
  }
}

class SingleProducts extends StatelessWidget {
  final String pro_id;
  final String pro_name;
  final String pro_price;
  final String pro_qty;
  final String pro_image;
  const SingleProducts(
      {super.key,
      required this.pro_id,
      required this.pro_name,
      required this.pro_price,
      required this.pro_qty,
      required this.pro_image});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: [
          Container(
            alignment: Alignment.topRight,
            child: GestureDetector(
                onTap: () {},
                child: Icon(
                  Icons.cancel,
                  color: primaryColor,
                )),
          ),
          Container(
            child: ListTile(
                title: Text(
                  pro_name,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(pro_price),
                leading: Container(
                  width: 50.0,
                  height: 50.0,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: DecorationImage(
                        fit: BoxFit.cover, image: AssetImage(pro_image)),
                  ),
                ),
                trailing: Container(
                  width: 70,
                  child: Row(
                    children: [
                      Container(
                        width: 25.0,
                        height: 25.0,
                        // padding: EdgeInsets.only(right: .0),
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
                            icon: const Icon(
                              size: 10.0,
                              Icons.add,
                              color: Colors.white,
                            )),
                      ),
                      Container(
                        padding: const EdgeInsets.all(4.0),
                        decoration: const BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.horizontal(
                                right: Radius.circular(20.0),
                                left: Radius.circular(20.0))),
                        child: Text(
                          pro_qty,
                          style: TextStyle(
                              fontSize: 15.0,
                              color: primaryColor,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                      Container(
                          width: 25.0,
                          height: 25.0,
                          //  padding: EdgeInsets.all(6.0),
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
                              width: 10.0,
                              height: 10.0,
                              image: AssetImage("assets/icons/minus.png"),
                            ),
                          ))
                    ],
                  ),
                )),
          ),
        ],
      ),
    );
  }
}
