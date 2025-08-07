import 'package:flutter/material.dart';
import 'package:restofood/config.dart';
import 'package:timeline_tile/timeline_tile.dart';

class Traking extends StatefulWidget {
  const Traking({super.key});

  @override
  State<Traking> createState() => _TrakingState();
}

class _TrakingState extends State<Traking> {
  Widget getTimeLine() {
    double heightCon = 80.0;
    return Container(
      color: Colors.grey[50],
      margin: const EdgeInsets.only(top: 10.0, bottom: 80.0),
      child: Column(
        children: [
          SizedBox(
              height: heightCon,
              child: TimelineTile(
                lineXY: 0.2,
                indicatorStyle: const IndicatorStyle(height: 1.0),
                alignment: TimelineAlign.manual,
                endChild: Container(
                  padding: const EdgeInsets.all(10.0),
                  child: Row(
                    children: [
                      const Text(
                        "تأكيد الطلبية",
                        style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 16.0),
                      ),
                      Icon(
                        Icons.restaurant,
                        color: primaryColor,
                      )
                    ],
                  ),
                ),
              )),
          SizedBox(
              height: heightCon,
              child: TimelineTile(
                lineXY: 0.2,
                indicatorStyle: const IndicatorStyle(height: 1.0),
                alignment: TimelineAlign.manual,
                endChild: Container(
                  padding: const EdgeInsets.all(10.0),
                  child: Row(
                    children: [
                      const Text(
                        "تجهيز الطلبية",
                        style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 16.0),
                      ),
                      Icon(
                        Icons.restaurant,
                        color: primaryColor,
                      )
                    ],
                  ),
                ),
              )),
          SizedBox(
              height: heightCon,
              child: TimelineTile(
                lineXY: 0.2,
                indicatorStyle: IndicatorStyle(height: 1.0),
                alignment: TimelineAlign.manual,
                endChild: Container(
                  padding: const EdgeInsets.all(10.0),
                  child: Row(
                    children: [
                      const Text(
                        "تم تجهيز الطلبية في المطعم",
                        style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 16.0),
                      ),
                      Icon(
                        Icons.restaurant,
                        color: primaryColor,
                      )
                    ],
                  ),
                ),
              )),
          SizedBox(
              height: heightCon,
              child: TimelineTile(
                lineXY: 0.2,
                indicatorStyle: const IndicatorStyle(height: 1.0),
                alignment: TimelineAlign.manual,
                endChild: Container(
                  padding: const EdgeInsets.all(10.0),
                  child: Row(
                    children: [
                      const Text(
                        "الدليفري استلم الطلبية",
                        style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 16.0),
                      ),
                      new Icon(
                        Icons.restaurant,
                        color: primaryColor,
                      )
                    ],
                  ),
                ),
              )),
          SizedBox(
              height: heightCon,
              child: TimelineTile(
                lineXY: 0.2,
                indicatorStyle: IndicatorStyle(height: 1.0),
                alignment: TimelineAlign.manual,
                endChild: Container(
                  padding: EdgeInsets.all(10.0),
                  child: Row(
                    children: <Widget>[
                      const Text(
                        "الدليفري قريب من المكان",
                        style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 16.0),
                      ),
                      Icon(
                        Icons.restaurant,
                        color: primaryColor,
                      )
                    ],
                  ),
                ),
              ))
        ],
      ),
    );
  }

  Widget getInfoDelivery() {
    return Container(
      child: ListTile(
        title: const Text(
          "الاسم",
        ),
        subtitle: const Text(
          "وائل الاحمد",
          style: TextStyle(
              fontWeight: FontWeight.bold, fontSize: 18.0, color: Colors.black),
        ),
        leading: Container(
          width: 75.0,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5.0),
              image: const DecorationImage(
                  fit: BoxFit.cover,
                  image: AssetImage("assets/products/pro3.jpg"))),
        ),
        trailing: Container(
          width: 50.0,
          child: Column(
            children: <Widget>[
              Row(
                children: <Widget>[
                  Icon(
                    Icons.star_border,
                    color: primaryColor,
                  ),
                  Text(
                    "4.0",
                    style: TextStyle(color: primaryColor),
                  ),
                ],
              ),
              const Text(
                "14444",
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "تتبع الطلبية",
        ),
        actions: <Widget>[
          InkWell(
              onTap: () {},
              child: Row(
                children: <Widget>[
                  Text(
                    "محادثة",
                    style: TextStyle(color: primaryColor, fontSize: 16.0),
                  ),
                  new Icon(
                    Icons.chat,
                    color: primaryColor,
                  ),
                ],
              ))
        ],
      ),
      body: ListView(
        children: <Widget>[
          const Padding(padding: EdgeInsets.only(top: 30.0)),
          const Text(
            "الوقت المقدر لاستلام الطلبية",
            style: TextStyle(fontSize: 25.0, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          Text("05:30:00",
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: 25.0,
                  fontWeight: FontWeight.bold,
                  color: primaryColor)),
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: Divider(
              color: Colors.grey[200],
            ),
          ),
          getInfoDelivery(),
          getTimeLine(),
        ],
      ),
      bottomNavigationBar: MaterialButton(
        onPressed: () {},
        child: Container(
          padding: EdgeInsets.all(5.0),
          width: MediaQuery.of(context).size.width,
          decoration: BoxDecoration(
              color: Colors.grey[200], borderRadius: BorderRadius.circular(10)),
          child: const Text(
            "الغاء الطلبية",
            style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
