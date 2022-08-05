import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:mse/Dash.dart';
import 'package:mse/applocal.dart';
import 'package:mse/classe/MaintinanceCaculaterClass.dart';
import 'package:mse/classe/productMachinery.dart';
import 'package:mse/classe/serviceStatus.dart';
import 'package:mse/closedart.dart';
import 'package:mse/config.dart';
import 'package:mse/ecomerce/whorkshopConsult/requestMaintJob.dart';
import 'package:mse/ecomerce/whorkshopConsult/pendingJob.dart';
import 'package:mse/ecomerce/whorkshopConsult/serviceReq.dart';
import 'package:mse/ecomerce/whorkshopConsult/trainingRequest.dart';
import 'package:mse/main.dart';
import 'package:http/http.dart' as http;
import 'dart:io';
import 'dart:convert';

class WorkShop extends StatefulWidget {
  const WorkShop({Key? key}) : super(key: key);

  @override
  State<WorkShop> createState() => _WorkShopState();
}

class _WorkShopState extends State<WorkShop> {
  var lang;
  bool _absorbing = false;
  @override
  void initState() {
    super.initState();
    setState(() {
      lang = mySharedPreferences!.getString('lang');
    });
  }

  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: new closeDart(context).onBackPressed,
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: AbsorbPointer(
          absorbing: _absorbing,
          child: Container(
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
                                          SizeConfig.imageSizeMultiplier! * 5),
                                ),
                              ),
                              Expanded(
                                  flex: 5,
                                  child: Container(
                                      // color: Colors.amber,
                                      child: Align(
                                    alignment: Alignment.center,
                                    child: Text(
                                      getLang(context, "Workshop Consult"),
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize:
                                              SizeConfig.textMultiplier! * 2.5,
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
                                crossAxisAlignment: CrossAxisAlignment.center,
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
                                                    Icons.build_circle_rounded,
                                                    size: SizeConfig
                                                            .imageSizeMultiplier! *
                                                        12,
                                                    color: Colors.red,
                                                  ),
                                                ),
                                              ),
                                            ),

                                            onTap: () {
                                              Navigator.of(context).push(
                                                  MaterialPageRoute(
                                                      builder: (context) =>
                                                          NewJob()));
                                              //  print("am here");
                                              //  EnterNumberDialog(context);
                                              //Navigator.of(context).push(MaterialPageRoute(
                                              //    builder: (context) => Ecom()));
                                            }, //Container
                                          ),
                                          Container(
                                              width:
                                                  SizeConfig.widthMultiplier! *
                                                      25,
                                              height:
                                                  SizeConfig.heightMultiplier! *
                                                      10,
                                              alignment: Alignment.center,
                                              child: Column(children: [
                                                Align(
                                                  alignment: Alignment.center,
                                                  child: Text(
                                                    getLang(context, "New job"),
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
                                        print("am here");
                                        //  EnterNumberDialog(context);
                                        //Navigator.of(context).push(MaterialPageRoute(
                                        //    builder: (context) => Ecom()));
                                      },
                                    ),
                                  ),
                                  Expanded(
                                    child: Container(
                                        //  color: Colors.blue,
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
                                            width: SizeConfig.widthMultiplier! *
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
                                                  Icons.query_builder_rounded,
                                                  size: SizeConfig
                                                          .imageSizeMultiplier! *
                                                      12,
                                                  color: Colors.red,
                                                ),
                                              ),
                                            ),
                                          ),
                                          onTap: () async {
                                            print("am here");
                                            showDialog(
                                                // The user CANNOT close this dialog  by pressing outsite it
                                                barrierDismissible: false,
                                                context: context,
                                                builder: (_) {
                                                  return Dialog(
                                                    // The background color
                                                    backgroundColor:
                                                        Colors.white,
                                                    child: Padding(
                                                      padding: const EdgeInsets
                                                              .symmetric(
                                                          vertical: 20),
                                                      child: Column(
                                                        mainAxisSize:
                                                            MainAxisSize.min,
                                                        children: const [
                                                          // The loading indicator
                                                          CircularProgressIndicator(
                                                              color:
                                                                  Colors.red),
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
                                            final response = await http.get(
                                              Uri.parse(
                                                  'http://mse.mahgoubsons.com/maintenance_job_service_statuses/get_maintenance_job_service_statuses'),
                                              headers: {
                                                "TRONGATETOKEN": token!,
                                              },
                                            ).then((http.Response e) async {
                                              print(
                                                  "response.statusCode ${e.statusCode}");
                                              await Future.delayed(
                                                      const Duration(
                                                          seconds: 3))
                                                  .then((value) {
                                                Navigator.of(context).pop();
                                                if (e.statusCode == 200) {
                                                  print(
                                                      "e.statusCode ${e.statusCode} ${json.decode(e.body)} ${e.body.toString()}");
                                                  List<ServiceStatusClass>
                                                      service = [];
                                                  var values =
                                                      json.decode(e.body);
                                                  if (values.length > 0) {
                                                    for (int i = 0;
                                                        i < values.length;
                                                        i++) {
                                                      if (values[i] != null) {
                                                        Map<String, dynamic>
                                                            map = values[i];
                                                        service.add(
                                                            ServiceStatusClass
                                                                .fromJson(map));
                                                      }
                                                    }
                                                    Navigator.of(context).push(
                                                        MaterialPageRoute(
                                                            builder:
                                                                (context) =>
                                                                    pendingJob(
                                                                      service:
                                                                          service,
                                                                    )));
                                                  } else {
                                                    Fluttertoast.showToast(
                                                        msg: lang == 'en'
                                                            ? "NO records found"
                                                            : "لا يوجد بيانات ",
                                                        toastLength:
                                                            Toast.LENGTH_LONG,
                                                        gravity:
                                                            ToastGravity.CENTER,
                                                        timeInSecForIosWeb: 1,
                                                        backgroundColor:
                                                            Colors.black,
                                                        textColor: Colors.white,
                                                        fontSize: 16.0);
                                                  }
                                                } else {
                                                  Fluttertoast.showToast(
                                                      msg: lang == 'en'
                                                          ? "NO records found"
                                                          : "لا يوجد بيانات ",
                                                      toastLength:
                                                          Toast.LENGTH_LONG,
                                                      gravity:
                                                          ToastGravity.CENTER,
                                                      timeInSecForIosWeb: 1,
                                                      backgroundColor:
                                                          Colors.black,
                                                      textColor: Colors.white,
                                                      fontSize: 16.0);
                                                }
                                              });
                                            });
                                          },
                                        ),
                                        Container(
                                          alignment: Alignment.center,
                                          child: Text(
                                            getLang(context, "Jobs status"),
                                            style: TextStyle(
                                                color: Colors.black,
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        1.8,
                                                fontWeight: FontWeight.normal,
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
                                                    Icons.add_task_rounded,
                                                    size: SizeConfig
                                                            .imageSizeMultiplier! *
                                                        12,
                                                    color: Colors.red,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            onTap: () {
                                              print("am here");
                                              Navigator.of(context).push(
                                                  MaterialPageRoute(
                                                      builder: (context) =>
                                                          trainingForm()));
                                            }),
                                        Container(
                                          alignment: Alignment.center,
                                          child: Text(
                                            getLang(
                                                context, "Training request"),
                                            style: TextStyle(
                                                color: Colors.black,
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        1.8,
                                                fontWeight: FontWeight.normal,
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
                          // color: Colors.red,
                          height: SizeConfig.heightMultiplier! * 20,
                          child: Row(
                              mainAxisAlignment: MainAxisAlignment
                                  .start, //Center Row contents horizontally,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Container(
                                      padding: EdgeInsets.only(
                                          left: SizeConfig.widthMultiplier! *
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
                                                    Icons.calculate,
                                                    size: SizeConfig
                                                            .imageSizeMultiplier! *
                                                        12,
                                                    color: Colors.red,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            onTap: () async {
                                              // http://mse.mahgoubsons.com/api/get/machineryitems
                                              showDialog(
                                                  // The user CANNOT close this dialog  by pressing outsite it
                                                  barrierDismissible: false,
                                                  context: context,
                                                  builder: (_) {
                                                    return Dialog(
                                                      // The background color
                                                      backgroundColor:
                                                          Colors.white,
                                                      child: Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                    .symmetric(
                                                                vertical: 20),
                                                        child: Column(
                                                          mainAxisSize:
                                                              MainAxisSize.min,
                                                          children: [
                                                            // The loading indicator
                                                            CircularProgressIndicator(
                                                                color:
                                                                    Colors.red),
                                                            SizedBox(
                                                              height: 15,
                                                            ),
                                                            // Some text
                                                            Text(lang == 'en'
                                                                ? "Wait..."
                                                                : "انتظر..."),
                                                          ],
                                                        ),
                                                      ),
                                                    );
                                                  });
                                              final response = await http.get(
                                                Uri.parse(
                                                    'http://mse.mahgoubsons.com/api/get/machineryitems'),
                                              );

                                              await Future.delayed(
                                                      const Duration(
                                                          seconds: 1))
                                                  .then((value) {
                                                Navigator.of(context).pop();
                                                if (response.statusCode ==
                                                    200) {
                                                  List<productMachinery> Menue =
                                                      [];
                                                  var values = json
                                                      .decode(response.body);
                                                  //  print("am here ${values.toString()}");
                                                  if (values.length > 0) {
                                                    for (int i = 0;
                                                        i < values.length;
                                                        i++) {
                                                      Map<String, dynamic> map =
                                                          values[i];
                                                      print(
                                                          "values[i] ${values[i]}");
                                                      Menue.add(productMachinery
                                                          .fromJson(map));
                                                      print(
                                                          "url_string ${Menue[i].prodengname}");
                                                    }
                                                    EnterKmDialog(
                                                        context, Menue);
                                                  }
                                                } else {
                                                  Navigator.of(context).pop();
                                                  setState(() {
                                                    _absorbing = true;
                                                  });
                                                  Fluttertoast.showToast(
                                                          msg: lang == 'en'
                                                              ? "Try again later"
                                                              : "نرجو المحاولة مرتا أخرى",
                                                          toastLength: Toast
                                                              .LENGTH_SHORT,
                                                          gravity: ToastGravity
                                                              .CENTER,
                                                          timeInSecForIosWeb: 1,
                                                          backgroundColor:
                                                              Colors.black,
                                                          textColor:
                                                              Colors.white,
                                                          fontSize: 16.0)
                                                      .whenComplete(() {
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
                                              });
                                            },
                                          ),
                                          Container(
                                              //  color: Colors.red,
                                              // alignment: Alignment.centerLeft,
                                              padding: EdgeInsets.only(
                                                  left: lang == 'en'
                                                      ? SizeConfig
                                                              .widthMultiplier! *
                                                          5
                                                      : 0,
                                                  right: lang == 'ar'
                                                      ? SizeConfig
                                                              .widthMultiplier! *
                                                          7
                                                      : 0),
                                              child: Column(children: [
                                                Text(
                                                  lang == 'en'
                                                      ? "Maintenance \n Calculator"
                                                      : 'حاسبة الصيانة',
                                                  style: TextStyle(
                                                      color: Colors.black,
                                                      fontSize: SizeConfig
                                                              .textMultiplier! *
                                                          2,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                      fontFamily: 'Arial'),
                                                ),
                                              ])),
                                        ],
                                      )),
                                )
                              ]))),
                ]),
          ),
        ),
      ),
    );
  }

  Future<void> EnterKmDialog(
      BuildContext context, List<productMachinery> MenueList) async {
    var yourFocus = FocusNode();
    ;
    final GlobalKey dropdownKey = GlobalKey();
    String? selectedValue;
    TextEditingController _textFieldController = TextEditingController();
    SnackBar snackBar = SnackBar(
      content: Text(getLang(context, 'the field is empty')),
    );
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
            builder: (BuildContext context, StateSetter setState) {
          return SingleChildScrollView(
              padding: EdgeInsets.only(
                  top: yourFocus.hasFocus
                      ? MediaQuery.of(context).size.height / 2 -
                          250 // adjust values according to your need
                      : MediaQuery.of(context).size.height / 2 -
                          130), // adjust values according to your need
              child: AlertDialog(
                content: Container(
                    //  margin: MediaQuery.of(context).viewInsets,
                    width: SizeConfig.widthMultiplier! * 80,
                    height: SizeConfig.heightMultiplier! * 23,
                    decoration: new BoxDecoration(
                      //  shape: BoxShape.rectangle,
                      color: const Color(0xFFFFFF),
                      borderRadius: new BorderRadius.all(Radius.circular(32.0)),
                    ),
                    child: Column(
                      children: [
                        Container(
                          alignment: lang == 'en'
                              ? Alignment.centerLeft
                              : Alignment.centerRight,
                          child: Text(
                              lang == 'en'
                                  ? "Select the machinery"
                                  : "اختار الآليه",
                              style: TextStyle(
                                  fontSize: SizeConfig.textMultiplier! * 1.7)),
                        ),
                        SizedBox(height: SizeConfig.heightMultiplier),
                        Row(
                            mainAxisAlignment: MainAxisAlignment
                                .start, //Center Row contents horizontally,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(
                                  child: Container(
                                padding: EdgeInsets.only(
                                    left: SizeConfig.widthMultiplier! * 2,
                                    right: SizeConfig.widthMultiplier! * 2),
                                height: SizeConfig.heightMultiplier! * 7,
                                width: SizeConfig.widthMultiplier! * 80,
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
                                    Expanded(
                                      child: Container(
                                        child: DropdownButton2(
                                          key: dropdownKey,
                                          isExpanded: true,
                                          underline: SizedBox.shrink(),
                                          hint: Row(
                                            children: [
                                              Expanded(
                                                flex: 5,
                                                child: Text(
                                                  getLang(context, "Select"),
                                                  style: TextStyle(
                                                      color: Color(0xff707070),
                                                      fontSize: SizeConfig
                                                              .textMultiplier! *
                                                          1.5,
                                                      fontWeight:
                                                          FontWeight.normal),
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              ),
                                            ],
                                          ),
                                          dropdownWidth:
                                              SizeConfig.widthMultiplier! * 50,
                                          items: MenueList.map((item) =>
                                              DropdownMenuItem<String>(
                                                value: item.id,
                                                child: Text(
                                                  lang == 'en'
                                                      ? item.prodengname
                                                      : item.prodaraname
                                                                  .length >
                                                              0
                                                          ? item.prodaraname
                                                          : item.prodengname,
                                                  style: TextStyle(
                                                    fontSize: SizeConfig
                                                            .textMultiplier! *
                                                        1.4,
                                                    fontWeight:
                                                        FontWeight.normal,
                                                    color: Color(0xff707070),
                                                  ),
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              )).toList(),
                                          value: selectedValue,
                                          onChanged: (value) {
                                            setState(() {
                                              selectedValue = value as String;
                                              print(
                                                  " selectedValue ${selectedValue}");
                                              //==machinery
                                            });
                                          },

                                          ///hide icon
                                          icon: RotatedBox(
                                            quarterTurns: lang == 'ar' ? 0 : 0,
                                            child: Icon(
                                              Icons.arrow_forward_ios_sharp,
                                              size: SizeConfig
                                                      .imageSizeMultiplier! *
                                                  2,
                                              color: Colors.white,
                                            ),
                                          ),
                                          dropdownMaxHeight: 200,

                                          dropdownDecoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(14),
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
                                    ),
                                    SizedBox(
                                      width: SizeConfig.widthMultiplier!,
                                    ),
                                    Container(
                                      width: SizeConfig.widthMultiplier! * 5,
                                      decoration: BoxDecoration(
                                        color: Colors.red,
                                        shape: BoxShape.circle,
                                      ),
                                      child: Center(
                                        child: RotatedBox(
                                          quarterTurns: lang == 'ar' ? 3 : 1,
                                          child: Icon(
                                            Icons.arrow_forward_ios_sharp,
                                            size: SizeConfig
                                                    .imageSizeMultiplier! *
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
                                            element
                                                .visitChildElements((element) {
                                              Actions.invoke(element,
                                                  const ActivateIntent());
                                            });
                                          }
                                        });
                                      }
                                    });
                                  },
                                ),
                              ))
                            ]),
                        SizedBox(
                          height: SizeConfig.heightMultiplier! * 2,
                        ),
                        TextFormField(
                          focusNode: yourFocus,
                          controller: _textFieldController,
                          decoration: new InputDecoration(
                              labelText:
                                  getLang(context, "Enter Machinery Hours"),
                              labelStyle: TextStyle(
                                  fontFamily: 'Arial',
                                  fontSize: SizeConfig.textMultiplier! * 1.2,
                                  color: Color(0xff707071))),
                          keyboardType: TextInputType.number,
                        ),
                      ],
                    )),
                title: Text(getLang(context, 'Maintenance Calculator'),
                    style: TextStyle(
                        fontFamily: "Arial",
                        fontSize: SizeConfig.textMultiplier! * 2,
                        color: Colors.grey)),
                actions: <Widget>[
                  InkWell(
                    child: Container(
                      height: SizeConfig.heightMultiplier! * 5,
                      width: SizeConfig.widthMultiplier! * 100,
                      decoration: BoxDecoration(
                        color: Color(0xffEA2127),
                        borderRadius: BorderRadius.circular(40),
                      ),
                      child: Center(
                        child: Text(
                          "${getLang(context, "Continue")}",
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: SizeConfig.textMultiplier! * 2,
                              fontWeight: FontWeight.normal,
                              fontFamily: 'Arial'),
                        ),
                      ),
                    ),
                    onTap: () async {
                      if (_textFieldController.text.isNotEmpty &&
                          selectedValue != null) {
                        ///maintenance_calculators/maintenance_calculators_api
                        await http
                            .post(
                                Uri.parse(
                                    'http://mse.mahgoubsons.com/maintenance_calculators/maintenance_calculators_api'),
                                headers: {
                                  "TRONGATETOKEN": token!,
                                },
                                body: json.encode(
                                  {
                                    "tractorid":
                                        MenueList[int.parse(selectedValue!) - 1]
                                            .prodcode,
                                    "machinery_hours":
                                        _textFieldController.text,
                                  },
                                ))
                            .then((http.Response e) {
                          print("response ${e.statusCode}  ${e.body}");
                          if (e.statusCode == 200) {
                            List<MaintinanceCalculatioClass> service = [];
                            var values = json.decode(e.body);
                            if (values['status']) {
                              print("am here ${values['data']}");
                              Map<String, dynamic> map = values['data'];
                              service.add(
                                  MaintinanceCalculatioClass.fromJson(map));

                              Navigator.of(context).pushAndRemoveUntil(
                                  MaterialPageRoute(
                                      builder: (context) => serviceReq(
                                            service: service[0],
                                          )),
                                  (route) => false);
                            } else {
                              setState(() {
                                _absorbing = true;
                              });
                              Fluttertoast.showToast(
                                      msg: lang == 'en'
                                          ? "No calculation found"
                                          : "لا يوجد بيانات",
                                      toastLength: Toast.LENGTH_LONG,
                                      gravity: ToastGravity.CENTER,
                                      timeInSecForIosWeb: 1,
                                      backgroundColor: Colors.black,
                                      textColor: Colors.white,
                                      fontSize: 16.0)
                                  .whenComplete(() {
                                setState(() {
                                  _absorbing = false;
                                  Navigator.of(context).pop();
                                });
                              });
                            }

                            // print(" basket.length ${service.first.tracaraname}");

                          } else {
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
                                Navigator.of(context).pop();
                                Navigator.of(context).pushAndRemoveUntil(
                                    MaterialPageRoute(
                                        builder: (context) => Dash()),
                                    (route) => false);
                              });
                            });
                          }
                        });
                      } else {
                        Navigator.of(context).pop();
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
                                backgroundColor: Colors.black,
                                textColor: Colors.white,
                                fontSize: 16.0)
                            .whenComplete(() {
                          setState(() {
                            _absorbing = false;
                            Navigator.of(context).pushAndRemoveUntil(
                                MaterialPageRoute(
                                    builder: (context) => WorkShop()),
                                (route) => false);
                          });
                        });
                      }
                    }, //BoxDecoration
                  ),
                  SizedBox(
                    height: SizeConfig.heightMultiplier! * 1.5,
                  ),
                  InkWell(
                    child: Container(
                      height: SizeConfig.heightMultiplier! * 5,
                      width: SizeConfig.widthMultiplier! * 100,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(40),
                        border: Border.all(
                          color: Color(0xffEA2127),
                        ),
                      ),
                      child: Center(
                        child: Text(
                          "${getLang(context, "Cancle")}",
                          style: TextStyle(
                              color: Colors.red,
                              fontSize: SizeConfig.textMultiplier! * 2,
                              fontWeight: FontWeight.normal,
                              fontFamily: 'Arial'),
                        ),
                      ),
                    ),
                    onTap: () {
                      Navigator.of(context).pop();
                    }, //BoxDecoration
                  ),
                ],
              ));
        });
      },
    );
  }
}
