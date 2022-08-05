import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:mse/Dash.dart';
import 'package:mse/applocal.dart';
import 'package:mse/classe/ConsultExpert.dart';
import 'package:mse/closedart.dart';
import 'package:mse/config.dart';
import 'dart:ui' as ui;
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

class ConsultExpert extends StatefulWidget {
  const ConsultExpert({Key? key}) : super(key: key);

  @override
  State<ConsultExpert> createState() => _ConsultExpertState();
}

class _ConsultExpertState extends State<ConsultExpert> {
  TextEditingController descreption = TextEditingController();
  final GlobalKey dropdownKey = GlobalKey();
  String? selectedValue;
  bool _absorbing = false;
  List<ConsuleExpertClass> Menue = [];
  Future<List<ConsuleExpertClass>> fetchMenue() async {
    final response = await http.get(Uri.parse(
        'http://mse.mahgoubsons.com/api/get/agriculture_consult_and_expert_areass'));

    if (response.statusCode == 200) {
      var values = json.decode(response.body);
      //  print("am here ${values.toString()}");
      if (values.length > 0) {
        for (int i = 0; i < values.length; i++) {
          Map<String, dynamic> map = values[i];
          print("values[i] ${values[i]}");
          Menue.add(ConsuleExpertClass.fromJson(map));
          print("url_string ${Menue[i].title_english}");
        }
      }
    } else {}
    return Menue;
  }

  int charLength = 0;
  _onChanged(String value) {
    setState(() {
      charLength = value.length;
    });
  }

