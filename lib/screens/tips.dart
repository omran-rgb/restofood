import 'package:flutter/material.dart';
import 'package:restofood/account/login.dart';
import 'package:restofood/account/register.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:restofood/config.dart';

class Tips extends StatefulWidget {
  const Tips({super.key});

  @override
  State<Tips> createState() => _TipsState();
}

class _TipsState extends State<Tips> {
  final controller = PageController(viewportFraction: 0.8, keepPage: true);
  var tipsArray = [
    {
      "title": "ابحث عن المأكولات التي تحبها",
      "info": "افضل الاطعمة تجدها في التطبيق من هنا يمكنك البدء",
      "image": "assets/tip1.png"
    },
    {
      "title": "تتبع طلبيتك مباشرةً",
      "info":
          "تتبع الوجبة في الوقت الحقيقي ضمن التطبيق \nبعد قيامك بطلب الوجبة",
      "image": "assets/tip3.png"
    },
    {
      "title": "خدمة توصيل سريعة",
      "info": "مع تطبيق ريستوفود احصل على خدمة التوصيل الاسرع ضمن المدينة",
      "image": "assets/tip2.png"
    }
  ];
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    final pages = List.generate(
        3,
        (index) => Container(
              // height: (height / 5) * 2,
              decoration: BoxDecoration(
                color: Color.fromARGB(218, 255, 251, 2).withOpacity(0.2),
                borderRadius: BorderRadius.circular(16),
              ),
              margin: EdgeInsets.all(10.0),
              padding: EdgeInsets.all(10.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    tipsArray[index]['image']!,
                  ),
                  Text(
                    tipsArray[index]['title']!,
                    style: TextStyle(
                      color: primaryColor,
                      fontSize: 20.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(
                    height: 15.0,
                  ),
                  Text(
                    tipsArray[index]['info']!,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.orangeAccent,
                    ),
                    textAlign: TextAlign.center,
                  )
                ],
              ),
            ));
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: GestureDetector.new(
                    onTap: () {
                      Navigator.of(context).push(
                          MaterialPageRoute(builder: (context) => Login()));
                    },
                    child: Text(
                      "تسجيل الدخول",
                      style: TextStyle(color: Colors.orange[800]),
                    ),
                  ),
                )
              ],
            ),
            SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                    height: 16.0,
                  ),
                  SizedBox(
                    height: (height / 5) * 2.5,
                    child: PageView.builder(
                      controller: controller,
                      itemCount: pages.length,
                      itemBuilder: (_, index) {
                        return pages[index % pages.length];
                      },
                    ),
                  ),
                  SizedBox(
                    height: 20.0,
                  ),
                  SmoothPageIndicator(
                    controller: controller,
                    count: pages.length,
                    effect: const WormEffect(
                      dotHeight: 10,
                      dotWidth: 10,
                      dotColor: Color.fromARGB(255, 248, 213, 12),
                      activeDotColor: const Color(0xfffd8839),
                      type: WormType.normal,
                    ),
                  )
                ],
              ),
            ),
            SizedBox(
              height: 25.0,
            ),
            MaterialButton(
              onPressed: () {
                Navigator.of(context)
                    .push(MaterialPageRoute(builder: (context) => Register()));
              },
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15.0),
                  color: primaryColor,
                ),
                alignment: Alignment.center,
                width: MediaQuery.of(context).size.width,
                margin: EdgeInsets.all(8.0),
                padding: EdgeInsets.all(10.0),
                child: const Text(
                  "إنشاء حساب",
                  style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 17.0),
                ),
              ),
            ),
            MaterialButton(
              onPressed: () {},
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15.0),
                  color: Colors.grey.shade300,
                ),
                alignment: Alignment.center,
                width: MediaQuery.of(context).size.width,
                margin: EdgeInsets.all(8.0),
                padding: EdgeInsets.all(10.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                        height: 25,
                        width: 40,
                        child: Image.asset(
                          "assets/icons/facbook_ico.png",
                          width: 15.0,
                          height: 15.0,
                        )),
                    const Text(
                      "متابعة عبر فيسبوك",
                      style: TextStyle(
                          color: Colors.black54,
                          fontWeight: FontWeight.bold,
                          fontSize: 17.0),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
