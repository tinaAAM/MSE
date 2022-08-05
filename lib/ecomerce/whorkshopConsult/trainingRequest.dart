import 'dart:convert';

import 'dart:ui' as ui;
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' as rootBundle;
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';
import 'package:mse/Dash.dart';
import 'package:mse/applocal.dart';
import 'package:mse/classe/TrainRequets.dart';
import 'package:mse/closedart.dart';
import 'package:mse/config.dart';
import 'package:mse/ecomerce/whorkshopConsult/workshopMenu.dart';
import 'package:mse/lookupTable/Gender.dart';
import 'package:mse/main.dart';
import 'package:http/http.dart' as http;

import 'dart:convert';

class trainingForm extends StatefulWidget {
  const trainingForm({Key? key}) : super(key: key);

  @override
  State<trainingForm> createState() => _trainingFormState();
}

class _trainingFormState extends State<trainingForm> {
  bool _absorbing = false;
  final _formKey = GlobalKey<FormState>();
  AutovalidateMode mode = AutovalidateMode.disabled;
  TextEditingController name1 = TextEditingController();

  TextEditingController mobile = TextEditingController();
  //datetext
  TextEditingController datetext = TextEditingController();
  String? selectedValue;
  var _Traintypevalue = 1;
  // Map<String, dynamic>? genderMap ;
  List<String> genders = [];

  var lang;
  DateTime selectedDate = DateTime.now();
  TextEditingController _Datecontroller = TextEditingController();
  var dateFormat = DateFormat('yyyy-MM-dd');
  List<trainRequest> request = [];

