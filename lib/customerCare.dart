import 'package:flutter/material.dart';
import 'package:mse/API/whatsApp.dart';
import 'package:mse/Dash.dart';
import 'package:mse/FAQ.dart';
import 'package:mse/MakeComplain/StaffAgentComplaint.dart';
import 'package:mse/MakeComplain/mobileAgri.dart';
import 'package:mse/MakeComplain/productComplain..dart';
import 'package:mse/OpenServey.dart';
import 'package:mse/applocal.dart';
import 'package:mse/classe/servey/getServey.dart';
import 'package:mse/closedart.dart';
import 'package:mse/config.dart';
import 'dart:math' as math;
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:io';

class CustomerCare extends StatefulWidget {
  const CustomerCare({Key? key}) : super(key: key);

  @override
  State<CustomerCare> createState() => _CustomerCareState();
}

class _CustomerCareState extends State<CustomerCare> {
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
        onWillPop: new closeDart(context).onBackPressed,
        child: Scaffold(
            resizeToAvoidBottomInset: true,
            body: Container(
                color: Colors.white,
                margin: EdgeInsets.only(
                  top: SizeConfig.heightMultiplier! * 2,
                  left: SizeConfig.widthMultiplier!,
                  right: SizeConfig.widthMultiplier!,
                ),
                width: SizeConfig.widthMultiplier! * 100,
                height: SizeConfig.heightMultiplier! * 100,
                child: Column(
                    mainAxisAlignment: MainAxisAlignment
                        .start, //Center Column contents vertically,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>[
                      Directionality(
                        //textDirection: TextDirection.LTR,
                        textDirection: TextDirection.ltr,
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
                                    .center, //Center Row contents horizontally,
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
                                          getLang(context, "Customer Care*"),
                                          style: TextStyle(
                                              color: Colors.white,
                                              fontSize:
                                                  SizeConfig.textMultiplier! *
                                                      2.5,
                                              fontWeight: FontWeight.bold,
                                              fontFamily: 'Arial'),
                                        ),
                                      ))),
                                  Spacer()
                                ],
                              )),
                        ),
                      ),
                      SizedBox(
                        height: SizeConfig.heightMultiplier! * 1.5,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment
                            .center, //Center Row contents horizontally,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                              child: Container(
                                  //color: Colors.red,
                                  height: SizeConfig.heightMultiplier! * 27,
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment
                                        .start, //Center Row contents horizontally,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Expanded(
                                          child: InkWell(
                                        child: Container(
                                            //    color: Colors.amber,
                                            //   width: SizeConfig.widthMultiplier! * 20,
                                            child: Column(
                                          mainAxisAlignment: MainAxisAlignment
                                              .center, //Center Row contents horizontally,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            InkWell(
                                              // splashColor: Color(0xfff48f92),
                                              child: Container(
                                                  margin: EdgeInsets.only(
                                                      top: SizeConfig
                                                          .heightMultiplier!,
                                                      left: SizeConfig
                                                              .widthMultiplier! *
                                                          2,
                                                      right: SizeConfig
                                                              .widthMultiplier! *
                                                          2,
                                                      bottom: SizeConfig
                                                          .heightMultiplier!),
                                                  width: SizeConfig
                                                          .widthMultiplier! *
                                                      25,
                                                  height: SizeConfig
                                                          .heightMultiplier! *
                                                      15,
                                                  decoration: BoxDecoration(
                                                    color: Colors.white,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            18),
                                                    boxShadow: [
                                                      BoxShadow(
                                                        color: Color.fromARGB(
                                                                255,
                                                                185,
                                                                184,
                                                                184)
                                                            .withOpacity(0.2),
                                                        spreadRadius: 5,
                                                        blurRadius: 7,
                                                        offset: Offset(0,
                                                            3), // changes position of shadow
                                                      ),
                                                    ],
                                                  ),
                                                  child: Stack(
                                                      //  clipBehavior: Clip.none,
                                                      children: [
                                                        Center(
                                                            child: Container(
                                                          width: SizeConfig
                                                                  .widthMultiplier! *
                                                              12,
                                                          height: SizeConfig
                                                                  .heightMultiplier! *
                                                              10,
                                                          child: Transform(
                                                              transform: Matrix4
                                                                  .rotationY(
                                                                      math.pi),
                                                              alignment:
                                                                  Alignment
                                                                      .center,
                                                              child: Icon(
                                                                  Icons
                                                                      .chat_bubble_outline,
                                                                  color: Colors
                                                                      .red,
                                                                  size: SizeConfig
                                                                          .imageSizeMultiplier! *
                                                                      8)),
                                                        )),
                                                        Positioned(
                                                          left: SizeConfig
                                                                  .widthMultiplier! *
                                                              6,
                                                          top: SizeConfig
                                                                  .heightMultiplier! *
                                                              4,
                                                          child: Container(
                                                              padding:
                                                                  EdgeInsets
                                                                      .zero,
                                                              color:
                                                                  Colors.white,
                                                              width: SizeConfig
                                                                      .widthMultiplier! *
                                                                  7,
                                                              height: SizeConfig
                                                                      .heightMultiplier! *
                                                                  3.4,
                                                              child: Icon(
                                                                  Icons
                                                                      .chat_bubble_outline,
                                                                  color: Colors
                                                                      .red,
                                                                  size: SizeConfig
                                                                          .imageSizeMultiplier! *
                                                                      8)),
                                                        )
                                                      ])),
                                              onTap: () async {
                                                Navigator.of(context).push(
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            FQS()));
                                              }, //Container
                                            ),
                                            Container(
                                                width: SizeConfig
                                                        .widthMultiplier! *
                                                    25,
                                                height: SizeConfig
                                                        .heightMultiplier! *
                                                    10,
                                                alignment: Alignment.center,
                                                child: Column(children: [
                                                  Align(
                                                    alignment: Alignment.center,
                                                    child: Text(
                                                      getLang(context, "FAQ’s"),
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
                                                ])),
                                          ],
                                        )),
                                        onTap: () {
                                          Navigator.of(context).push(
                                              MaterialPageRoute(
                                                  builder: (context) => FQS()));
                                        },
                                      )),
                                      Expanded(
                                        child: Container(
                                            //   color: Colors.blue,
                                            //  height: SizeConfig.heightMultiplier! * 20,
                                            child: Column(
                                          mainAxisAlignment: MainAxisAlignment
                                              .start, //Center Row contents horizontally,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            InkWell(
                                                onTap: () {
                                                  WhatsApp().launchWhatsapp();
                                                },
                                                // splashColor: Color(0xfff48f92),
                                                child: Container(
                                                  margin: EdgeInsets.only(
                                                      top: SizeConfig
                                                          .heightMultiplier!,
                                                      left: SizeConfig
                                                              .widthMultiplier! *
                                                          2,
                                                      right: SizeConfig
                                                              .widthMultiplier! *
                                                          2,
                                                      bottom: SizeConfig
                                                          .heightMultiplier!),
                                                  width: SizeConfig
                                                          .widthMultiplier! *
                                                      25,
                                                  height: SizeConfig
                                                          .heightMultiplier! *
                                                      15,
                                                  decoration: BoxDecoration(
                                                    color: Colors.white,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            18),
                                                    boxShadow: [
                                                      BoxShadow(
                                                        color: Color.fromARGB(
                                                                255,
                                                                185,
                                                                184,
                                                                184)
                                                            .withOpacity(0.2),
                                                        spreadRadius: 5,
                                                        blurRadius: 7,
                                                        offset: Offset(0,
                                                            3), // changes position of shadow
                                                      ),
                                                    ],
                                                  ),
                                                  child: Icon(Icons.chat,
                                                      color: Colors.red,
                                                      size: SizeConfig
                                                              .imageSizeMultiplier! *
                                                          9),
                                                )),
                                            Container(
                                              alignment: Alignment.center,
                                              child: Text(
                                                getLang(context, "Live Chat"),
                                                style: TextStyle(
                                                    color: Colors.black,
                                                    fontSize: SizeConfig
                                                            .textMultiplier! *
                                                        1.8,
                                                    fontWeight:
                                                        FontWeight.normal,
                                                    fontFamily: 'Arial'),
                                              ),
                                            ),
                                          ],
                                        )),
                                      ),
                                      Expanded(
                                        child: Container(
                                            //     color: Colors.amber,
                                            child: Column(
                                          mainAxisAlignment: MainAxisAlignment
                                              .start, //Center Row contents horizontally,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            InkWell(
                                              onTap: () {
                                                sub_menue(context);
                                              },
                                              // splashColor: Color(0xfff48f92),
                                              child: Container(
                                                margin: EdgeInsets.only(
                                                    top: SizeConfig
                                                        .heightMultiplier!,
                                                    left: SizeConfig
                                                            .widthMultiplier! *
                                                        2,
                                                    right: SizeConfig
                                                            .widthMultiplier! *
                                                        2,
                                                    bottom: SizeConfig
                                                        .heightMultiplier!),
                                                width: SizeConfig
                                                        .widthMultiplier! *
                                                    25,
                                                height: SizeConfig
                                                        .heightMultiplier! *
                                                    15,
                                                decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  borderRadius:
                                                      BorderRadius.circular(18),
                                                  boxShadow: [
                                                    BoxShadow(
                                                      color: Color.fromARGB(255,
                                                              185, 184, 184)
                                                          .withOpacity(0.2),
                                                      spreadRadius: 5,
                                                      blurRadius: 7,
                                                      offset: Offset(0,
                                                          3), // changes position of shadow
                                                    ),
                                                  ],
                                                ),
                                                child: Center(
                                                  child: Container(
                                                    width: SizeConfig
                                                            .widthMultiplier! *
                                                        10,
                                                    height: SizeConfig
                                                            .heightMultiplier! *
                                                        8,
                                                    child: Icon(
                                                        Icons
                                                            .file_copy_outlined,
                                                        color: Colors.red,
                                                        size: SizeConfig
                                                                .imageSizeMultiplier! *
                                                            9),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            Container(
                                              alignment: Alignment.center,
                                              child: Text(
                                                getLang(context,
                                                    "Make a Complaint"),
                                                style: TextStyle(
                                                    color: Colors.black,
                                                    fontSize: SizeConfig
                                                            .textMultiplier! *
                                                        1.8,
                                                    fontWeight:
                                                        FontWeight.normal,
                                                    fontFamily: 'Arial'),
                                              ),
                                            ),
                                          ],
                                        )),
                                      )
                                    ],
                                  )))
                        ],
                      ),
                      Container(
                          //  color: Colors.red,
                          height: SizeConfig.heightMultiplier! * 25,
                          child: Row(
                              mainAxisAlignment: MainAxisAlignment
                                  .start, //Center Row contents horizontally,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                    padding: EdgeInsets.only(
                                        left:
                                            SizeConfig.widthMultiplier! * 1.2),
                                    //   color: Colors.amber,
                                    //   width: SizeConfig.widthMultiplier! * 20,
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment
                                          .center, //Center Row contents horizontally,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,

                                      children: [
                                        InkWell(
                                            onTap: () {
                                              sub_menue_servey(context);
                                            },
                                            // splashColor: Color(0xfff48f92),
                                            child: Container(
                                              margin: EdgeInsets.only(
                                                  top: SizeConfig
                                                      .heightMultiplier!,
                                                  left: SizeConfig
                                                          .widthMultiplier! *
                                                      2,
                                                  right: SizeConfig
                                                          .widthMultiplier! *
                                                      2,
                                                  bottom: SizeConfig
                                                      .heightMultiplier!),
                                              width:
                                                  SizeConfig.widthMultiplier! *
                                                      25,
                                              height:
                                                  SizeConfig.heightMultiplier! *
                                                      15,
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius:
                                                    BorderRadius.circular(18),
                                                boxShadow: [
                                                  BoxShadow(
                                                    color: Color.fromARGB(
                                                            255, 185, 184, 184)
                                                        .withOpacity(0.2),
                                                    spreadRadius: 5,
                                                    blurRadius: 7,
                                                    offset: Offset(0,
                                                        3), // changes position of shadow
                                                  ),
                                                ],
                                              ),
                                              child: Center(
                                                child: Container(
                                                  width: SizeConfig
                                                          .widthMultiplier! *
                                                      12,
                                                  height: SizeConfig
                                                          .heightMultiplier! *
                                                      10,
                                                  child: Icon(
                                                      Icons.checklist_sharp,
                                                      color: Colors.red,
                                                      size: SizeConfig
                                                              .imageSizeMultiplier! *
                                                          10),
                                                ),
                                              ),
                                            )),
                                        Container(
                                            //   color: Colors.red,
                                            alignment: Alignment.centerLeft,
                                            child: Column(children: [
                                              Text(
                                                getLang(context, "Surveys &"),
                                                style: TextStyle(
                                                    color: Colors.black,
                                                    fontSize: SizeConfig
                                                            .textMultiplier! *
                                                        2,
                                                    fontWeight:
                                                        FontWeight.normal,
                                                    fontFamily: 'Arial'),
                                              ),
                                              Text(
                                                getLang(
                                                    context, "Questionnaires"),
                                                style: TextStyle(
                                                    color: Colors.black,
                                                    fontSize: SizeConfig
                                                            .textMultiplier! *
                                                        1.9,
                                                    fontWeight:
                                                        FontWeight.normal,
                                                    fontFamily: 'Arial'),
                                              ),
                                            ])),
                                      ],
                                    )),
                              ])),
                    ]))));
  }

  Future<dynamic> sub_menue(BuildContext context) async {
    List<String> SupMenue = [];
    List<String> SupMenueAr = [];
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

    SupMenue = [
      lang == 'en'
          ? "1.	What is your complaint related to?"
          : "تقديم شكوى في أي فئة؟",
      lang == 'en' ? "Product" : "منتج",
      lang == 'en' ? "Staff / Agent or Branch " : "موظف أو فرع/وكيل",
      lang == 'en'
          ? "Mobile Application/Agricultural Consultation "
          : "الاستشارات الزرعية/تطبيق الموبايل",
    ];
    SupMenueAr = ["تقديم شكوى في أي فئة؟", ""];

    await Future.delayed(const Duration(seconds: 0)).then((value) {
      Navigator.of(context).pop();
      return showModalBottomSheet(
          context: context,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(20),
            ),
          ),
          builder: (context) {
            return Container(
              decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(50.0),
                      topRight: Radius.circular(50.0))),
              height: SizeConfig.heightMultiplier! * 100,
              //could change this to Color(0xFF737373),
              //so you don't have to change MaterialApp canvasColor
              child: new Container(
                decoration: new BoxDecoration(
                    color: Colors.white,
                    borderRadius: new BorderRadius.only(
                        topLeft: const Radius.circular(50.0),
                        topRight: const Radius.circular(50.0))),
                child: ListView.builder(
                    itemCount: SupMenue.length,
                    itemBuilder: (BuildContext context, int index) {
                      return Center(
                          child: InkWell(
                        child: Container(
                            margin: EdgeInsets.all(10),
                            width: SizeConfig.widthMultiplier! * 100,
                            height: SizeConfig.heightMultiplier! * 8,
                            alignment: Alignment.center,
                            color: index == 0 ? Colors.red : Colors.blueGrey,
                            child: Text(
                              SupMenue[index],
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: SizeConfig.textMultiplier! * 1.4),
                            )),
                        onTap: () {
                          print("type ${index}");
                          if (index == 1) {
                            Navigator.of(context).pushAndRemoveUntil(
                                MaterialPageRoute(
                                    builder: (context) => productComplain()),
                                (route) => false);
                          } else {
                            if (index == 2) {
                              Navigator.of(context).pushAndRemoveUntil(
                                  MaterialPageRoute(
                                      builder: (context) =>
                                          StaffAgentComplaint()),
                                  (route) => false);
                            } else {
                              if (index == 3) {
                                Navigator.of(context).pushAndRemoveUntil(
                                    MaterialPageRoute(
                                        builder: (context) =>
                                            MobileAgriculture()),
                                    (route) => false);
                              }
                            }
                          }
                        },
                      ));
                    }),
              ),
            );
          });
    });
  }

  //============================servey
  Future<dynamic> sub_menue_servey(BuildContext context) async {
    List<GetServey> SupMenueGetServey = [];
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
    final response = await http
        .get(Uri.parse('http://mse.mahgoubsons.com/surveys/get_active_survey'));
    if (response.statusCode == 200) {
      var values = json.decode(response.body);
      print("==============response2=======${response.body}");
      if (values.length > 0) {
        for (int j = 0; j < values.length; j++) {
          Map<String, dynamic> map2 = values[j];
          if (GetServey.fromJson(map2).active == '1')
            SupMenueGetServey.add(GetServey.fromJson(map2));
        }
      }
      await Future.delayed(const Duration(seconds: 0)).then((value) {
        Navigator.of(context).pop();
        return showModalBottomSheet(
            context: context,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(20),
              ),
            ),
            builder: (context) {
              return Container(
                decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(50.0),
                        topRight: Radius.circular(50.0))),
                height: SizeConfig.heightMultiplier! * 100,
                //could change this to Color(0xFF737373),
                //so you don't have to change MaterialApp canvasColor
                child: new Container(
                  decoration: new BoxDecoration(
                      color: Colors.white,
                      borderRadius: new BorderRadius.only(
                          topLeft: const Radius.circular(50.0),
                          topRight: const Radius.circular(50.0))),
                  child: ListView.builder(
                      itemCount: SupMenueGetServey.length,
                      itemBuilder: (BuildContext context, int index) {
                        return Center(
                            child: InkWell(
                          child: Container(
                              margin: EdgeInsets.all(10),
                              width: SizeConfig.widthMultiplier! * 100,
                              height: SizeConfig.heightMultiplier! * 8,
                              alignment: Alignment.center,
                              color: Colors.red,
                              child: Text(
                                lang == 'en'
                                    ? SupMenueGetServey[index].title
                                    : SupMenueGetServey[index].title_ar,
                                style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold),
                              )),
                          onTap: () {
                            Navigator.of(context).pushAndRemoveUntil(
                                MaterialPageRoute(
                                    builder: (context) => OpenServey(
                                          id: SupMenueGetServey[index].id,
                                        )),
                                (route) => false);
                            //Navigator.pop(context);
                          },
                        ));
                      }),
                ),
              );
            });
      });
    } else {
      Navigator.of(context).pop();
      throw Exception('Failed to load ');
    }
  }
}
