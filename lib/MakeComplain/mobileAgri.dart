import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:mse/Dash.dart';
import 'package:mse/applocal.dart';
import 'package:mse/closedart.dart';
import 'package:mse/config.dart';
import 'dart:ui' as ui;
import 'package:http/http.dart' as http;
import 'dart:io';
import 'dart:convert';

class MobileAgriculture extends StatefulWidget {
  const MobileAgriculture({Key? key}) : super(key: key);

  @override
  State<MobileAgriculture> createState() => _MobileAgricultureState();
}

class _MobileAgricultureState extends State<MobileAgriculture> {
  var _Complaintypevalue = 1;
  int charLength = 0;
  TextEditingController descreption = TextEditingController();
  bool _absorbing = false;

  _onChanged(String value) {
    setState(() {
      charLength = value.length;
    });
  }

  bool loaded = true;
  Future createComplian() async {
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
                children: [
                  // The loading indicator
                  CircularProgressIndicator(color: Colors.red),
                  SizedBox(
                    height: 15,
                  ),
                  // Some text
                  Text(lang == 'en' ? "Wait..." : "انتظر..."),
                ],
              ),
            ),
          );
        });
    final response = await http.post(
        Uri.parse(
            'http://mse.mahgoubsons.com/complaint_mobile_application_or_agriculturals/create_complaint_mobile_application_or_agriculturals_api'),
        headers: {
          "TRONGATETOKEN": token!,
        },
        body: json.encode(
          {
            "complaint_type": _Complaintypevalue,
            "issue_description": descreption.text,
          },
        ));
    await Future.delayed(const Duration(seconds: 1)).then((value) {
      if (response.statusCode == 200) {
        Navigator.of(context).pop();
        print("response.body  ${response.body}");
        setState(() {
          _absorbing = true;
        });
        Fluttertoast.showToast(
                msg: getLang(context, "Data Save"),
                toastLength: Toast.LENGTH_SHORT,
                gravity: ToastGravity.CENTER,
                timeInSecForIosWeb: 1,
                backgroundColor: Colors.green,
                textColor: Colors.white,
                fontSize: 16.0)
            .whenComplete(() {
          setState(() {
            _absorbing = false;
            Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (context) => Dash()),
                (route) => false);
          });
        });
      } else {
        print("response.statusCode ${response.statusCode}");
        Navigator.of(context).pop();
        setState(() {
          _absorbing = true;
        });
        Fluttertoast.showToast(
                msg: lang == 'en'
                    ? "Try again later"
                    : "نرجو المحاولة مرتا أخرى",
                toastLength: Toast.LENGTH_SHORT,
                gravity: ToastGravity.CENTER,
                timeInSecForIosWeb: 1,
                backgroundColor: Colors.black,
                textColor: Colors.white,
                fontSize: 16.0)
            .whenComplete(() {
          setState(() {
            _absorbing = false;
            Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (context) => Dash()),
                (route) => false);
          });
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: new closeDart(context).onBackPressed,
      child: Scaffold(
        appBar: AppBar(
            elevation: 0,
            backgroundColor: Colors.white,
            automaticallyImplyLeading: false,
            title: Directionality(
              //textDirection: TextDirection.LTR,
              textDirection: ui.TextDirection.ltr,
              child: Container(
                  margin: EdgeInsets.only(
                      top: SizeConfig.heightMultiplier! * 4,
                      bottom: SizeConfig.heightMultiplier! * 4),
                  width: SizeConfig.widthMultiplier! * 100,
                  height: SizeConfig.heightMultiplier! * 8,
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment
                        .center, //Center Row contents horizontally,
                    crossAxisAlignment: CrossAxisAlignment
                        .center, //Center Row contents vertically,
                    children: [
                      Flexible(
                        flex: 1,
                        fit: FlexFit.loose,
                        child: Container(
                          // color: Colors.pink,
                          width: SizeConfig.widthMultiplier! * 10,
                          alignment: Alignment.center,
                          child: IconButton(
                            onPressed: () {
                              Navigator.of(context).push(MaterialPageRoute(
                                  builder: (context) => Dash()));
                            },
                            icon: Icon(Icons.arrow_back_ios_sharp,
                                color: Colors.white,
                                size: SizeConfig.imageSizeMultiplier! * 5),
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 6,
                        child: Container(
                          // color: Colors.red,
                          width: SizeConfig.widthMultiplier! * 50,
                          alignment: Alignment.center,
                          margin: EdgeInsets.only(
                              //   top: SizeConfig.heightMultiplier! * 4,
                              left: SizeConfig.widthMultiplier!,
                              right: SizeConfig.widthMultiplier!),
                          child: Text(
                            lang == 'en'
                                ? "Complaint about Mobile Application \n or Agricultural"
                                : "شكوى على تطبيق الموبايل اوإستشارة",
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: SizeConfig.textMultiplier! * 1.4,
                                fontWeight: FontWeight.bold,
                                fontFamily: 'Arial'),
                          ),
                        ),
                      ),
                      Spacer(flex: 1),
                    ],
                  )),
            )),
        resizeToAvoidBottomInset: true,
        bottomSheet: Container(
          height: SizeConfig.heightMultiplier! * 10,
          padding: EdgeInsets.only(
              left: SizeConfig.widthMultiplier! * 2.5,
              right: SizeConfig.widthMultiplier! * 2.5),
          child: Row(
            mainAxisAlignment:
                MainAxisAlignment.center, //Center Row contents horizontally,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              InkWell(
                  child: Container(
                    height: SizeConfig.heightMultiplier! * 7,
                    width: SizeConfig.widthMultiplier! * 50,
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
                        child: Row(
                            mainAxisAlignment: MainAxisAlignment
                                .center, //Center Row contents horizontally,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                          Center(
                              child: Icon(
                            Icons.mail_outline,
                            color: Colors.red,
                            size: SizeConfig.imageSizeMultiplier! * 8,
                          )),
                          Text(
                            getLang(context, "Submit"),
                            style: TextStyle(
                                color: Colors.red,
                                fontSize: SizeConfig.textMultiplier! * 3,
                                fontWeight: FontWeight.normal,
                                fontFamily: 'Arial'),
                          ),
                        ])),
                  ),
                  onTap: () async {
                    if (descreption.text != null &&
                        descreption.text.length > 0) {
                      createComplian();
                    } else {
                      setState(() {
                        _absorbing = true;
                      });
                      Fluttertoast.showToast(
                              msg: lang == 'en'
                                  ? "Some field is empty"
                                  : "بعض الحقول فارغة",
                              toastLength: Toast.LENGTH_SHORT,
                              gravity: ToastGravity.CENTER,
                              timeInSecForIosWeb: 1,
                              backgroundColor: Colors.red,
                              textColor: Colors.white,
                              fontSize: 16.0)
                          .whenComplete(() {
                        setState(() {
                          _absorbing = false;
                        });
                      });
                    }
                  }),
              Spacer(),
              InkWell(
                child: Container(
                  height: SizeConfig.heightMultiplier! * 7,
                  width: SizeConfig.widthMultiplier! * 40,
                  //   margin:
                  //  const EdgeInsets.symmetric(horizontal: 50),
                  decoration: BoxDecoration(
                    color: Color(0xffEA2127),
                    borderRadius: BorderRadius.circular(40),
                  ),
                  child: Center(
                    child: Text(
                      getLang(context, "Home"),
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: SizeConfig.textMultiplier! * 2,
                          fontWeight: FontWeight.normal,
                          fontFamily: 'Arial'),
                    ),
                  ),
                ),
                onTap: () {
                  Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(builder: (context) => Dash()),
                      (route) => false);
                },
              ),
            ],
          ),
        ),
        body: SingleChildScrollView(
          physics: AlwaysScrollableScrollPhysics(),
          child: AbsorbPointer(
            absorbing: _absorbing,
            child: loaded
                ? Center(
                    child: Container(
                        // color: Colors.amber,
                        margin: EdgeInsets.only(
                          top: SizeConfig.heightMultiplier! * 2,
                          left: SizeConfig.widthMultiplier! * 2,
                          right: SizeConfig.widthMultiplier! * 2,
                        ),
                        width: SizeConfig.widthMultiplier! * 100,
                        height: SizeConfig.heightMultiplier! * 150,
                        child: Column(
                            mainAxisAlignment: MainAxisAlignment
                                .start, //Center Column contents vertically,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: <Widget>[
                              Row(
                                  mainAxisAlignment: MainAxisAlignment
                                      .start, //Center Row contents horizontally,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                        child: Container(
                                      alignment: lang == 'en'
                                          ? Alignment.centerLeft
                                          : Alignment.centerRight,
                                      child: Text(
                                        getLang(context,
                                            "Complaint about Mobile App or Agricultural"),
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    1.7,
                                            fontWeight: FontWeight.normal,
                                            fontFamily: 'Arial'),
                                      ),
                                    ))
                                  ]),
                              SizedBox(
                                height: SizeConfig.heightMultiplier!,
                              ),
                              Row(
                                  mainAxisAlignment: MainAxisAlignment
                                      .start, //Center Row contents horizontally,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                        child: Container(
                                            height:
                                                SizeConfig.widthMultiplier! * 8,
                                            width: SizeConfig.widthMultiplier! *
                                                40,
                                            //color: Colors.red,
                                            margin: EdgeInsets.all(2),
                                            padding: EdgeInsets.symmetric(
                                                horizontal: 4),
                                            alignment: Alignment.center,
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment
                                                  .start, //Center Row contents horizontally,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: [
                                                InkWell(
                                                    child: Container(
                                                      width: SizeConfig
                                                              .widthMultiplier! *
                                                          40,
                                                      height: SizeConfig
                                                              .heightMultiplier! *
                                                          8,
                                                      //   color: Colors.white,
                                                      margin: EdgeInsets.all(2),
                                                      padding:
                                                          EdgeInsets.symmetric(
                                                              horizontal: 4),
                                                      child: Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .start, //Center Row contents horizontally,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .center,
                                                        children: [
                                                          Align(
                                                            alignment: Alignment
                                                                .center,
                                                            child: Container(
                                                              width: SizeConfig
                                                                      .widthMultiplier! *
                                                                  3,
                                                              height: SizeConfig
                                                                      .heightMultiplier! *
                                                                  5,
                                                              child: Radio(
                                                                value: 1,
                                                                groupValue:
                                                                    _Complaintypevalue,
                                                                activeColor:
                                                                    Colors.red,
                                                                onChanged:
                                                                    (value) {
                                                                  setState(() {
                                                                    _Complaintypevalue =
                                                                        1;
                                                                  });
                                                                },
                                                              ),
                                                            ),
                                                          ),
                                                          SizedBox(
                                                              width: SizeConfig
                                                                      .widthMultiplier! *
                                                                  2),
                                                          Container(
                                                            alignment: lang ==
                                                                    'ar'
                                                                ? Alignment
                                                                    .centerRight
                                                                : Alignment
                                                                    .centerLeft,
                                                            //  alignment: Alignment
                                                            //   .centerLeft,
                                                            width: SizeConfig
                                                                    .widthMultiplier! *
                                                                20,
                                                            height: SizeConfig
                                                                    .heightMultiplier! *
                                                                5,
                                                            child: Text(
                                                              getLang(context,
                                                                  "Mobile App"),
                                                              style: TextStyle(
                                                                  color: Colors
                                                                      .black,
                                                                  fontSize:
                                                                      SizeConfig.textMultiplier! *
                                                                          1.5,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .normal,
                                                                  fontFamily:
                                                                      'Arial'),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    onTap: () {
                                                      setState(() {
                                                        _Complaintypevalue = 1;
                                                      });
                                                    }),
                                                SizedBox(
                                                  width: SizeConfig
                                                          .widthMultiplier! *
                                                      2.5,
                                                ),
                                                InkWell(
                                                    child: Container(
                                                      width: SizeConfig
                                                              .widthMultiplier! *
                                                          40,
                                                      height: SizeConfig
                                                              .heightMultiplier! *
                                                          8,
                                                      //  color: Colors.white,
                                                      margin: EdgeInsets.all(2),
                                                      padding:
                                                          EdgeInsets.symmetric(
                                                              horizontal: 4),
                                                      child: Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .start, //Center Row contents horizontally,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .center,
                                                        children: [
                                                          Container(
                                                            width: SizeConfig
                                                                    .widthMultiplier! *
                                                                3,
                                                            height: SizeConfig
                                                                    .heightMultiplier! *
                                                                5,
                                                            child: Radio(
                                                              activeColor:
                                                                  Colors.red,
                                                              value: 2,
                                                              groupValue:
                                                                  _Complaintypevalue,
                                                              onChanged:
                                                                  (value) {
                                                                setState(() {
                                                                  _Complaintypevalue =
                                                                      2;
                                                                });
                                                              },
                                                            ),
                                                          ),
                                                          SizedBox(
                                                              width: SizeConfig
                                                                      .widthMultiplier! *
                                                                  2),
                                                          Container(
                                                            alignment: lang ==
                                                                    'ar'
                                                                ? Alignment
                                                                    .centerRight
                                                                : Alignment
                                                                    .centerLeft,
                                                            width: SizeConfig
                                                                    .widthMultiplier! *
                                                                20,
                                                            height: SizeConfig
                                                                    .heightMultiplier! *
                                                                5,
                                                            child: Text(
                                                              getLang(context,
                                                                  "Agricultural"),
                                                              style: TextStyle(
                                                                  color: Colors
                                                                      .black,
                                                                  fontSize:
                                                                      SizeConfig.textMultiplier! *
                                                                          1.2,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .normal,
                                                                  fontFamily:
                                                                      'Arial'),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    onTap: () {
                                                      setState(() {
                                                        _Complaintypevalue = 2;
                                                      });
                                                    }),
                                              ],
                                            )))
                                  ]),
                              SizedBox(height: SizeConfig.heightMultiplier),
                              Container(
                                alignment: lang == 'en'
                                    ? Alignment.centerLeft
                                    : Alignment.centerRight,
                                child: Text(
                                    lang == 'en'
                                        ? "Please provide a brief description of your issue or complaint"
                                        : "يرجى تقديم وصف موجز لمشكلتك أو شكواك",
                                    style: TextStyle(
                                        fontSize:
                                            SizeConfig.textMultiplier! * 1.7)),
                              ),
                              SizedBox(height: SizeConfig.heightMultiplier),
                              SizedBox(
                                height: SizeConfig.heightMultiplier!,
                              ),
                              Row(
                                  mainAxisAlignment: MainAxisAlignment
                                      .center, //Center Row contents horizontally,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                        child: Container(
                                            margin: EdgeInsets.only(
                                              left:
                                                  SizeConfig.widthMultiplier! *
                                                      2.5,
                                              right:
                                                  SizeConfig.widthMultiplier! *
                                                      2.5,
                                            ),
                                            padding: EdgeInsets.only(
                                                bottom: SizeConfig
                                                        .heightMultiplier! *
                                                    2.5,
                                                left: SizeConfig
                                                        .widthMultiplier! *
                                                    5,
                                                right: SizeConfig
                                                        .widthMultiplier! *
                                                    5),
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius:
                                                  BorderRadius.circular(15),
                                              border: Border.all(
                                                color: Color(0xffe2e2e2),
                                              ),
                                            ),
                                            child: TextFormField(
                                                controller: descreption,
                                                maxLength: 400,
                                                onChanged: _onChanged,
                                                style: TextStyle(
                                                    fontSize: SizeConfig
                                                            .textMultiplier! *
                                                        1.5),
                                                decoration: new InputDecoration(
                                                  counterText:
                                                      '${charLength}/400',
                                                  border: InputBorder.none,
                                                  hintText: getLang(context,
                                                      "Issue or any other remarks"),
                                                  hintStyle: TextStyle(
                                                      color: Color(0xffE2e2e2),
                                                      fontSize: SizeConfig
                                                              .textMultiplier! *
                                                          2,
                                                      fontWeight:
                                                          FontWeight.normal),
                                                ),
                                                keyboardType:
                                                    TextInputType.multiline,
                                                maxLines: 4)))
                                  ]),
                            ])))
                : Center(
                    child: Container(
                        width: SizeConfig.widthMultiplier! * 100,
                        height: SizeConfig.heightMultiplier! * 50,
                        //  color: Colors.red,
                        alignment: Alignment.center,
                        child: Container(
                            child: CircularProgressIndicator(
                          valueColor: new AlwaysStoppedAnimation<Color>(
                              Colors.red), //choose your own color
                        ))),
                  ),
          ),
        ),
      ),
    );
  }
}