  Future createRequest() async {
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
    //http://mse.mahgoubsons.com/api/get/faqs
    print("birthday ${genders.indexOf(selectedValue!)}");
    final response = await http.post(
        Uri.parse(
            'http://mse.mahgoubsons.com/workshop_training_requests/create_workshop_training_requests_api'),
        headers: {
          "TRONGATETOKEN": token!,
        },
        body: json.encode(
          {
            "training_type": _Traintypevalue,
            "training_fullname": name1.text,
            "gender": genders.indexOf(selectedValue!) + 1,
            "alternative_mobile_number": mobile.text,
            "birthday": datetext.text,
          },
        ));
    await Future.delayed(const Duration(seconds: 1)).then((value) {
      Navigator.of(context).pop();
      if (response.statusCode == 200) {
        print(" train.length ${response.statusCode}boady ${response.body}");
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

  bool loaded = false;
  @override
  void initState() {
    setState(() {
      lang = mySharedPreferences!.getString('lang');
      //  arabicLanguage = lang == 'ar' ? true : false;
      genders = [
        lang == 'en' ? "Male" : "ذكر",
        lang == "en" ? "Female" : "أنثى"
      ];
      print("in first step${lang}");
    });
    print(lang);
    super.initState();
  }

  Future<Null> _selectDate(BuildContext context) async {
    var picked;
    await showDatePicker(
            context: context,
            initialDate: selectedDate,
            firstDate: DateTime(1970, 8),
            lastDate: DateTime.now())
        .then((value) {
      setState(() {
        picked = dateFormat.format(value!);
      });
    });
    if (picked != null && picked != selectedDate)
      setState(() {
        selectedDate = DateTime.parse(picked);
        _Datecontroller.text = dateFormat.format(selectedDate);
        datetext.text = picked.toString();
      });
  }

  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: new closeDart(context).onBackPressed,
      child: Form(
        key: _formKey,
        autovalidateMode: mode,
        child: Scaffold(
          appBar: AppBar(
              toolbarHeight: 100,
              elevation: 0,
              backgroundColor: Colors.white,
              automaticallyImplyLeading: false,
              title: Directionality(
                //textDirection: TextDirection.LTR,
                textDirection: ui.TextDirection.ltr,
                child: Container(
                  height: SizeConfig.heightMultiplier! * 7,
                  // width: SizeConfig.widthMultiplier! * 90,
                  decoration: BoxDecoration(
                    color: Color(0xffEA2127),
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
                          //   color: Colors.pink,
                          width: SizeConfig.widthMultiplier! * 10,
                          alignment: Alignment.center,
                          child: IconButton(
                            onPressed: () {
                              Navigator.of(context).push(MaterialPageRoute(
                                  builder: (context) => WorkShop()));
                            },
                            icon: Icon(Icons.arrow_back_ios_sharp,
                                color: Colors.white,
                                size: SizeConfig.imageSizeMultiplier! * 5),
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 5,
                        child: Container(
                          //   color: Colors.red,
                          width: SizeConfig.widthMultiplier! * 50,
                          alignment: Alignment.center,
                          margin: EdgeInsets.only(
                              //   top: SizeConfig.heightMultiplier! * 4,
                              left: SizeConfig.widthMultiplier!,
                              right: SizeConfig.widthMultiplier!),
                          child: Text(
                            "${getLang(context, "Request training")}",
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: SizeConfig.textMultiplier! * 2.5,
                                fontWeight: FontWeight.bold,
                                fontFamily: 'Arial'),
                          ),
                        ),
                      ),
                      Spacer(flex: 1)
                    ],
                  ),
                ),
              )),
          bottomSheet: Container(
            height: SizeConfig.heightMultiplier! * 10,
            padding: EdgeInsets.only(
                left: SizeConfig.widthMultiplier! * 2.5,
                right: SizeConfig.widthMultiplier! * 2.5),
            child: Row(
                mainAxisAlignment: MainAxisAlignment
                    .center, //Center Row contents horizontally,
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
                        child: Text(
                          "${getLang(context, "Submit")}",
                          style: TextStyle(
                              color: Colors.red,
                              fontSize: SizeConfig.textMultiplier! * 2,
                              fontWeight: FontWeight.normal,
                              fontFamily: 'Arial'),
                        ),
                      ),
                    ),
                    onTap: () {
                      if (name1.text.length > 0 &&
                          selectedValue != null &&
                          datetext.text.length > 0) {
                        createRequest();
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
                    },
                  ),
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
                ]),
          ),
          resizeToAvoidBottomInset: true,
          body: AbsorbPointer(
            absorbing: _absorbing,
            child: SingleChildScrollView(
              physics: AlwaysScrollableScrollPhysics(),
              child: Container(
                margin: EdgeInsets.only(
                    left: SizeConfig.widthMultiplier! * 5,
                    right: SizeConfig.widthMultiplier! * 5,
                    top: SizeConfig.heightMultiplier! * 2),
                height: SizeConfig.heightMultiplier! * 300,
                width: SizeConfig.widthMultiplier! * 100,
                //color: Colors.red,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment
                      .start, //Center Row contents horizontally,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Row(
                        mainAxisAlignment: MainAxisAlignment
                            .start, //Center Row contents horizontally,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                              child: Container(
                            padding: EdgeInsets.only(
                                left: SizeConfig.widthMultiplier! * 2.5),
                            //  color: Colors.red,
                            // alignment: Alignment.centerLeft,
                            child: Text(
                              getLang(context, "Training request"),
                              style: TextStyle(
                                  color: Colors.black,
                                  fontSize: SizeConfig.textMultiplier! * 2.2,
                                  fontWeight: FontWeight.bold,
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
                                  height: SizeConfig.widthMultiplier! * 8,
                                  width: SizeConfig.widthMultiplier! * 40,
                                  //color: Colors.red,
                                  margin: EdgeInsets.all(2),
                                  padding: EdgeInsets.symmetric(horizontal: 4),
                                  alignment: Alignment.center,
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment
                                        .start, //Center Row contents horizontally,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      InkWell(
                                          child: Container(
                                            width: SizeConfig.widthMultiplier! *
                                                40,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    8,
                                            //   color: Colors.white,
                                            margin: EdgeInsets.all(2),
                                            padding: EdgeInsets.symmetric(
                                                horizontal: 4),
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment
                                                  .start, //Center Row contents horizontally,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: [
                                                Align(
                                                  alignment: Alignment.center,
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
                                                          _Traintypevalue,
                                                      activeColor: Colors.red,
                                                      onChanged: (value) {
                                                        setState(() {
                                                          _Traintypevalue = 1;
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
                                                  alignment: lang == 'ar'
                                                      ? Alignment.centerRight
                                                      : Alignment.centerLeft,
                                                  //  alignment: Alignment
                                                  //   .centerLeft,
                                                  width: SizeConfig
                                                          .widthMultiplier! *
                                                      20,
                                                  height: SizeConfig
                                                          .heightMultiplier! *
                                                      5,
                                                  child: Text(
                                                    getLang(context, "Driver"),
                                                    style: TextStyle(
                                                        color: Colors.black,
                                                        fontSize: SizeConfig
                                                                .textMultiplier! *
                                                            2,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        fontFamily: 'Arial'),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          onTap: () {
                                            setState(() {
                                              _Traintypevalue = 1;
                                            });
                                          }),
                                      SizedBox(
                                        width:
                                            SizeConfig.widthMultiplier! * 2.5,
                                      ),
                                      InkWell(
                                          child: Container(
                                            width: SizeConfig.widthMultiplier! *
                                                40,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    8,
                                            //  color: Colors.white,
                                            margin: EdgeInsets.all(2),
                                            padding: EdgeInsets.symmetric(
                                                horizontal: 4),
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment
                                                  .start, //Center Row contents horizontally,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: [
                                                Container(
                                                  width: SizeConfig
                                                          .widthMultiplier! *
                                                      3,
                                                  height: SizeConfig
                                                          .heightMultiplier! *
                                                      5,
                                                  child: Radio(
                                                    activeColor: Colors.red,
                                                    value: 2,
                                                    groupValue: _Traintypevalue,
                                                    onChanged: (value) {
                                                      setState(() {
                                                        _Traintypevalue = 2;
                                                      });
                                                    },
                                                  ),
                                                ),
                                                SizedBox(
                                                    width: SizeConfig
                                                            .widthMultiplier! *
                                                        2),
                                                Container(
                                                  alignment: lang == 'ar'
                                                      ? Alignment.centerRight
                                                      : Alignment.centerLeft,
                                                  width: SizeConfig
                                                          .widthMultiplier! *
                                                      20,
                                                  height: SizeConfig
                                                          .heightMultiplier! *
                                                      5,
                                                  child: Text(
                                                    getLang(
                                                        context, "Operater"),
                                                    style: TextStyle(
                                                        color: Colors.black,
                                                        fontSize: SizeConfig
                                                                .textMultiplier! *
                                                            2,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        fontFamily: 'Arial'),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          onTap: () {
                                            setState(() {
                                              _Traintypevalue = 2;
                                            });
                                          }),
                                    ],
                                  )))
                        ]),
                    SizedBox(
                      height: SizeConfig.heightMultiplier! * 2.5,
                    ),
                    Row(
                        mainAxisAlignment: MainAxisAlignment
                            .start, //Center Row contents horizontally,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                              child: Container(
                            // padding: EdgeInsets.only(left: SizeConfig.widthMultiplier! * 3),
                            //  color: Colors.red,
                            // alignment: Alignment.centerLeft,
                            child: Text(
                              getLang(context, "Enter your full name"),
                              style: TextStyle(
                                  color: Colors.black,
                                  fontSize: SizeConfig.textMultiplier! * 2.2,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'Arial'),
                            ),
                          ))
                        ]),
                    Row(
                        mainAxisAlignment: MainAxisAlignment
                            .start, //Center Row contents horizontally,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Container(
                              //  color: Colors.amber,
                              height: SizeConfig.heightMultiplier! * 8,
                              child: TextFormField(
                                  controller: name1,
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontSize:
                                          SizeConfig.textMultiplier! * 2.2,
                                      fontWeight: FontWeight.normal,
                                      fontFamily: 'Arial'),
                                  decoration: InputDecoration(
                                    hintText: getLang(context, "Full Name"),
                                    hintStyle: TextStyle(
                                        color: Color(0xffDfDfDf),
                                        fontSize:
                                            SizeConfig.textMultiplier! * 2.2,
                                        fontWeight: FontWeight.normal,
                                        fontFamily: 'Arial'),
                                    enabledBorder: UnderlineInputBorder(
                                      borderSide:
                                          BorderSide(color: Color(0xffDfDfDf)),
                                    ),
                                  )),
                            ),
                          ),
                        ]),

                    SizedBox(
                      height: SizeConfig.heightMultiplier! * 2.5,
                    ),
                    Row(
                        mainAxisAlignment: MainAxisAlignment
                            .start, //Center Row contents horizontally,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                              child: Container(
                            margin: EdgeInsets.symmetric(
                                horizontal: SizeConfig.widthMultiplier! * 2),
                            //  color: Colors.red,
                            //  alignment: Alignment.centerLeft,
                            child: Text(
                              getLang(context, "Gender"),
                              style: TextStyle(
                                  color: Colors.black,
                                  fontSize: SizeConfig.textMultiplier! * 2.2,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'Arial'),
                            ),
                          )),
                          Expanded(
                              child: Container(
                            margin: EdgeInsets.symmetric(
                                horizontal: SizeConfig.widthMultiplier! * 2),
                            //  color: Colors.red,
                            // alignment: Alignment.centerLeft,
                            child: Text(
                              getLang(context, "DOB"),
                              style: TextStyle(
                                  color: Colors.black,
                                  fontSize: SizeConfig.textMultiplier! * 2.2,
                                  fontWeight: FontWeight.bold,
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
                              height: SizeConfig.heightMultiplier! * 7,
                              margin: EdgeInsets.symmetric(
                                  horizontal: SizeConfig.widthMultiplier!),
                              padding: EdgeInsets.only(
                                  left: SizeConfig.widthMultiplier! * 5,
                                  right: SizeConfig.widthMultiplier! * 5),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: Color(0xff707070),
                                ),
                              ),
                              child: DropdownButton2(
                                isExpanded: true,
                                underline: SizedBox.shrink(),
                                hint: Row(
                                  children: [
                                    SizedBox(
                                      width: 4,
                                    ),
                                    Expanded(
                                      child: Text(
                                        getLang(context, "Gender"),
                                        style: TextStyle(
                                            color: Color(0xff707070),
                                            fontSize:
                                                SizeConfig.textMultiplier! * 2,
                                            fontWeight: FontWeight.normal),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                                items: genders
                                    .map((item) => DropdownMenuItem<String>(
                                          value: item,
                                          child: Text(
                                            item,
                                            style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.bold,
                                              color: Color(0xff707070),
                                            ),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ))
                                    .toList(),
                                value: selectedValue,
                                onChanged: (value) {
                                  setState(() {
                                    selectedValue = value as String;
                                  });

                                  print(selectedValue);
                                },
                                icon: RotatedBox(
                                  quarterTurns: lang == "ar" ? 3 : 1,
                                  child: Icon(
                                    Icons.arrow_forward_ios_sharp,
                                    size: SizeConfig.imageSizeMultiplier! * 3,
                                    color: Colors.black,
                                  ),
                                ),
                                dropdownMaxHeight: 200,
                                //  dropdownWidth: 200,
                                dropdownPadding: null,
                                dropdownDecoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(14),
                                  //color: Colors.redAccent,
                                ),
                                dropdownElevation: 8,
                                scrollbarRadius: const Radius.circular(40),
                                scrollbarThickness: 6,
                                scrollbarAlwaysShow: true,
                                //  offset: const Offset(-20, 0),
                              ),
                            ),
                          ),
                          SizedBox(width: SizeConfig.widthMultiplier! * 1.6),
                          Expanded(
                            child: InkWell(
                              child: Container(
                                  height: SizeConfig.heightMultiplier! * 7,
                                  margin: EdgeInsets.symmetric(
                                      horizontal: SizeConfig.widthMultiplier!),
                                  padding: EdgeInsets.only(
                                      left: SizeConfig.widthMultiplier! * 5,
                                      right: SizeConfig.widthMultiplier! * 5),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(15),
                                    border: Border.all(
                                      color: Color(0xff707070),
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment
                                        .start, //Center Row contents horizontally,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Expanded(
                                        child: TextFormField(
                                            controller: datetext,
                                            style: TextStyle(
                                                color: Colors.black,
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        2.2,
                                                fontWeight: FontWeight.normal,
                                                fontFamily: 'Arial'),
                                            decoration: InputDecoration(
                                              contentPadding: EdgeInsets.only(
                                                  bottom: lang == "ar"
                                                      ? 0
                                                      : SizeConfig
                                                              .heightMultiplier! *
                                                          1.5
                                                  // HERE THE IMPORTANT PART
                                                  ),
                                              hintText: getLang(
                                                  context, "dd/mm/yyyy"),
                                              hintStyle: TextStyle(
                                                  color: Color(0xffDfDfDf),
                                                  fontSize: SizeConfig
                                                          .textMultiplier! *
                                                      2,
                                                  fontWeight: FontWeight.normal,
                                                  fontFamily: 'Arial'),
                                              focusedBorder:
                                                  UnderlineInputBorder(
                                                borderSide: BorderSide(
                                                    color: Colors.red),
                                              ),
                                            )),
                                      ),
                                      Icon(
                                        Icons.calendar_today_outlined,
                                        size:
                                            SizeConfig.imageSizeMultiplier! * 5,
                                        color: Colors.black,
                                      ),
                                    ],
                                  )),
                              onTap: () {
                                _selectDate(context);
                              },
                            ),
                          )
                        ]),
                    SizedBox(
                      height: SizeConfig.heightMultiplier! * 2.5,
                    ),
                    Row(
                        mainAxisAlignment: MainAxisAlignment
                            .start, //Center Row contents horizontally,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                              child: Container(
                            padding: EdgeInsets.only(
                                left: SizeConfig.widthMultiplier! * 2.5),
                            //  color: Colors.red,
                            // alignment: Alignment.centerLeft,
                            child: Text(
                              getLang(context, "Alternative Number"),
                              style: TextStyle(
                                  color: Colors.black,
                                  fontSize: SizeConfig.textMultiplier! * 2.2,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'Arial'),
                            ),
                          ))
                        ]),
                    Row(
                        mainAxisAlignment: MainAxisAlignment
                            .start, //Center Row contents horizontally,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                              child: Container(
                            // color: Colors.amber,
                            margin: EdgeInsets.only(
                                left: SizeConfig.widthMultiplier! * 2,
                                right: SizeConfig.widthMultiplier! * 2),
                            height: SizeConfig.heightMultiplier! * 6,
                            child: TextFormField(
                                keyboardType: TextInputType.number,
                                inputFormatters: <
                                    rootBundle.TextInputFormatter>[
                                  LengthLimitingTextInputFormatter(12),
                                  FilteringTextInputFormatter.digitsOnly
                                ],
                                controller: mobile,
                                style: TextStyle(
                                    color: Colors.black,
                                    fontSize: SizeConfig.textMultiplier! * 2.2,
                                    fontWeight: FontWeight.normal,
                                    fontFamily: 'Arial'),
                                decoration: InputDecoration(
                                  hintText: '+249',
                                  hintStyle: TextStyle(
                                      color: Color(0xffDfDfDf),
                                      fontSize:
                                          SizeConfig.textMultiplier! * 2.2,
                                      fontWeight: FontWeight.normal,
                                      fontFamily: 'Arial'),
                                  enabledBorder: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: Color(0xffDfDfDf)),
                                  ),
                                )),
                          )),
                        ]),
                    SizedBox(
                      height: SizeConfig.heightMultiplier! * 2.5,
                    ),

                    //=================
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
