import 'package:flutter/material.dart';
import 'package:restofood/account/changepassword.dart';
import 'package:restofood/account/myProfile.dart';
import 'package:restofood/config.dart';
import 'package:restofood/favorite/favorite.dart';
import 'package:restofood/order/traking.dart';
import 'package:restofood/screens/category_a.dart';

class Mydrawer extends StatefulWidget {
  const Mydrawer({super.key});

  @override
  State<Mydrawer> createState() => _MydrawerState();
}

class _MydrawerState extends State<Mydrawer> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).copyWith(dividerColor: Colors.transparent);
    return Drawer(
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: ListView(
          children: [
            UserAccountsDrawerHeader(
              accountName: const Text(
                'Omar',
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 20.0,
                    fontWeight: FontWeight.bold),
              ),
              accountEmail: const Text(
                "omar@jmail.com",
                style: TextStyle(color: Colors.grey),
              ),
              currentAccountPicture: GestureDetector(
                child: CircleAvatar(
                  backgroundColor: primaryColor,
                  child: Icon(
                    Icons.person,
                    color: Colors.white,
                  ),
                ),
              ),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(20.0),
              ),
            ),
            Container(
              padding: EdgeInsets.only(left: 10.0, right: 10.0),
              child: Column(
                children: [
                  InkWell(
                    onTap: () {},
                    child: ListTile(
                      title: Text("الصفحة الرئيسية"),
                      leading: Icon(
                        Icons.home,
                        color: primaryColor,
                      ),
                      trailing: const Icon(
                        Icons.arrow_forward_ios,
                        color: Colors.black,
                        size: 18.0,
                      ),
                    ),
                  ),
                  const Divider(
                    color: Colors.black12,
                  ),
                ],
              ),
            ),

            Container(
              padding: EdgeInsets.only(left: 10.0, right: 10.0),
              child: Column(
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) => CategoryA()));
                    },
                    child: ListTile(
                      title: Text("قائمة المأكولات"),
                      leading: Icon(
                        Icons.food_bank_outlined,
                        color: primaryColor,
                      ),
                      trailing: const Icon(
                        Icons.arrow_forward_ios,
                        color: Colors.black,
                        size: 18.0,
                      ),
                    ),
                  ),
                  const Divider(
                    color: Colors.black12,
                  ),
                ],
              ),
            ),

            //==============================start child account

            Theme(
              data: theme,
              child: ExpansionTile(
                title: Text("حسابي"),
                leading: Padding(
                  padding: const EdgeInsets.only(right: 11.0),
                  child: Icon(
                    Icons.person,
                    color: primaryColor,
                  ),
                ),
                children: [
                  Container(
                    padding: EdgeInsets.only(left: 10.0, right: 10.0),
                    child: Column(
                      children: [
                        InkWell(
                          onTap: () {
                            Navigator.pop(context);
                            Navigator.of(context).push(MaterialPageRoute(
                                builder: (context) => MyProfile()));
                          },
                          child: ListTile(
                            title: const Text(
                              "تغيير الاعدادت الشخصية",
                              style: TextStyle(fontSize: 12),
                            ),
                            leading: Icon(
                              size: 17.0,
                              Icons.settings,
                              color: primaryColor,
                            ),
                            trailing: const Icon(
                              Icons.arrow_forward_ios,
                              color: Colors.black,
                              size: 18.0,
                            ),
                          ),
                        ),
                        const Divider(
                          color: Colors.black12,
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.only(left: 10.0, right: 10.0),
                    child: Column(
                      children: [
                        InkWell(
                          onTap: () {
                            Navigator.pop(context);
                            Navigator.of(context).push(MaterialPageRoute(
                                builder: (context) => ChangePassword()));
                          },
                          child: ListTile(
                            title: Text(
                              "تغيير كلمة المرور",
                              style: TextStyle(fontSize: 12),
                            ),
                            leading: Icon(
                              size: 17.0,
                              Icons.lock_open,
                              color: primaryColor,
                            ),
                            trailing: const Icon(
                              Icons.arrow_forward_ios,
                              color: Colors.black,
                              size: 18.0,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.only(left: 10.0, right: 10.0),
              child: const Divider(
                color: Colors.black12,
              ),
            ),

            //==============================end child account
            Container(
              padding: EdgeInsets.only(left: 10.0, right: 10.0),
              child: Column(
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) => Favorite()));
                    },
                    child: ListTile(
                      title: Text("المفضلة"),
                      leading: Icon(
                        Icons.favorite,
                        color: primaryColor,
                      ),
                      trailing: const Icon(
                        Icons.arrow_forward_ios,
                        color: Colors.black,
                        size: 18.0,
                      ),
                    ),
                  ),
                  const Divider(
                    color: Colors.black12,
                  ),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.only(left: 10.0, right: 10.0),
              child: Column(
                children: [
                  InkWell(
                    onTap: () {},
                    child: ListTile(
                      title: Text("طلباتي"),
                      leading: Icon(
                        Icons.history,
                        color: primaryColor,
                      ),
                      trailing: const Icon(
                        Icons.arrow_forward_ios,
                        color: Colors.black,
                        size: 18.0,
                      ),
                    ),
                  ),
                  const Divider(
                    color: Colors.black12,
                  ),
                ],
              ),
            ),

            Container(
              padding: EdgeInsets.only(left: 10.0, right: 10.0),
              child: Column(
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) => Traking()));
                    },
                    child: ListTile(
                      title: Text("تتبع الطلبية"),
                      leading: Icon(
                        Icons.delivery_dining,
                        color: primaryColor,
                      ),
                      trailing: const Icon(
                        Icons.arrow_forward_ios,
                        color: Colors.black,
                        size: 18.0,
                      ),
                    ),
                  ),
                  const Divider(
                    color: Colors.black12,
                  ),
                ],
              ),
            ),

            Container(
              padding: EdgeInsets.only(left: 10.0, right: 10.0),
              child: Column(
                children: [
                  InkWell(
                    onTap: () {},
                    child: ListTile(
                      title: Text("درج الوصفات"),
                      leading: Icon(
                        Icons.restaurant,
                        color: primaryColor,
                      ),
                      trailing: const Icon(
                        Icons.arrow_forward_ios,
                        color: Colors.black,
                        size: 18.0,
                      ),
                    ),
                  ),
                  const Divider(
                    color: Colors.black12,
                  ),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.only(left: 10.0, right: 10.0),
              child: Column(
                children: [
                  InkWell(
                    onTap: () {},
                    child: ListTile(
                      title: Text("تواصل معنا"),
                      leading: Icon(
                        Icons.phone,
                        color: primaryColor,
                      ),
                      trailing: const Icon(
                        Icons.arrow_forward_ios,
                        color: Colors.black,
                        size: 18.0,
                      ),
                    ),
                  ),
                  const Divider(
                    color: Colors.black12,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
