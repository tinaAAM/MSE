import 'dart:io';
import 'dart:io';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mse/Dash.dart';
import 'package:mse/applocal.dart';
import 'package:mse/closedart.dart';
import 'package:mse/config.dart';
import 'package:mse/main.dart';
import 'package:mse/userFunction/forgetPassWord/otp.dart';

class MobileConfirm extends StatefulWidget {
  const MobileConfirm({Key? key}) : super(key: key);

  @override
  State<MobileConfirm> createState() => _MobileConfirmState();
}

class _MobileConfirmState extends State<MobileConfirm> {
  String? lang;
  TextEditingController mobile = TextEditingController();
  bool mobile1 = true;
  SnackBar snackBar = SnackBar(
    content: Text('Enter valid mobile number'),
  );

  @override
  void initState() {
    super.initState();
    // getUser();
    setState(() {
      lang = mySharedPreferences!.getString('lang');
      //  arabicLanguage = lang == 'ar' ? true : false;
      print("in first step${lang}");
      // mobile.text = "249918032245";
    });
  }

  Widget build(BuildContext context) {
    Future<String> fetchUser(String userMobile) async {
      final response = await http.post(
          Uri.parse(
              'http://mse.mahgoubsons.com/accounts/submit_mobile_number_api'),
          body: json.encode(
            {"mobile_number": userMobile},
          ));
      print(response.statusCode);
      if (response.statusCode == 200) {
        print("response.body ${response.body}");
        Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(
                builder: (context) => OtpRequest(
                      SmsKey: response.body.toString(),
                      mobileNumber: mobile.text,
                    )),
            (route) => false);

        return response.body;
      } else {
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
        return 'Failed';
      }
    }

    return Scaffold(
        resizeToAvoidBottomInset: true,
        body: WillPopScope(
            onWillPop: new closeDart(context).onBackPressed,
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
                                  getLang(context, "Enter your mobile number"),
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
                                    color:
                                        Color(0xffD5D3D3), // set border color
                                    width: 1.5), // set border width
                                borderRadius: const BorderRadius.all(
                                    Radius.circular(
                                        10.0)), // set rounded corner radius
                              ),
                              child: TextFormField(
                                // textDirection: TextDirection.ltr,
                                // key: formFieldKey,
                                validator: (value) {
                                  print(
                                      "validator ${mobile.text.toString().startsWith('249')}");
                                  if (value!.isEmpty) {
                                    setState(() {
                                      mobile1 = false;
                                    });
                                    return '';
                                  } else if (!mobile.text
                                      .toString()
                                      .startsWith('249')) {
                                    setState(() {
                                      mobile1 = false;
                                    });
                                    print("done");
                                    return '';
                                  } else {
                                    setState(() {
                                      mobile1 = true;
                                    });
                                  }
                                  return null;
                                },

                                controller: mobile,
                                //   textAlignVertical: TextAlignVertical.center,
                                keyboardType: TextInputType.number,
                                inputFormatters: <TextInputFormatter>[
                                  LengthLimitingTextInputFormatter(12),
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
                                    fontSize: SizeConfig.textMultiplier! * 1.5,
                                    fontFamily: "Arial",
                                    fontWeight: FontWeight.normal,
                                  ),
                                  border: InputBorder.none,
                                  hintText: "249",
                                ),

                                onSaved: (value) {
                                  mobile.text = value!;
                                },
                              ), //BoxDecoration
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
                                        fontSize:
                                            SizeConfig.textMultiplier! * 2,
                                        fontWeight: FontWeight.normal,
                                        fontFamily: 'Arial'),
                                  ),
                                ),
                              ),
                              onTap: () {
                                if (mobile.text.isNotEmpty &&
                                    mobile.text.startsWith("249") &&
                                    mobile.text.length == 12) {
                                  fetchUser(mobile.text);
                                } else {
                                  ScaffoldMessenger.of(context)
                                      .showSnackBar(snackBar);
                                }
                              },
                            ),
                          ])))
                ])));
  }
}
