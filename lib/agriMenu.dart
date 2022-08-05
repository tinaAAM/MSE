import 'package:flutter/material.dart';
import 'package:mse/AgriConsultation/CosultExpert.dart';
import 'package:mse/AgriConsultation/bestPractice.dart';
import 'package:mse/Dash.dart';
import 'package:mse/applocal.dart';
import 'package:mse/CropCaclulater.dart';
import 'package:mse/classe/BestBracticeClass.dart';
import 'package:mse/closedart.dart';
import 'package:mse/config.dart';
import 'package:mse/cropDiseaseDiagnostic.dart';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

class AgriMenue extends StatefulWidget {
  const AgriMenue({Key? key}) : super(key: key);

  @override
  State<AgriMenue> createState() => _AgriMenueState();
}

class _AgriMenueState extends State<AgriMenue> {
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
                                          getLang(context, "Agri Consultation"),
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
                                                        12,
                                                    height: SizeConfig
                                                            .heightMultiplier! *
                                                        10,
                                                    decoration: BoxDecoration(
                                                      image: DecorationImage(
                                                        fit: BoxFit.fitWidth,
                                                        image: AssetImage(
                                                            'assets/agriCon1.png'),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              onTap: () async {
                                                Navigator.of(context).push(
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            cropDD()));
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
                                                      getLang(context, "Crop"),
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
                                                  Align(
                                                    alignment: Alignment.center,
                                                    child: Text(
                                                      getLang(
                                                          context, "Disease"),
                                                      style: TextStyle(
                                                          color: Colors.black,
                                                          fontSize: SizeConfig
                                                                  .textMultiplier! *
                                                              2,
                                                          fontWeight:
                                                              FontWeight.normal,
                                                          fontFamily: 'Arial'),
                                                    ),
                                                  )
                                                ])),
                                          ],
                                        )),
                                      ),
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
                                                        12,
                                                    height: SizeConfig
                                                            .heightMultiplier! *
                                                        10,
                                                    decoration: BoxDecoration(
                                                      image: DecorationImage(
                                                        fit: BoxFit.fitWidth,
                                                        image: AssetImage(
                                                            'assets/agriCon2.png'),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              onTap: () {
                                                Navigator.of(context).push(
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            ConsultExpert()));
                                              },
                                            ),
                                            Container(
                                              alignment: Alignment.center,
                                              child: Text(
                                                getLang(context,
                                                    "Consult An Expert"),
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
                                                        12,
                                                    height: SizeConfig
                                                            .heightMultiplier! *
                                                        10,
                                                    decoration: BoxDecoration(
                                                      image: DecorationImage(
                                                        fit: BoxFit.fitWidth,
                                                        image: AssetImage(
                                                            'assets/agriCon3.png'),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              onTap: () async {
                                                Navigator.of(context).push(
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            calculater()));
                                              }, //Container
                                            ),
                                            Container(
                                              alignment: Alignment.center,
                                              child: Text(
                                                getLang(context, "Calculator"),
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
                      Expanded(
                          child: Container(
                              //color: Colors.red,
                              height: SizeConfig.heightMultiplier! * 20,
                              child: Row(
                                  mainAxisAlignment: MainAxisAlignment
                                      .start, //Center Row contents horizontally,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: Container(
                                          padding: EdgeInsets.only(
                                              left:
                                                  SizeConfig.widthMultiplier! *
                                                      1.2),
                                          // color: Colors.amber,
                                          //   width: SizeConfig.widthMultiplier! * 20,
                                          child: Column(
                                            mainAxisAlignment: MainAxisAlignment
                                                .start, //Center Row contents horizontally,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,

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
                                                  child: Center(
                                                      child: InkWell(
                                                    child: Container(
                                                      width: SizeConfig
                                                              .widthMultiplier! *
                                                          12,
                                                      height: SizeConfig
                                                              .heightMultiplier! *
                                                          10,
                                                      decoration: BoxDecoration(
                                                        image: DecorationImage(
                                                          fit: BoxFit.fitWidth,
                                                          image: AssetImage(
                                                              'assets/agriCon4.png'),
                                                        ),
                                                      ),
                                                    ),
                                                    onTap: () {
                                                      print("nkjnknknkn");
                                                      sub_menue(context);
                                                      print("nkjnknknkn");
                                                    },
                                                  )),
                                                ),
                                                onTap: () {
                                                  sub_menue(context);
                                                  print("nkjnknknkn");
                                                },
                                              ),
                                              Container(
                                                  //  color: Colors.red,
                                                  //  alignment: lang=='en'?Alignment.centerLeft:,
                                                  child: Column(children: [
                                                Text(
                                                  getLang(context,
                                                      "Best Practices &"),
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
                                                  getLang(context,
                                                      "Recommendations"),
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
                                    )
                                  ]))),
                    ]))));
  }

  Future<dynamic> sub_menue(BuildContext context) async {
    List<BestPracticeClass> SupMenue = [];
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
        .get(Uri.parse('http://mse.mahgoubsons.com/api/get/best_practices'));
    if (response.statusCode == 200) {
      var values = json.decode(response.body);
      print("==============response2=======${response.body}");
      if (values.length > 0) {
        for (int j = 0; j < values.length; j++) {
          Map<String, dynamic> map2 = values[j];
          SupMenue.add(BestPracticeClass.fromJson(map2));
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
                      itemCount: SupMenue.length,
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
                                    ? SupMenue[index].title_english
                                    : SupMenue[index].title_arabic,
                                style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold),
                              )),
                          onTap: () {
                            Navigator.of(context).pushAndRemoveUntil(
                                MaterialPageRoute(
                                    builder: (context) => bestPractice(
                                          type: SupMenue[index],
                                          index: index,
                                          menue: SupMenue,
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
    }
  }
}
