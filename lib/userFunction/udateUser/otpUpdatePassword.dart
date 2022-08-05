import 'dart:io';
import 'dart:io';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mse/Dash.dart';
import 'package:mse/MSG/errorMsg.dart';
import 'package:mse/applocal.dart';
import 'package:mse/closedart.dart';
import 'package:mse/config.dart';
import 'package:mse/main.dart';
import 'package:mse/userFunction/forgetPassWord/resetPassword.dart';
import 'dart:async';

class OtpUpdateRequest extends StatefulWidget {
  String SmsKey;
  final String Mobile;
  OtpUpdateRequest({required this.Mobile, required this.SmsKey});

  @override
  State<OtpUpdateRequest> createState() => _OtpUpdateRequestState();
}

class _OtpUpdateRequestState extends State<OtpUpdateRequest> {
  //////===============snake bar
  bool _absorbing = false;
  Timer? timer;
  bool resendOtp = false;
  int count = 0;
  int secoundTimeOtp = 0;
  String? lang;
  TextEditingController OTP = TextEditingController();
  SnackBar snackBar = SnackBar(
    content: Text('Enter valid OTP number'),
  );
  Future<String> fetchUser() async {
    final response = await http.post(
        Uri.parse('http://mse.mahgoubsons.com/accounts/submit_sms_code_api'),
        body: json.encode(
          {"send_token": widget.SmsKey, "sms_code": OTP.text},
        ));
    print("response.statusCode ${response.statusCode}");
    if (response.statusCode == 200) {
      print("response.body key is ${response.body}");
      Navigator.of(context).push(MaterialPageRoute(
          builder: (context) => ResetPassword(
                trongateKey: response.body.toString(),
              )));

      return response.body;
    } else {
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
      return 'Failed';
    }
  }

