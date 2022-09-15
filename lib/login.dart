import 'dart:io';
import 'dart:io';
import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:mse/Dash.dart';
import 'package:mse/MSG/errorMsg.dart';
import 'package:mse/classe/user.dart';
import 'package:mse/closedart.dart';
import 'package:mse/forgetPassword.dart';
import 'package:mse/main.dart';
import 'package:mse/userFunction/newUser/regis.dart';
import 'package:mse/userFunction/forgetPassWord/MobileConfirm.dart';

import 'package:toggle_switch/toggle_switch.dart';

import 'package:mse/config.dart';

import 'applocal.dart';

class Login extends StatefulWidget {
  const Login({Key? key}) : super(key: key);

  @override
  _LoginState createState() => _LoginState();
}

class _LoginState extends State<Login> {
  //////===============snake bar
  bool _absorbing = false;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  TextEditingController mobileController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  String user = "admin";
  String password = "admin";

  //String? lang;
  bool? arabicLanguage;
  // AppLocale? appLocale;
  // password field
  bool _passwordVisible = false;
  late User userLogin;
  //void Function () close;
  Future<String> fetchUser(String userMobile, String userPass) async {
    showDialog(
        // The user CANNOT close this dialog  by pressing outsite it
        barrierDismissible: false,
        context: context,
        builder: (_) {
          return Dialog(
            // The background color
            backgroundColor: Colors.white,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  // The loading indicator
                  CircularProgressIndicator(color: Colors.red),
                  SizedBox(
                    height: 15,
                  ),
                  // Some text
                  Text('Loading...')
                ],
              ),
            ),
          );
        });
    final response = await http.post(
        Uri.parse('http://mse.mahgoubsons.com/accounts/submit_login_api'),
        body: json.encode(
          {"mobile_number": userMobile, "password": userPass},
        ));
    print(response.statusCode);
    // Fluttertoast.showToast(
    //     msg:
    //         "response.statusCode${response.statusCode}  response.statusCode ${response.body}",
    //     toastLength: Toast.LENGTH_LONG,
    //     gravity: ToastGravity.CENTER,
    //     timeInSecForIosWeb: 1,
    //     backgroundColor: Colors.red,
    //     textColor: Colors.white,
    //     fontSize: 16.0);

    await Future.delayed(const Duration(seconds: 1)).then((value) {
      if (response.statusCode == 200) {
        //active
        print("response.body ${jsonDecode(response.body)}");
        setState(() {
          var values = jsonDecode(response.body);
          if (values != null) {
            Map<String, dynamic> map = values;
            userLogin = User.fromJson(map);
            // Fluttertoast.showToast(
            //     msg:
            //         "userLogin = User.fromJson(map);${userLogin.active}  userLogin ${userLogin.account_type_id}",
            //     toastLength: Toast.LENGTH_LONG,
            //     gravity: ToastGravity.CENTER,
            //     timeInSecForIosWeb: 1,
            //     backgroundColor: Colors.red,
            //     textColor: Colors.white,
            //     fontSize: 16.0);
          }
        });
        //  var values = json.decode(response.body);

        print(" values ${response.body}");

        return response.body;
      } else {
        setState(() {
          _absorbing = true;
        });
        ErroMsg(context).snackBarWithCallback('Incorrect User name or Password',
            () {
          setState(() {
            _absorbing = false;
          });
        });

        return 'Failed';
      }
    });

    return response.body;
  }

  @override
  void initState() {
    super.initState();
    // getUser();
    setState(() {
      // lang = mySharedPreferences!.getString('lang');
      arabicLanguage = lang == 'ar' ? true : false;
      print("in first step${lang}");
      // print(fetchUser().then((value) => print(value)));
      // mobileController.text = "249918032245";
      // passwordController.text = "123456a";
    });
  }

  Widget build(BuildContext context) {
    return WillPopScope(
        onWillPop: new closeDart(context).onBackPressed,
        child: Scaffold(
            resizeToAvoidBottomInset: true,
            key: _scaffoldKey,
            body: AbsorbPointer(
                absorbing: _absorbing,
                child: CustomScrollView(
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
                            Container(
                              height: SizeConfig.heightMultiplier! * 8,
                              width: SizeConfig.widthMultiplier! * 90,
                              padding: EdgeInsets.only(
                                  left: SizeConfig.widthMultiplier! * 3,
                                  right: SizeConfig.widthMultiplier! * 3),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                border: Border.all(
                                    color:
                                        Color(0xffD5D3D3), // set border color
                                    width: 1.5), // set border width
                                borderRadius: const BorderRadius.all(
                                    Radius.circular(
                                        10.0)), // set rounded corner radius
                              ),
                              child: TextField(
                                keyboardType: TextInputType.number,
                                inputFormatters: <TextInputFormatter>[
                                  LengthLimitingTextInputFormatter(12),
                                  FilteringTextInputFormatter.digitsOnly
                                ],
                                textAlignVertical: TextAlignVertical.center,
                                textAlign: lang == 'ar'
                                    ? TextAlign.right
                                    : TextAlign.left,
                                controller: mobileController,
                                style: TextStyle(
                                  color: Color(0xffC1C1C1),
                                  fontSize: SizeConfig.textMultiplier! * 2,
                                ),
                                decoration: InputDecoration(
                                  hintStyle: TextStyle(
                                      color: Color(0xffC1C1C1),
                                      fontSize: SizeConfig.textMultiplier! * 2,
                                      fontFamily: "Arial"),
                                  border: InputBorder.none,
                                  hintText:
                                      "${getLang(context, "Mobile Number")}",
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
                                    color:
                                        Color(0xffD5D3D3), // set border color
                                    width: 1.5), // set border width
                                borderRadius: const BorderRadius.all(
                                    Radius.circular(
                                        10.0)), // set rounded corner radius
                              ),
                              child: TextField(
                                textAlignVertical: TextAlignVertical.center,
                                textAlign: lang == 'ar'
                                    ? TextAlign.right
                                    : TextAlign.left,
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
                                        size: SizeConfig.imageSizeMultiplier! *
                                            5),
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
                                  hintText: "${getLang(context, "Password")}",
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
                                    "${getLang(context, "Login")}",
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize:
                                            SizeConfig.textMultiplier! * 2,
                                        fontWeight: FontWeight.normal,
                                        fontFamily: 'Arial'),
                                  ),
                                ),
                              ),
                              onTap: () {
                                // Fluttertoast.showToast(
                                //     msg:
                                //         "name${mobileController.text}   passwordController.text ${passwordController.text}",
                                //     toastLength: Toast.LENGTH_LONG,
                                //     gravity: ToastGravity.CENTER,
                                //     timeInSecForIosWeb: 1,
                                //     backgroundColor: Colors.red,
                                //     textColor: Colors.white,
                                //     fontSize: 16.0);
                                print("name${mobileController.text}");
                                if (mobileController.text.isNotEmpty &&
                                    passwordController.text.isNotEmpty) {
                                  fetchUser(mobileController.text,
                                          passwordController.text)
                                      .then((value) async {
                                    Navigator.of(context).pop();
                                    // Fluttertoast.showToast(
                                    //     msg:
                                    //         "(userLogin.active == 1${userLogin.active}  ",
                                    //     toastLength: Toast.LENGTH_LONG,
                                    //     gravity: ToastGravity.CENTER,
                                    //     timeInSecForIosWeb: 1,
                                    //     backgroundColor: Colors.red,
                                    //     textColor: Colors.white,
                                    //     fontSize: 16.0);
                                    if(userLogin.is_deleted == 1){
                                      ErroMsg(context).snackBarWithCallback(
                                          lang == 'en'
                                              ? 'Account Deleted'
                                              : 'تم حذف الحساب', () {
                                        setState(() {
                                          _absorbing = false;
                                        });
                                      });
                                    }else if (userLogin.active == 1) {
                                      print("value of token ${value}");
                                      if (value.isEmpty || value == 'Failed') {
                                      } else {
                                        setState(() {
                                          _absorbing = false;
                                          print(
                                              "value of token ${userLogin.trongatetoken}");
                                          mySharedPreferences?.setBool(
                                              'login', true);
                                          mySharedPreferences?.setString(
                                              "user", userLogin.first_name);
                                          mySharedPreferences?.setString(
                                              "id", userLogin.id);
                                          mySharedPreferences?.setString(
                                              'token', userLogin.trongatetoken);
                                          token = userLogin.trongatetoken;
                                        });

                                        // Fluttertoast.showToast(
                                        //     msg:
                                        //         'http://mse.mahgoubsons.com/api/get/store_orders',
                                        //     toastLength: Toast.LENGTH_LONG,
                                        //     gravity: ToastGravity.CENTER,
                                        //     timeInSecForIosWeb: 1,
                                        //     backgroundColor: Colors.red,
                                        //     textColor: Colors.white,
                                        //     fontSize: 16.0);
                                        final response = await http.get(
                                          Uri.parse(
                                              'http://mse.mahgoubsons.com/api/get/store_orders'),
                                          // Send authorization headers to the backend.
                                          headers: {
                                            "TRONGATETOKEN":
                                                userLogin.trongatetoken,
                                          },
                                        ).then((http.Response e) {
                                          print(
                                              "http.Response e ${e.statusCode}");
                                          // Fluttertoast.showToast(
                                          //     msg:
                                          //         "http://mse.mahgoubsons.com/api/get/store_orders.Response e order ${e.statusCode} ${e.body}",
                                          //     toastLength: Toast.LENGTH_LONG,
                                          //     gravity: ToastGravity.CENTER,
                                          //     timeInSecForIosWeb: 1,
                                          //     backgroundColor: Colors.red,
                                          //     textColor: Colors.white,
                                          //     fontSize: 16.0);
                                          if (e.statusCode == 200) {
                                            print(
                                                "response.body in order${userLogin.trongatetoken}======== ${e.body.toString()}");
                                            var values = json.decode(e.body);
                                            // print("am here ${values.toString()}");
                                            if (values.length > 0) {
                                              for (int i = 0;
                                                  i < values.length;
                                                  i++) {
                                                if (values[i] != null) {
                                                  print("value[i] ${value[i]}");
                                                }
                                              }
                                            }
                                          } else {
                                            print("falied ${e.body}");
                                          }
                                        });

                                        /*   final response = await http.get(
                                    Uri.parse(
                                        'http://mse.mahgoubsons.com/accounts/test'),
                                    // Send authorization headers to the backend.
                                    headers: {
                                      "trongatetoken": value.toString(),
                                      "http_trongatetoken": "rrrrr",
                                      "TRONGATETOKEN": value.toString(),
                                      "HTTP_TRONGATETOKEN": "http"
                                    },
                                  ).then((http.Response e) {
                                    if (e.statusCode == 200) {
                                      print("response.body in login ${e.body}");
                                    } else {
                                      print("falied");
                                    }
                                  });*/
                                        userLoginDash = userLogin;
                                        Navigator.of(context)
                                            .pushAndRemoveUntil(
                                                MaterialPageRoute(
                                                    builder: (context) =>
                                                        Dash()),
                                                (route) => false);
                                      }
                                    } else {
                                      setState(() {
                                        _absorbing = true;
                                      });
                                      ErroMsg(context).snackBarWithCallback(
                                          lang == 'en'
                                              ? 'The user inactive'
                                              : 'لقد تم إغلاق الحساب', () {
                                        setState(() {
                                          _absorbing = false;
                                        });
                                      });
                                    }
                                  });
                                } else {
                                  setState(() {
                                    _absorbing = true;
                                  });
                                  ErroMsg(context).snackBarWithCallback(
                                      lang == 'en'
                                          ? 'Incorrect User name or Password'
                                          : "تأكد من إسم المستخدم أو الرقم السري",
                                      () {
                                    setState(() {
                                      _absorbing = false;
                                    });
                                  });
                                  /*  ScaffoldMessenger.of(context)
                                  .showSnackBar(SnackBar(
                                    content:
                                        Text('Incorrect User name or Password'),
                                    action: SnackBarAction(
                                      label: 'Dissmiss',
                                      textColor: Colors.white,
                                      onPressed: () {
                                        ScaffoldMessenger.of(context)
                                            .hideCurrentSnackBar();
                                      },
                                    ),
                                    backgroundColor: Colors.red,
                                  ))
                                  ;*/
                                }
                                if (user == mobileController.text &&
                                    password == passwordController.text) {
                                  setState(() {
                                    mySharedPreferences?.setBool('login', true);
                                    mySharedPreferences?.setString(
                                        "user", "admin");
                                  });

                                  Navigator.of(context).pushAndRemoveUntil(
                                      MaterialPageRoute(
                                          builder: (context) => Dash()),
                                      (route) => false);
                                }
                              },
                            ),
                            SizedBox(
                              height: SizeConfig.heightMultiplier! * 2,
                            ),
                            InkWell(
                              child: Container(
                                height: SizeConfig.heightMultiplier! * 7,
                                width: SizeConfig.widthMultiplier! * 90,
                                //   margin:
                                //  const EdgeInsets.symmetric(horizontal: 50),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(40),
                                  border: Border.all(
                                    color: Color(0xffEA2127),
                                  ),
                                ),
                                child: Center(
                                  child: Text(
                                    "${getLang(context, "Register")}",
                                    style: TextStyle(
                                        color: Colors.red,
                                        fontSize:
                                            SizeConfig.textMultiplier! * 2,
                                        fontWeight: FontWeight.normal,
                                        fontFamily: 'Arial'),
                                  ),
                                ),
                              ),
                              onTap: () {
                                Navigator.of(context).pushAndRemoveUntil(
                                    MaterialPageRoute(
                                        builder: (context) => Register()),
                                    (route) => false);
                              },
                            ),
                            SizedBox(
                              height: SizeConfig.heightMultiplier! * 3,
                            ),
                            InkWell(
                              child: Text(
                                "${getLang(context, "Forgot Password?")}",
                                style: TextStyle(
                                    color: Colors.black,
                                    fontFamily: "Arial",
                                    fontSize: SizeConfig.textMultiplier! * 1.5),
                              ),
                              onTap: () {
                                Navigator.of(context).push(MaterialPageRoute(
                                    builder: (context) => MobileConfirm()));
                              },
                            ),
                            SizedBox(
                              height: SizeConfig.heightMultiplier! * 2,
                            ),
                            ToggleSwitch(
                              minWidth: SizeConfig.widthMultiplier! * 12,
                              minHeight: SizeConfig.heightMultiplier! * 3.5,
                              cornerRadius: 20.0,
                              textDirectionRTL: false,
                              activeBgColors: [
                                [Colors.red[800]!],
                                [Colors.red[800]!]
                              ],
                              // changeOnTap: false,
                              borderColor: const [Color(0xffEA2127)],
                              borderWidth: 1,
                              activeFgColor: Colors.white,
                              inactiveBgColor: Colors.white,
                              inactiveFgColor: Colors.black,
                              initialLabelIndex: arabicLanguage! ? 1 : 0,
                              totalSwitches: 2,
                              labels: ['Eng', 'عربي'],
                              fontSize: SizeConfig.textMultiplier!,
                              radiusStyle: true,
                              onToggle: (index) {
                                arabicLanguage = index == 0 ? false : true;

                                _changeLanguage(arabicLanguage! ? 'ar' : 'en');
                              },
                            ),
                            SizedBox(
                              height: SizeConfig.heightMultiplier! * 2,
                            ),
                            InkWell(
                              child: Text(
                                "${getLang(context, "In Agriculture We Trust!")}",
                                style: TextStyle(
                                    color: Color(0xffEA2127),
                                    fontFamily: "Arial",
                                    fontSize: SizeConfig.textMultiplier! * 1.5),
                              ),
                            ),
                          ]),
                        )),
                  ],
                ))));
  }

  void _changeLanguage(String language) {
    compute(sleep, Duration(microseconds: 0)).then((_) {
      setState(() {
        arabicLanguage = language == 'ar' ? true : false;
        Locale _locale = Locale(language);
        MyApp.setLocale(context, _locale);

        // appLocale = AppLocale(Locale(language));
        mySharedPreferences?.setString('lang', arabicLanguage! ? 'ar' : 'en');
        lang = mySharedPreferences?.getString('lang');

        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => Login()),
          (Route<dynamic> route) => false,
        );
      });
    });
  }
}
