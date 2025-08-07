import 'package:flutter/material.dart';
import 'package:restofood/account/forgetpassword.dart';
import 'package:restofood/config.dart';
import 'package:restofood/home/home.dart';

class ChangePassword extends StatefulWidget {
  const ChangePassword({super.key});

  @override
  State<ChangePassword> createState() => _ChangePasswordState();
}

class _ChangePasswordState extends State<ChangePassword> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.arrow_back_ios_new)),
            Expanded(
                child: Directionality(
              textDirection: TextDirection.rtl,
              child: Form(
                child: ListView(children: [
                  Container(
                    padding: const EdgeInsets.all(8.0),
                    margin: const EdgeInsets.all(8.0),
                    child: Text(
                      "تغيير كلمة المرور",
                      textAlign: TextAlign.start,
                      style: TextStyle(
                        fontSize: 20.0,
                        fontWeight: FontWeight.bold,
                        color: primaryColor,
                      ),
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.all(10.0),
                    padding: const EdgeInsets.only(left: 20.0, right: 20.0),
                    child: TextFormField(
                      obscureText: true,
                      decoration: InputDecoration(
                        hintText: "كلمة المرور الحالية",
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20.0)),
                        hintStyle: const TextStyle(
                          fontSize: 13.0,
                          color: Colors.grey,
                        ),
                        hintFadeDuration:const Duration(microseconds: 300),
                      ),
                      validator: (String? value) {
                        if (value!.isEmpty || value.length < 6) {
                          return " الرجاء ادخال كلمة المرور صالحة";
                        }
                      },
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.all(10.0),
                    padding: const EdgeInsets.only(left: 20.0, right: 20.0),
                    child: TextFormField(
                      obscureText: true,
                      decoration: InputDecoration(
                        hintText: " كلمة المرور الجديدة",
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20.0)),
                        hintStyle: const TextStyle(
                          fontSize: 13.0,
                          color: Colors.grey,
                        ),
                        hintFadeDuration: Duration(microseconds: 300),
                      ),
                      validator: (String? value) {
                        if (value!.isEmpty || value.length < 6) {
                          return " الرجاء ادخال كلمة المرور صالحة";
                        }
                      },
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.all(10.0),
                    padding: const EdgeInsets.only(left: 20.0, right: 20.0),
                    child: TextFormField(
                      obscureText: true,
                      decoration: InputDecoration(
                        hintText: "تأكيد كلمة المرور",
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20.0)),
                        hintStyle: const TextStyle(
                          fontSize: 13.0,
                          color: Colors.grey,
                        ),
                        hintFadeDuration: Duration(microseconds: 300),
                      ),
                      validator: (String? value) {
                        if (value!.isEmpty || value.length < 6) {
                          return " الرجاء ادخال كلمة المرور صالحة";
                        }
                      },
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.symmetric(
                        vertical: 8.0, horizontal: 15.0),
                    child: GestureDetector(
                      onTap: () {
                        Navigator.of(context).push(MaterialPageRoute(
                            builder: (context) => const Forgetpassword()));
                      },
                      child: const Text(
                        "هل نسيت كلمة المرور؟",
                        style: TextStyle(
                          color: Colors.black26,
                          fontWeight: FontWeight.bold,
                          fontSize: 13.0,
                        ),
                      ),
                    ),
                  ),
                  MaterialButton(
                    onPressed: () {
                      isSignup = true;
                      Navigator.of(context).push(
                          MaterialPageRoute(builder: (context) => const Home()));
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
                        "حفظ",
                        style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 17.0),
                      ),
                    ),
                  ),
                ]),
              ),
            )),
          ],
        ),
      ),
    );
  }
}