  Future<String> fetchUser2() async {
    final response1 = await http.post(
        Uri.parse(
            'http://mse.mahgoubsons.com/accounts/submit_mobile_number_api'),
        body: json.encode(
          {"mobile_number": widget.Mobile},
        ));
    print(response1.statusCode);
    if (response1.statusCode == 200) {
      return response1.body;
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text("Faild in create OTP contact customer service",
              style: TextStyle(fontSize: SizeConfig.textMultiplier))));
      return 'false';
    }
  }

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
    return WillPopScope(
        onWillPop: new closeDart(context).onBackPressed,
        child: Scaffold(
            resizeToAvoidBottomInset: true,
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
                                Padding(
                                  padding: EdgeInsets.only(
                                      left: lang == "en"
                                          ? SizeConfig.widthMultiplier!
                                          : 0,
                                      right: lang == "ar"
                                          ? SizeConfig.widthMultiplier!
                                          : 0),
                                  child: Align(
                                    alignment: lang == 'en'
                                        ? Alignment.centerLeft
                                        : Alignment.centerRight,
                                    child: Text(
                                      getLang(context, "Enter OTP Code"),
                                      style: TextStyle(
                                          fontFamily: "Arial",
                                          fontSize:
                                              SizeConfig.textMultiplier! * 1.5,
                                          color: Color(0xff707071)),
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  height: SizeConfig.heightMultiplier! * 1.5,
                                ),
                                Container(
                                  // alignment: Alignment.centerLeft,
                                  height: SizeConfig.heightMultiplier! * 8,
                                  width: SizeConfig.widthMultiplier! * 90,
                                  padding: EdgeInsets.only(
                                      left: SizeConfig.widthMultiplier! * 3,
                                      right: SizeConfig.widthMultiplier! * 3),
                                  decoration: BoxDecoration(
                                    //  color: Colors.red,
                                    border: Border.all(
                                        color: Color(
                                            0xffD5D3D3), // set border color
                                        width: 1.5), // set border width
                                    borderRadius: const BorderRadius.all(
                                        Radius.circular(
                                            10.0)), // set rounded corner radius
                                  ),
                                  child: TextFormField(
                                    // textDirection: TextDirection.ltr,
                                    // key: formFieldKey,
                                    readOnly: count > 3 ? true : false,
                                    controller: OTP,
                                    //   textAlignVertical: TextAlignVertical.center,
                                    keyboardType: TextInputType.number,
                                    inputFormatters: <TextInputFormatter>[
                                      LengthLimitingTextInputFormatter(6),
                                      FilteringTextInputFormatter.digitsOnly
                                    ], // Only numbers can be entered
                                    textAlign: lang == 'ar'
                                        ? TextAlign.right
                                        : TextAlign.left,
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: SizeConfig.textMultiplier! * 2,
                                    ),
                                    decoration: InputDecoration(
                                      contentPadding: EdgeInsets.zero,
                                      errorStyle: TextStyle(height: 0),
                                      hintStyle: TextStyle(
                                        color: Color(0xff707070),
                                        fontSize:
                                            SizeConfig.textMultiplier! * 1.5,
                                        fontFamily: "Arial",
                                        fontWeight: FontWeight.normal,
                                      ),
                                      border: InputBorder.none,
                                    ),

                                    onSaved: (value) {
                                      OTP.text = value!;
                                    },
                                  ), //BoxDecoration
                                ),
                                SizedBox(
                                  height: SizeConfig.heightMultiplier! * 2.5,
                                ),
                                Row(
                                    mainAxisAlignment: MainAxisAlignment
                                        .center, //Center Row contents horizontally,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      InkWell(
                                        child: Container(
                                          height:
                                              SizeConfig.heightMultiplier! * 7,
                                          width:
                                              SizeConfig.widthMultiplier! * 30,
                                          //   margin:
                                          //  const EdgeInsets.symmetric(horizontal: 50),
                                          decoration: BoxDecoration(
                                            color: count >= 3
                                                ? Colors.grey
                                                : Color(0xffEA2127),
                                            borderRadius:
                                                BorderRadius.circular(40),
                                          ),
                                          child: Center(
                                            child: Text(
                                              "${getLang(context, "Submit")}",
                                              style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: SizeConfig
                                                          .textMultiplier! *
                                                      2,
                                                  fontWeight: FontWeight.normal,
                                                  fontFamily: 'Arial'),
                                            ),
                                          ),
                                        ),
                                        onTap: () {
                                          if (OTP.text.isNotEmpty &&
                                              OTP.text.length == 6) {
                                            print(
                                                "count ${count} secondTimeotp ${secoundTimeOtp}");
                                            if (secoundTimeOtp < 5) {
                                              if (count >= 2) {
                                                ScaffoldMessenger.of(context)
                                                    .showSnackBar(SnackBar(
                                                        backgroundColor:
                                                            Colors.red,
                                                        content: Text(
                                                            "You have exceeded the limit",
                                                            style: TextStyle(
                                                                fontSize: SizeConfig
                                                                        .textMultiplier! *
                                                                    2))));
                                                Timer? countdownTimer;
                                                Duration myDuration =
                                                    Duration(seconds: 30);

                                                void setCountDown() {
                                                  final reduceSecondsBy = 1;
                                                  setState(() {
                                                    final seconds =
                                                        myDuration.inSeconds -
                                                            reduceSecondsBy;
                                                    print("second ${seconds}");
                                                    if (seconds <= 0) {
                                                      countdownTimer!.cancel();
                                                      OTP.clear();
                                                      setState(() {
                                                        count = 0;
                                                        fetchUser2()
                                                            .then((value) {
                                                          print(
                                                              "second try ${value}");
                                                          if (value !=
                                                              'false') {
                                                            setState(() {
                                                              widget.SmsKey =
                                                                  value;
                                                            });

                                                            // fetchUser();
                                                          }
                                                        });
                                                      });
                                                    } else {
                                                      myDuration = Duration(
                                                          seconds: seconds);
                                                      OTP.text =
                                                          "${myDuration.inSeconds} seconds";
                                                    }
                                                  });
                                                }

                                                countdownTimer = Timer.periodic(
                                                    Duration(seconds: 1),
                                                    (_) => setCountDown());
                                              } else {
                                                fetchUser();
                                              }
                                            } else {
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(SnackBar(
                                                content: Text(
                                                    "You will not able to change your password"),
                                                backgroundColor: Colors.red,
                                              ));
                                              Navigator.of(context)
                                                  .pushAndRemoveUntil(
                                                      MaterialPageRoute(
                                                          builder: (context) =>
                                                              Dash()),
                                                      (route) => false);
                                            }
                                            setState(() {
                                              count = count + 1;
                                              secoundTimeOtp =
                                                  secoundTimeOtp + 1;
                                            });
                                          } else {
                                            setState(() {
                                              _absorbing = true;
                                            });
                                            ErroMsg(context)
                                                .snackBarWithCallback(
                                                    'Enter valid OTP number',
                                                    () {
                                              setState(() {
                                                _absorbing = false;
                                              });
                                            });
                                          }
                                        },
                                      ),
                                      SizedBox(
                                        width: SizeConfig.widthMultiplier!,
                                      ),
                                      InkWell(
                                        child: Container(
                                          height:
                                              SizeConfig.heightMultiplier! * 7,
                                          width:
                                              SizeConfig.widthMultiplier! * 30,
                                          //   margin:
                                          //  const EdgeInsets.symmetric(horizontal: 50),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius:
                                                BorderRadius.circular(40),
                                            border: Border.all(
                                              color: Color(0xffEA2127),
                                            ),
                                          ),
                                          child: Center(
                                              child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .center, //Center Row contents horizontally,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: [
                                                Text(
                                                  "Home",
                                                  style: TextStyle(
                                                      color: Colors.red,
                                                      fontSize: SizeConfig
                                                              .textMultiplier! *
                                                          2,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                      fontFamily: 'Arial'),
                                                ),
                                              ])),
                                        ),
                                        onTap: () {
                                          Navigator.of(context)
                                              .pushAndRemoveUntil(
                                                  MaterialPageRoute(
                                                      builder: (context) =>
                                                          Dash()),
                                                  (route) => false);
                                        },
                                      ),
                                    ])
                              ])))
                    ]))));
  }
}
