import 'package:flutter/material.dart';
import 'package:restofood/account/login.dart';
import 'package:restofood/config.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        // ignore: avoid_unnecessary_containers
        child: Container(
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
                        "لننشئ حسابك \nالجديد",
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
                        decoration: InputDecoration(
                          fillColor: Colors.black,
                          hintText: "الاسم الكامل",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20.0),
                          ),
                          hintStyle: const TextStyle(
                            fontSize: 13.0,
                            color: Colors.grey,
                          ),
                          hintFadeDuration: const Duration(microseconds: 300),
                        ),
                        validator: (String? value) {
                          if (value!.isEmpty) {
                            return " الرجاء ادخال اسم صالح";
                          }
                        },
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.all(10.0),
                      padding: const EdgeInsets.only(left: 20.0, right: 20.0),
                      child: TextFormField(
                        decoration: InputDecoration(
                          hintText: "البريد الالكتروني",
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20.0)),
                          hintStyle: const TextStyle(
                            fontSize: 13.0,
                            color: Colors.grey,
                          ),
                          hintFadeDuration: Duration(microseconds: 300),
                        ),
                        validator: (String? value) {
                          if (value!.isEmpty ||
                              !value.contains('.') ||
                              !value.contains('@')) {
                            return "الرجاء ادخال بريد الكتروني صالح";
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
                          hintText: "كلمة المرور",
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20.0)),
                          hintStyle: const TextStyle(
                            fontSize: 13.0,
                            color: Colors.grey,
                          ),
                          hintFadeDuration: const Duration(microseconds: 300),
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
                        keyboardType: const TextInputType.numberWithOptions(),
                        decoration: InputDecoration(
                          hintText: "رقم الهاتف",
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20.0)),
                          hintStyle: const TextStyle(
                            fontSize: 13.0,
                            color: Colors.grey,
                          ),
                          hintFadeDuration: const Duration(microseconds: 300),
                        ),
                        validator: (value) => 'الرجاء ادخال رقم الهاتف',
                      ),
                    ),
                    MaterialButton(
                      onPressed: () {},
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
                          "تسجيل الدخول",
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 17.0),
                        ),
                      ),
                    ),
                    const Center(
                      child: Text(
                        "عند قيامك بالنقر على زر تسجيل الدخول \nفانت توافق على معاييرنا وقوانيننا",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            fontSize: 11.0,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey),
                      ),
                    )
                  ]),
                ),
              )),
              // ignore: avoid_unnecessary_containers
              Container(
                child: GestureDetector(
                  onTap: () {
                    Navigator.of(context)
                        .push(MaterialPageRoute(builder: (context) => Login()));
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'سجّل الدخول',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15.0,
                            color: primaryColor,
                          ),
                        ),
                        const SizedBox(
                          width: 10.0,
                        ),
                        const Text(
                          "!ألديك حساب بالفعل ",
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15.0,
                              color: Colors.grey,
                              fontStyle: FontStyle.italic),
                        ),
                      ],
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
