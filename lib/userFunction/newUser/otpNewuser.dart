import 'dart:async';
import 'dart:io';
import 'dart:io';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mse/Dash.dart';
import 'package:mse/MSG/errorMsg.dart';
import 'package:mse/UnionRegistration.dart';
import 'package:mse/applocal.dart';
import 'package:mse/closedart.dart';
import 'package:mse/config.dart';
import 'package:mse/corporateRegister.dart';
import 'package:mse/distributorRegistration.dart';
import 'package:mse/farmerRegistration.dart';
import 'package:mse/govermentRegistration.dart';
import 'package:mse/main.dart';
import 'package:mse/ngoRegistration.dart';
import 'package:mse/userFunction/forgetPassWord/resetPassword.dart';

class OtpRequestNewUser extends StatefulWidget {
  String SmsKey;
  final String userName;
  final String accountType;
  final String firstName;
  final String secondName;
  final String thirdName;
  final String mobileNumber;
  final String address;
  final String password;
  final String password_repeat;
  OtpRequestNewUser({
    Key? key,
    required this.SmsKey,
    required this.userName,
    required this.accountType,
    required this.firstName,
    required this.secondName,
    required this.thirdName,
    required this.mobileNumber,
    required this.address,
    required this.password,
    required this.password_repeat,
  }) : super(key: key);

  @override
  State<OtpRequestNewUser> createState() => _OtpRequeNewUserstState();
}

class _OtpRequeNewUserstState extends State<OtpRequestNewUser> {
  String? lang;
  TextEditingController OTP = TextEditingController();
  //////===============snake bar
  bool _absorbing = false;

  ///==============otp send and resend
  // String? SmsKey;
  int count = 0;
  int secoundTimeOtp = 0;
  /*SnackBar snackBar = SnackBar(
    content: Text('Enter valid OTP number'),
  );*/
  Future<String> fetchUser() async {
    print("accoynt type ${widget.accountType}");
    final response = await http.post(
        Uri.parse('http://mse.mahgoubsons.com/accounts/submit_sms_code_api'),
        body: json.encode(
          {"send_token": widget.SmsKey, "sms_code": OTP.text},
        ));
    print("response.statusCode ${response.statusCode}");
    if (response.statusCode == 200) {
      setState(() {
        mySharedPreferences?.setBool('login', true);
        mySharedPreferences?.setString("user", widget.userName);
        //  mySharedPreferences?.setString("id", userLogin.id);
        mySharedPreferences?.setString('token', response.body);
        if (widget.accountType == "1") {
          Navigator.of(context).push(MaterialPageRoute(
              builder: (context) => FarmerRegistration(
                    name1: widget.firstName,
                    name2: widget.secondName,
                    name3: widget.thirdName,
                    mobile: widget.mobileNumber,
                    address: widget.address,
                    password_repeat: widget.password_repeat,
                    password: widget.password,
                  )));
        } else if (widget.accountType == "2") {
          Navigator.of(context).push(MaterialPageRoute(
              builder: (context) => UnionReg(
                    name1: widget.firstName,
                    name2: widget.secondName,
                    name3: widget.thirdName,
                    mobile: widget.mobileNumber,
                    address: widget.address,
                  )));
        } else if (widget.accountType == "3") {
          Navigator.of(context).push(MaterialPageRoute(
              builder: (context) => CorporateRegister(
                    name1: widget.firstName,
                    name2: widget.secondName,
                    name3: widget.thirdName,
                    mobile: widget.mobileNumber,
                    address: widget.address,
                  )));
        } else if (widget.accountType == "4") {
          //   print(selectedValue!.contains("NGO"));
          Navigator.of(context).push(MaterialPageRoute(
              builder: (context) => NGORegistration(
                    name1: widget.firstName,
                    name2: widget.secondName,
                    name3: widget.thirdName,
                    mobile: widget.mobileNumber,
                    address: widget.address,
                  )));
        } else if (widget.accountType == "5") {
          Navigator.of(context).push(MaterialPageRoute(
              builder: (context) => govermentRegistration(
                    name1: widget.firstName,
                    name2: widget.secondName,
                    name3: widget.thirdName,
                    mobile: widget.mobileNumber,
                    address: widget.address,
                  )));
        } else if (widget.accountType == "6") {
          Navigator.of(context).push(MaterialPageRoute(
              builder: (context) => distributorRegistration(
                    name1: widget.firstName,
                    name2: widget.secondName,
                    name3: widget.thirdName,
                    mobile: widget.mobileNumber,
                    address: widget.address,
                  )));
        } else {
          Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (context) => Dash()),
              (route) => false);
        }
      });

      return response.body;
    } else {
      setState(() {
        _absorbing = true;
      });
      ErroMsg(context).snackBarWithCallback('Enter valid OTP number', () {
        setState(() {
          _absorbing = false;
        });
      });
      return 'Failed';
    }
  }

  Future<String> fetchUser2() async {
    final response1 = await http.post(
        Uri.parse(
            'http://mse.mahgoubsons.com/accounts/submit_mobile_number_api'),
        body: json.encode(
          {"mobile_number": widget.mobileNumber},
        ));
    print(response1.statusCode);
    if (response1.statusCode == 200) {
      print("fetch user 2 ${response1.body}");
      return response1.body;
    } else {
      setState(() {
        _absorbing = true;
      });
      ErroMsg(context).snackBarWithCallback(
          'Faild in create OTP contact customer service', () {
        setState(() {
          _absorbing = false;
        });
      });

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
                                                "secoundTimeOtp ${secoundTimeOtp} count ${count}");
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
                                                          _absorbing = false;
                                                        });
                                                      });
                                                    } else {
                                                      setState(() {
                                                        _absorbing = true;
                                                        myDuration = Duration(
                                                            seconds: seconds);
                                                        OTP.text =
                                                            "${myDuration.inSeconds} seconds";
                                                      });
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
                                              setState(() {
                                                _absorbing = true;
                                              });
                                              ErroMsg(context).snackBarWithCallback(
                                                  'You will not able to register',
                                                  () {
                                                setState(() {
                                                  _absorbing = false;
                                                  Navigator.of(context)
                                                      .pushAndRemoveUntil(
                                                          MaterialPageRoute(
                                                              builder:
                                                                  (context) =>
                                                                      Dash()),
                                                          (route) => false);
                                                });
                                              });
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
                                              SizeConfig.widthMultiplier! * 40,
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
                                                  getLang(context, "Home"),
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