  Future createConsultExpert() async {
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
            'http://mse.mahgoubsons.com/agricultural_consult_and_experts/create_agricultural_consult_and_experts_api'),
        headers: {
          "TRONGATETOKEN": token!,
        },
        body: json.encode(
          {
            "agriculture_consult_and_expert_areas_id": selectedValue,
            "customer_question": descreption.text,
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

  bool loaded = false;
  @override
  void initState() {
    // TODO: implement initState
    fetchMenue().then((value) {
      setState(() {
        loaded = true;
      });
    });
    super.initState();
  }

  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: new closeDart(context).onBackPressed,
      child: Scaffold(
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
                    if (selectedValue != null && descreption.text.length > 0) {
                      createConsultExpert();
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
        resizeToAvoidBottomInset: true,
        body: AbsorbPointer(
          absorbing: _absorbing,
          child: loaded
              ? Container(
                  //color: Colors.amber,
                  margin: EdgeInsets.only(
                    top: SizeConfig.heightMultiplier! * 2,
                    left: SizeConfig.widthMultiplier!,
                    right: SizeConfig.widthMultiplier!,
                  ),
                  width: SizeConfig.widthMultiplier! * 100,
                  height: SizeConfig.heightMultiplier! * 100,
                  child: Column(
                    children: <Widget>[
                      Directionality(
                        //textDirection: TextDirection.LTR,
                        textDirection: ui.TextDirection.ltr,
                        child: Flexible(
                          flex: 1,
                          fit: FlexFit.loose,
                          child: Container(
                              margin: EdgeInsets.only(
                                  top: SizeConfig.heightMultiplier! * 4,
                                  left: SizeConfig.widthMultiplier!,
                                  right: SizeConfig.widthMultiplier!,
                                  bottom: SizeConfig.heightMultiplier! * 4),
                              width: SizeConfig.widthMultiplier! * 100,
                              height: SizeConfig.heightMultiplier! * 8,
                              decoration: BoxDecoration(
                                color: Colors.red,
                                borderRadius: BorderRadius.circular(18),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment
                                    .start, //Center Row contents horizontally,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Align(
                                    alignment: Alignment.center,
                                    child: IconButton(
                                      onPressed: () {
                                        Navigator.of(context).push(
                                            MaterialPageRoute(
                                                builder: (context) => Dash()));
                                      },
                                      icon: Icon(Icons.arrow_back_ios_sharp,
                                          color: Colors.white,
                                          size:
                                              SizeConfig.imageSizeMultiplier! *
                                                  5),
                                    ),
                                  ),
                                  Expanded(
                                      flex: 5,
                                      child: Container(
                                          // color: Colors.amber,
                                          child: Align(
                                        alignment: Alignment.center,
                                        child: Text(
                                          getLang(context,
                                              "Agricultural Consult And Experts"),
                                          style: TextStyle(
                                              color: Colors.white,
                                              fontSize:
                                                  SizeConfig.textMultiplier! *
                                                      1.5,
                                              fontWeight: FontWeight.bold,
                                              fontFamily: 'Arial'),
                                        ),
                                      ))),
                                  Spacer(),
                                ],
                              )),
                        ),
                      ),
                      Container(
                        alignment: lang == 'en'
                            ? Alignment.centerLeft
                            : Alignment.centerRight,
                        padding: EdgeInsets.only(
                            left: SizeConfig.widthMultiplier! * 5,
                            right: SizeConfig.widthMultiplier! * 5),
                        child: Text(lang == 'en' ? "Area" : "الفئة",
                            style: TextStyle(
                                fontSize: SizeConfig.textMultiplier! * 1.7)),
                      ),
                      SizedBox(height: SizeConfig.heightMultiplier),
                      Row(
                          mainAxisAlignment: MainAxisAlignment
                              .center, //Center Row contents horizontally,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Container(
                              padding: EdgeInsets.only(
                                  left: SizeConfig.widthMultiplier! * 2,
                                  right: SizeConfig.widthMultiplier! * 2),
                              height: SizeConfig.heightMultiplier! * 7,
                              width: SizeConfig.widthMultiplier! * 90,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                border: Border.all(
                                    color: const Color(
                                        0xffD5D3D3), // set border color
                                    width: 1.5), // set border width
                                borderRadius: const BorderRadius.all(
                                    Radius.circular(
                                        10.0)), // set rounded corner radius
                              ),
                              child: InkWell(
                                child: Row(children: [
                                  Container(
                                    width: SizeConfig.widthMultiplier! * 50,
                                    child: DropdownButton2(
                                      dropdownWidth:
                                          SizeConfig.widthMultiplier! * 80,
                                      key: dropdownKey,
                                      isExpanded: true,
                                      underline: SizedBox.shrink(),
                                      hint: Row(
                                        children: [
                                          SizedBox(
                                            width: 4,
                                          ),
                                          Expanded(
                                            child: Text(
                                              getLang(context, "Select"),
                                              style: TextStyle(
                                                  color: Color(0xff707070),
                                                  fontSize: SizeConfig
                                                          .textMultiplier! *
                                                      1.5,
                                                  fontWeight:
                                                      FontWeight.normal),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                        ],
                                      ),
                                      items: Menue.map((item) =>
                                          DropdownMenuItem<String>(
                                            value: item.id,
                                            child: Text(
                                              lang == 'en'
                                                  ? item.title_english
                                                  : item.title_arabic.length>0?item.title_arabic:item.title_english,
                                              style: TextStyle(
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        2,
                                                fontWeight: FontWeight.normal,
                                                color: Color(0xff707070),
                                              ),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          )).toList(),
                                      value: selectedValue,
                                      onChanged: (value) {
                                        setState(() {
                                          setState(() {
                                            selectedValue = value as String;
                                            print(
                                                " selectedValue ${selectedValue}");
                                            //==machinery
                                          });
                                        });
                                      },

                                      ///hide icon
                                      icon: RotatedBox(
                                        quarterTurns: lang == 'ar' ? 0 : 0,
                                        child: Icon(
                                          Icons.arrow_forward_ios_sharp,
                                          size:
                                              SizeConfig.imageSizeMultiplier! *
                                                  2,
                                          color: Colors.white,
                                        ),
                                      ),
                                      dropdownMaxHeight: 200,

                                      dropdownDecoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(14),
                                        //color: Colors.redAccent,
                                      ),
                                      dropdownElevation: 8,
                                      scrollbarRadius:
                                          const Radius.circular(40),
                                      scrollbarThickness: 6,
                                      scrollbarAlwaysShow: true,
                                      //  offset: const Offset(-20, 0),
                                    ),
                                  ),
                                  SizedBox(
                                    width: SizeConfig.widthMultiplier! * 28,
                                  ),
                                  Container(
                                    width: SizeConfig.widthMultiplier! * 7,
                                    decoration: BoxDecoration(
                                      color: Colors.red,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Center(
                                      child: RotatedBox(
                                        quarterTurns: lang == 'ar' ? 3 : 1,
                                        child: Icon(
                                          Icons.arrow_forward_ios_sharp,
                                          size:
                                              SizeConfig.imageSizeMultiplier! *
                                                  3,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                ]),
                                onTap: () {
                                  dropdownKey.currentContext!
                                      .visitChildElements((element) {
                                    if (element.widget != null &&
                                        element.widget is Semantics) {
                                      element.visitChildElements((element) {
                                        if (element.widget != null &&
                                            element.widget is Actions) {
                                          element.visitChildElements((element) {
                                            Actions.invoke(element,
                                                const ActivateIntent());
                                          });
                                        }
                                      });
                                    }
                                  });
                                },
                              ),
                            )
                          ]),
                      SizedBox(height: SizeConfig.heightMultiplier! * 2),
                      Container(
                        alignment: lang == 'en'
                            ? Alignment.centerLeft
                            : Alignment.centerRight,
                        padding: EdgeInsets.only(
                            left: SizeConfig.widthMultiplier! * 5,
                            right: SizeConfig.widthMultiplier! * 5),
                        child: Text(
                            lang == 'en'
                                ? "Please provide a brief description of your issue or complaint"
                                : "يرجى تقديم وصف موجز لمشكلتك أو شكواك",
                            style: TextStyle(
                                fontSize: SizeConfig.textMultiplier! * 1.7)),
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
                                      left: SizeConfig.widthMultiplier! * 2.5,
                                      right: SizeConfig.widthMultiplier! * 2.5,
                                    ),
                                    padding: EdgeInsets.only(
                                        bottom:
                                            SizeConfig.heightMultiplier! * 2.5,
                                        left: SizeConfig.widthMultiplier! * 5,
                                        right: SizeConfig.widthMultiplier! * 5),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(15),
                                      border: Border.all(
                                        color: Color(0xffe2e2e2),
                                      ),
                                    ),
                                    child: TextFormField(
                                        controller: descreption,
                                        maxLength: 400,
                                        onChanged: _onChanged,
                                        style: TextStyle(
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    1.5),
                                        decoration: new InputDecoration(
                                          counterText: '${charLength}/400',
                                          border: InputBorder.none,
                                          hintText: getLang(context,
                                              "Issue or any other remarks"),
                                          hintStyle: TextStyle(
                                              color: Color(0xffE2e2e2),
                                              fontSize:
                                                  SizeConfig.textMultiplier! *
                                                      2,
                                              fontWeight: FontWeight.normal),
                                        ),
                                        keyboardType: TextInputType.multiline,
                                        maxLines: 4)))
                          ]),
                    ],
                  ),
                )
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
                  )),
                )),
        ),
      ),
    );
  }
}
