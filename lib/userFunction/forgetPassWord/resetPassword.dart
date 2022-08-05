import 'dart:io';
import 'dart:io';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:mse/Dash.dart';
import 'package:mse/applocal.dart';
import 'package:mse/config.dart';
import 'package:mse/login.dart';
import 'package:mse/main.dart';

class ResetPassword extends StatefulWidget {
  final String trongateKey;
  const ResetPassword({Key? key, required this.trongateKey}) : super(key: key);

  @override
  State<ResetPassword> createState() => _ResetPasswordState();
}

class _ResetPasswordState extends State<ResetPassword> {
  String? lang;
  bool _passwordVisible = false;
  bool _passwordVisible1 = false;
  var msg = "error";
  TextEditingController passwordController = TextEditingController();
  TextEditingController passwordController1 = TextEditingController();
  RegExp regex = RegExp(r'^(?=.*?[a-z])(?=.*?[0-9])');
  SnackBar snackBar = SnackBar(
    content: Text("error"),
  );
  @override
  void initState() {
    super.initState();
    // getUser();
    setState(() {
      lang = mySharedPreferences!.getString('lang');
      //  arabicLanguage = lang == 'ar' ? true : false;
      print("in first step${lang}");
    });
  }

  Widget build(BuildContext context) {
    return Scaffold(
        resizeToAvoidBottomInset: true,
        body: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: <Widget>[
              SliverToBoxAdapter(
                  child: Container(
                color: Colors.white,
                height: SizeConfig.heightMultiplier! * 45,
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Image.asset(
                        "assets/MSE.png",
                        height: SizeConfig.imageSizeMultiplier! * 30,
                      ),
                    ],
                  ),
                ),
              )),
              SliverFillRemaining(
                  hasScrollBody: false,
                  fillOverscroll: false,
                  child: Container(
                      padding: EdgeInsets.only(
                        top: SizeConfig.heightMultiplier! * 1.5,
                        left: SizeConfig.widthMultiplier! * 8,
                        right: SizeConfig.widthMultiplier! * 8,
                      ),
                      color: Colors.white,
                      //  height: SizeConfig.heightMultiplier! * 10,
                      child: Column(children: <Widget>[
                        SizedBox(
                          height: SizeConfig.heightMultiplier! * 2,
                        ),
                        Container(
                          height: SizeConfig.heightMultiplier! * 8,
                          width: SizeConfig.widthMultiplier! * 90,
                          padding: EdgeInsets.only(
                            left: SizeConfig.widthMultiplier! * 3,
                            right: SizeConfig.widthMultiplier! * 3,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(
                                color: Color(0xffD5D3D3), // set border color
                                width: 1.5), // set border width
                            borderRadius: const BorderRadius.all(
                                Radius.circular(
                                    10.0)), // set rounded corner radius
                          ),
                          child: TextField(
                            textAlignVertical: TextAlignVertical.center,
                            textAlign:
                                lang == 'ar' ? TextAlign.right : TextAlign.left,
                            controller: passwordController,
                            obscureText: !_passwordVisible,
                            style: TextStyle(
                                color: Color(0xffC1C1C1),
                                fontSize: SizeConfig.textMultiplier! * 2),
                            decoration: InputDecoration(
                              suffixIcon: IconButton(
                                //  padding: const EdgeInsets.only(bottom: 30),
                                icon: Icon(
                                    _passwordVisible
                                        ? Icons.visibility_outlined
                                        : Icons.visibility_off_outlined,
                                    color: const Color(0xff868686),
                                    size: SizeConfig.imageSizeMultiplier! * 5),
                                onPressed: () {
                                  setState(() {
                                    _passwordVisible = !_passwordVisible;
                                  });
                                },
                              ),
                              border: InputBorder.none,
                              hintStyle: TextStyle(
                                  color: Color(0xffC1C1C1),
                                  fontSize: SizeConfig.textMultiplier! * 2,
                                  fontFamily: "Arial"),
                              hintText: "${getLang(context, "New Password")}",
                            ),
                          ),
                        ),
                        SizedBox(
                          height: SizeConfig.heightMultiplier! * 2,
                        ),
                        Container(
                          height: SizeConfig.heightMultiplier! * 8,
                          width: SizeConfig.widthMultiplier! * 90,
                          padding: EdgeInsets.only(
                            left: SizeConfig.widthMultiplier! * 3,
                            right: SizeConfig.widthMultiplier! * 3,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(
                                color: Color(0xffD5D3D3), // set border color
                                width: 1.5), // set border width
                            borderRadius: const BorderRadius.all(
                                Radius.circular(
                                    10.0)), // set rounded corner radius
                          ),
                          child: TextField(
                            textAlignVertical: TextAlignVertical.center,
                            textAlign:
                                lang == 'ar' ? TextAlign.right : TextAlign.left,
                            controller: passwordController1,
                            obscureText: !_passwordVisible1,
                            style: TextStyle(
                                color: Color(0xffC1C1C1),
                                fontSize: SizeConfig.textMultiplier! * 2),
                            decoration: InputDecoration(
                              suffixIcon: IconButton(
                                //  padding: const EdgeInsets.only(bottom: 30),
                                icon: Icon(
                                    _passwordVisible1
                                        ? Icons.visibility_outlined
                                        : Icons.visibility_off_outlined,
                                    color: const Color(0xff868686),
                                    size: SizeConfig.imageSizeMultiplier! * 5),
                                onPressed: () {
                                  setState(() {
                                    _passwordVisible1 = !_passwordVisible1;
                                  });
                                },
                              ),
                              border: InputBorder.none,
                              hintStyle: TextStyle(
                                  color: Color(0xffC1C1C1),
                                  fontSize: SizeConfig.textMultiplier! * 2,
                                  fontFamily: "Arial"),
                              hintText:
                                  "${getLang(context, "Re-enter New Password")}",
                            ),
                          ),
                        ),
                        SizedBox(
                          height: SizeConfig.heightMultiplier! * 2.5,
                        ),
                        InkWell(
                            child: Container(
                              height: SizeConfig.heightMultiplier! * 7,
                              width: SizeConfig.widthMultiplier! * 90,
                              //   margin:
                              //  const EdgeInsets.symmetric(horizontal: 50),
                              decoration: BoxDecoration(
                                color: Color(0xffEA2127),
                                borderRadius: BorderRadius.circular(40),
                              ),
                              child: Center(
                                child: Text(
                                  "${getLang(context, "Submit")}",
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: SizeConfig.textMultiplier! * 2,
                                      fontWeight: FontWeight.normal,
                                      fontFamily: 'Arial'),
                                ),
                              ),
                            ),
                            onTap: () async {
                              print("am here");
                              if (passwordController.text !=
                                  passwordController1.text) {
                                ScaffoldMessenger.of(context)
                                    .showSnackBar(SnackBar(
                                  content: Text('Miss match the pasword'),
                                  backgroundColor: Colors.red,
                                ));
                              } else {
                                if (passwordController.text.length < 5) {
                                  ScaffoldMessenger.of(context)
                                      .showSnackBar(SnackBar(
                                    content: Text(
                                        'the length of password must be 5 at lest '),
                                    backgroundColor: Colors.red,
                                  ));
                                } else {
                                  if (!regex
                                      .hasMatch(passwordController.text)) {
                                    ScaffoldMessenger.of(context)
                                        .showSnackBar(SnackBar(
                                      content: Text(
                                          'must contain chatacter and number'),
                                      backgroundColor: Colors.red,
                                    ));
                                  } else {
                                    final response = await http
                                        .post(
                                      Uri.parse(
                                          'http://mse.mahgoubsons.com/accounts/submit_update_account_api'),
                                      // Send authorization headers to the backend.
                                      headers: {
                                        "TRONGATETOKEN":
                                            widget.trongateKey.toString(),
                                      },
                                      body: json.encode({
                                        "password": passwordController.text
                                      }),
                                    )
                                        .then((http.Response e) {
                                      if (e.statusCode == 200) {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(SnackBar(
                                          content:
                                              Text('Validated Successfully'),
                                          backgroundColor: Colors.green,
                                        ));

                                        setState(() {
                                          mySharedPreferences
                                              ?.setString(
                                                  "token", widget.trongateKey)
                                              .then((value) =>
                                                  Navigator.of(context).push(
                                                      MaterialPageRoute(
                                                          builder: (context) =>
                                                              Login())));
                                        });
                                        print(
                                            "response.body in login ${e.body}");
                                      } else {
                                        print("falied");
                                      }
                                    });
                                  }
                                }
                              }
                            }),
                      ])))
            ]));
  }
}
