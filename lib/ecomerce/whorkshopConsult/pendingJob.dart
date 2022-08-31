import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:mse/Dash.dart';
import 'package:mse/applocal.dart';
import 'package:mse/classe/serviceStatus.dart';
import 'package:mse/closedart.dart';
import 'package:mse/config.dart';
import 'package:mse/ecomerce/whorkshopConsult/workshopMenu.dart';
import 'package:mse/main.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:io';

import 'package:mse/registrationDetails.dart';

class pendingJob extends StatefulWidget {
  List<ServiceStatusClass> service;
  pendingJob({required this.service, Key? key}) : super(key: key);

  @override
  State<pendingJob> createState() => _pendingJobState();
}

class _pendingJobState extends State<pendingJob> {
  TextEditingController date = TextEditingController();
  TextEditingController job = TextEditingController();
  TextEditingController description = TextEditingController();
  int charLengthIntrest = 0;
  var lang;
  int charLength = 0;
  var _JobStatus = 1;
  List<ServiceStatusClass> Pendding = [];
  List<ServiceStatusClass> Close = [];
  List<ServiceStatusClass> Open = [];
  bool loaded = false;

  _onChangedIntrest(String value) {
    setState(() {
      charLength = value.length;
    });
  }

  @override
  void initState() {
    super.initState();
    setState(() {
      lang = mySharedPreferences!.getString('lang');
      date.text = "12/8/2022";
      job.text = "job to do";
      description.text = "job to do  job to do job to do job to do ";
      print("length ${widget.service.length}");
      for (int i = 0; i < widget.service.length; i++) {
        if (widget.service[i].servicestatus == "Service Open") {
          Open.add(widget.service[i]);
        } else {
          if (widget.service[i].servicestatus == "Service Closed") {
            Close.add(widget.service[i]);
          } else {
            Pendding.add(widget.service[i]);
          }
        }
      }
      print(
          "length of third status ${Pendding.length}  close ${Close.length}  open ${Open.length}");
      setState(() {
        loaded = true;
      });
    });
  }

  Widget build(BuildContext context) {
    return WillPopScope(
        onWillPop: new closeDart(context).onBackPressed,
        child: Scaffold(
          appBar: AppBar(
              toolbarHeight: 100,
              elevation: 0,
              backgroundColor: Colors.white,
              automaticallyImplyLeading: false,
              title: Directionality(
                //textDirection: TextDirection.LTR,
                textDirection: TextDirection.ltr,
                child: Container(
                  //  margin: EdgeInsets.only(top: SizeConfig.heightMultiplier! * 1.5),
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
                            "${getLang(context, "Services status")}",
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
          bottomSheet: InkWell(
            child: Row(
                mainAxisAlignment: MainAxisAlignment
                    .center, //Center Row contents horizontally,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    margin: EdgeInsets.symmetric(
                        vertical: SizeConfig.heightMultiplier! * 2),
                    height: SizeConfig.heightMultiplier! * 7,
                    width: SizeConfig.widthMultiplier! * 90,
                    decoration: BoxDecoration(
                      color: Color(0xffEA2127),
                      borderRadius: BorderRadius.circular(40),
                    ),
                    child: Center(
                      child: Text(
                        "${getLang(context, "Home")}",
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: SizeConfig.textMultiplier! * 2,
                            fontWeight: FontWeight.normal,
                            fontFamily: 'Arial'),
                      ),
                    ),
                  ),
                ]),
            onTap: () {
              Navigator.of(context)
                  .push(MaterialPageRoute(builder: (context) => Dash()));
            },
          ),
          resizeToAvoidBottomInset: false,
          body: Container(
            //  color: Colors.blue,
            padding: EdgeInsets.only(
              top: SizeConfig.heightMultiplier!,
              left: SizeConfig.widthMultiplier! * 5,
              right: SizeConfig.widthMultiplier! * 5,
              bottom: SizeConfig.heightMultiplier!,
            ),
            height: SizeConfig.heightMultiplier! * 100,
            width: SizeConfig.widthMultiplier! * 100,
            child: loaded
                ? Column(
                    mainAxisAlignment: MainAxisAlignment
                        .start, //Center Column contents vertically,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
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
                                  getLang(context, "Job Status"),
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontSize: SizeConfig.textMultiplier! * 2,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: 'Arial'),
                                ),
                              ))
                            ]),
                        SizedBox(
                          height: SizeConfig.heightMultiplier!,
                        ),
                        Expanded(
                          child: Row(
                              mainAxisAlignment: MainAxisAlignment
                                  .start, //Center Row contents horizontally,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SizedBox(
                                  width: SizeConfig.widthMultiplier!,
                                ),
                                InkWell(
                                    child: Container(
                                      height: SizeConfig.heightMultiplier! * 8,
                                      //margin: EdgeInsets.all(2),
                                      //  padding:
                                      //     EdgeInsets.symmetric(horizontal: 4),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment
                                            .start, //Center Row contents horizontally,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Align(
                                            alignment: Alignment.center,
                                            child: Container(
                                              width:
                                                  SizeConfig.widthMultiplier! *
                                                      2,
                                              height:
                                                  SizeConfig.heightMultiplier! *
                                                      2,
                                              child: Radio(
                                                value: 1,
                                                groupValue: _JobStatus,
                                                activeColor: Colors.red,
                                                onChanged: (value) {
                                                  setState(() {
                                                    _JobStatus = 1;
                                                  });
                                                },
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                              width:
                                                  SizeConfig.widthMultiplier! *
                                                      4),
                                          Container(
                                            alignment: lang == 'ar'
                                                ? Alignment.centerRight
                                                : Alignment.centerLeft,
                                            //  alignment: Alignment
                                            //   .centerLeft,
                                            width: SizeConfig.widthMultiplier! *
                                                20,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    5,
                                            child: Text(
                                              getLang(context, "Pending"),
                                              style: TextStyle(
                                                  color: Colors.black,
                                                  fontSize: SizeConfig
                                                          .textMultiplier! *
                                                      1.2,
                                                  fontWeight: FontWeight.normal,
                                                  fontFamily: 'Arial'),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    onTap: () {
                                      setState(() {
                                        _JobStatus = 1;
                                      });
                                    }),
                                InkWell(
                                    child: Container(
                                      height: SizeConfig.heightMultiplier! * 8,
                                      /*  margin: EdgeInsets.all(2),
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 4),*/
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment
                                            .start, //Center Row contents horizontally,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Container(
                                            width:
                                                SizeConfig.widthMultiplier! * 2,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    2,
                                            child: Radio(
                                              activeColor: Colors.red,
                                              value: 2,
                                              groupValue: _JobStatus,
                                              onChanged: (value) {
                                                setState(() {
                                                  _JobStatus = 2;
                                                });
                                              },
                                            ),
                                          ),
                                          SizedBox(
                                              width:
                                                  SizeConfig.widthMultiplier! *
                                                      4),
                                          Container(
                                            alignment: lang == 'ar'
                                                ? Alignment.centerRight
                                                : Alignment.centerLeft,
                                            width: SizeConfig.widthMultiplier! *
                                                20,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    5,
                                            child: Text(
                                              getLang(context, "Close"),
                                              style: TextStyle(
                                                  color: Colors.black,
                                                  fontSize: SizeConfig
                                                          .textMultiplier! *
                                                      1.2,
                                                  fontWeight: FontWeight.normal,
                                                  fontFamily: 'Arial'),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    onTap: () {
                                      setState(() {
                                        _JobStatus = 2;
                                      });
                                    }),
                                InkWell(
                                    child: Container(
                                      height: SizeConfig.heightMultiplier! * 8,
                                      /*  margin: EdgeInsets.all(2),
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 4),*/
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment
                                            .start, //Center Row contents horizontally,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Container(
                                            width:
                                                SizeConfig.widthMultiplier! * 2,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    2,
                                            child: Radio(
                                              activeColor: Colors.red,
                                              value: 3,
                                              groupValue: _JobStatus,
                                              onChanged: (value) {
                                                setState(() {
                                                  _JobStatus = 3;
                                                });
                                              },
                                            ),
                                          ),
                                          SizedBox(
                                              width:
                                                  SizeConfig.widthMultiplier! *
                                                      4),
                                          Container(
                                            alignment: lang == 'ar'
                                                ? Alignment.centerRight
                                                : Alignment.centerLeft,
                                            width: SizeConfig.widthMultiplier! *
                                                20,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    5,
                                            child: Text(
                                              getLang(context, "Open"),
                                              style: TextStyle(
                                                  color: Colors.black,
                                                  fontSize: SizeConfig
                                                          .textMultiplier! *
                                                      1.2,
                                                  fontWeight: FontWeight.normal,
                                                  fontFamily: 'Arial'),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    onTap: () {
                                      setState(() {
                                        _JobStatus = 3;
                                      });
                                    }),
                              ]),
                        ),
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
                                padding: EdgeInsets.only(
                                    left: SizeConfig.widthMultiplier! * 2.5),
                                //  color: Colors.red,
                                // alignment: Alignment.centerLeft,
                                child: RichText(
                                  text: TextSpan(
                                    text: getLang(context, "You have"),
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize:
                                            SizeConfig.textMultiplier! * 2.2,
                                        fontWeight: FontWeight.bold,
                                        fontFamily: 'Arial'),
                                    children: <TextSpan>[
                                      TextSpan(
                                        text: _JobStatus == 1
                                            ? Pendding.length.toString()
                                            : _JobStatus == 2
                                                ? Close.length.toString()
                                                : Open.length.toString(),
                                        style: TextStyle(
                                            color: Colors.red,
                                            fontSize:
                                                SizeConfig.textMultiplier! * 2,
                                            fontWeight: FontWeight.bold,
                                            fontFamily: "Arial"),
                                        children: <TextSpan>[
                                          TextSpan(
                                            text: getLang(context, "records"),
                                            style: TextStyle(
                                                color: Colors.black,
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        2,
                                                fontWeight: FontWeight.bold,
                                                fontFamily: "Arial"),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ))
                            ]),
                        SizedBox(
                          height: SizeConfig.heightMultiplier! * 1.5,
                        ),
                        Container(
                            // color: Colors.yellow,
                            height: SizeConfig.heightMultiplier! * 50,
                            margin: EdgeInsets.only(bottom: 10),
                            child: LayoutBuilder(builder: (BuildContext context,
                                    BoxConstraints viewportConstraints) {
                              return SingleChildScrollView(
                                child: ConstrainedBox(
                                    constraints: BoxConstraints(
                                        minHeight:
                                            viewportConstraints.maxHeight *
                                                3.5),
                                    child: Column(children: [
                                      SingleChildScrollView(
                                        child: Column(children: [
                                          GridView.builder(
                                              scrollDirection: Axis.vertical,
                                              shrinkWrap: true,
                                              physics: ScrollPhysics(),
                                              gridDelegate:
                                                  SliverGridDelegateWithFixedCrossAxisCount(
                                                crossAxisCount: 1,
                                                mainAxisExtent: SizeConfig
                                                        .heightMultiplier! *
                                                    35,
                                              ),
                                              itemCount: _JobStatus == 1
                                                  ? Pendding.length
                                                  : _JobStatus == 2
                                                      ? Close.length
                                                      : Open.length,
                                              itemBuilder:
                                                  (BuildContext ctx, i) {
                                                return Container(
                                                    margin: EdgeInsets.only(
                                                        top: SizeConfig
                                                                .heightMultiplier! *
                                                            2,
                                                        left: SizeConfig
                                                                .widthMultiplier! *
                                                            2.5,
                                                        right: SizeConfig
                                                                .widthMultiplier! *
                                                            2.5),
                                                    decoration: BoxDecoration(
                                                      color: Color(0xffe2e2e2),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              15),
                                                      border: Border.all(
                                                        color:
                                                            Color(0xffe2e2e2),
                                                      ),
                                                    ),
                                                    child: Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .center, //Center Row contents horizontally,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start, //Center Row contents vertically,
                                                        children: [
                                                          Container(
                                                              // color: Colors.red,
                                                              width: SizeConfig
                                                                      .widthMultiplier! *
                                                                  12,
                                                              height: SizeConfig
                                                                      .heightMultiplier! *
                                                                  15,
                                                              child: Padding(
                                                                padding:
                                                                    EdgeInsets
                                                                        .only(
                                                                  top: SizeConfig
                                                                          .heightMultiplier! *
                                                                      2.5,
                                                                  left: lang ==
                                                                          'en'
                                                                      ? SizeConfig
                                                                              .widthMultiplier! *
                                                                          5
                                                                      : 0,
                                                                  right: lang ==
                                                                          'ar'
                                                                      ? SizeConfig
                                                                              .widthMultiplier! *
                                                                          5
                                                                      : 0,
                                                                ),
                                                                child: Text(
                                                                  (i + 1)
                                                                      .toString(),
                                                                  style: TextStyle(
                                                                      color: Colors
                                                                          .black,
                                                                      fontSize:
                                                                          SizeConfig.textMultiplier! *
                                                                              2.5,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .bold),
                                                                ),
                                                              )),
                                                          Expanded(
                                                              child: Container(
                                                                  width: SizeConfig
                                                                          .widthMultiplier! *
                                                                      20,
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    color: Colors
                                                                        .white,
                                                                    borderRadius:
                                                                        BorderRadius
                                                                            .only(
                                                                      topRight: lang ==
                                                                              'en'
                                                                          ? Radius.circular(
                                                                              15)
                                                                          : Radius.circular(
                                                                              0),
                                                                      bottomRight: lang ==
                                                                              'en'
                                                                          ? Radius.circular(
                                                                              15)
                                                                          : Radius.circular(
                                                                              0),
                                                                      topLeft: lang ==
                                                                              'en'
                                                                          ? Radius.circular(
                                                                              0)
                                                                          : Radius.circular(
                                                                              15),
                                                                      bottomLeft: lang ==
                                                                              'en'
                                                                          ? Radius.circular(
                                                                              0)
                                                                          : Radius.circular(
                                                                              15),
                                                                    ),
                                                                    border:
                                                                        Border
                                                                            .all(
                                                                      color: Color.fromARGB(
                                                                          255,
                                                                          185,
                                                                          185,
                                                                          185),
                                                                    ),
                                                                  ),
                                                                  child: Column(
                                                                      mainAxisAlignment:
                                                                          MainAxisAlignment
                                                                              .start, //Center Row contents horizontally,
                                                                      crossAxisAlignment:
                                                                          CrossAxisAlignment
                                                                              .center, //Center Row contents vertically,
                                                                      children: [
                                                                        SizedBox(
                                                                            // <-- use a sized box and change the height
                                                                            height: SizeConfig.heightMultiplier! *
                                                                                10,
                                                                            child:
                                                                                Container(
                                                                              height: SizeConfig.heightMultiplier! * 8,
                                                                              //   color: Colors.amber,
                                                                              child: Row(
                                                                                children: <Widget>[
                                                                                  SizedBox(width: SizeConfig.widthMultiplier! * 2),
                                                                                  Text(
                                                                                    getLang(context, 'Date'),
                                                                                    style: TextStyle(color: Colors.red[800], fontSize: SizeConfig.textMultiplier! * 1.9),
                                                                                  ),
                                                                                  SizedBox(width: SizeConfig.widthMultiplier),
                                                                                  Container(
                                                                                      decoration: BoxDecoration(
                                                                                        color: Colors.white,
                                                                                        borderRadius: BorderRadius.circular(15),
                                                                                        border: Border.all(
                                                                                          color: Color(0xffe2e2e2),
                                                                                        ),
                                                                                      ),
                                                                                      child: Text(
                                                                                        _JobStatus == 1
                                                                                            ? Pendding[i].createdate.substring(0, 10)
                                                                                            : _JobStatus == 2
                                                                                                ? Close[i].createdate.substring(0, 10)
                                                                                                : Open[i].createdate.substring(0, 10),
                                                                                        style: TextStyle(color: Colors.black, fontSize: SizeConfig.textMultiplier! * 1.5, fontWeight: FontWeight.bold, fontFamily: "Arial"),
                                                                                      )),
                                                                                ],
                                                                              ),
                                                                            )),
                                                                        SizedBox(
                                                                            // <-- use a sized box and change the height
                                                                            height: SizeConfig.heightMultiplier! *
                                                                                10,
                                                                            child:
                                                                                Container(
                                                                              height: SizeConfig.heightMultiplier! * 8,
                                                                              //   color: Colors.amber,
                                                                              child: Row(
                                                                                children: <Widget>[
                                                                                  SizedBox(width: SizeConfig.widthMultiplier! * 2),
                                                                                  Text(
                                                                                    getLang(context, 'Subject'),
                                                                                    style: TextStyle(color: Colors.red[800], fontSize: SizeConfig.textMultiplier! * 1.9),
                                                                                  ),
                                                                                  SizedBox(width: SizeConfig.widthMultiplier),
                                                                                  Container(
                                                                                    decoration: BoxDecoration(
                                                                                      color: Colors.white,
                                                                                      borderRadius: BorderRadius.circular(15),
                                                                                      border: Border.all(
                                                                                        color: Color(0xffe2e2e2),
                                                                                      ),
                                                                                    ),
                                                                                    child: Text(
                                                                                      _JobStatus == 1
                                                                                          ? Pendding[i].subject
                                                                                          : _JobStatus == 2
                                                                                              ? Close[i].subject
                                                                                              : Open[i].subject,
                                                                                      maxLines: 4,
                                                                                      style: TextStyle(color: Colors.black, fontSize: SizeConfig.textMultiplier! * 1.5, fontWeight: FontWeight.bold, fontFamily: "Arial"),
                                                                                    ),
                                                                                  )
                                                                                ],
                                                                              ),
                                                                            )),
                                                                      ])))
                                                        ]));
                                              }),

                                          /* Container(
                                              margin: EdgeInsets.only(
                                                  top: SizeConfig
                                                          .heightMultiplier! *
                                                      2,
                                                  left: SizeConfig
                                                          .widthMultiplier! *
                                                      2,
                                                  right: SizeConfig
                                                          .widthMultiplier! *
                                                      2),
                                              //  color: Colors.blue,
                                              height: (_JobStatus == 1)
                                                  ? SizeConfig
                                                          .heightMultiplier! *
                                                      55
                                                  : SizeConfig
                                                          .heightMultiplier! *
                                                      35,
                                              decoration: BoxDecoration(
                                                color: Color(0xffe2e2e2),
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                                border: Border.all(
                                                  color: Color(0xffe2e2e2),
                                                ),
                                              ),
                                              child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .center, //Center Row contents horizontally,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment
                                                          .start, //Center Row contents vertically,
                                                  children: [
                                                    Container(
                                                        // color: Colors.red,
                                                        width: SizeConfig
                                                                .widthMultiplier! *
                                                            12,
                                                        height: SizeConfig
                                                                .heightMultiplier! *
                                                            15,
                                                        child: Padding(
                                                          padding:
                                                              EdgeInsets.only(
                                                            top: SizeConfig
                                                                    .heightMultiplier! *
                                                                2.5,
                                                            left: lang == 'en'
                                                                ? SizeConfig
                                                                        .widthMultiplier! *
                                                                    5
                                                                : 0,
                                                            right: lang == 'ar'
                                                                ? SizeConfig
                                                                        .widthMultiplier! *
                                                                    5
                                                                : 0,
                                                          ),
                                                          child: Text(
                                                            "1",
                                                            style: TextStyle(
                                                                color: Colors
                                                                    .black,
                                                                fontSize: SizeConfig
                                                                        .textMultiplier! *
                                                                    2.5,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold),
                                                          ),
                                                        )),
                                                    Expanded(
                                                      child: Container(
                                                        width: SizeConfig
                                                                .widthMultiplier! *
                                                            20,
                                                        decoration:
                                                            BoxDecoration(
                                                          color: Colors.white,
                                                          borderRadius:
                                                              BorderRadius.only(
                                                            topRight: lang ==
                                                                    'en'
                                                                ? Radius
                                                                    .circular(
                                                                        15)
                                                                : Radius
                                                                    .circular(
                                                                        0),
                                                            bottomRight: lang ==
                                                                    'en'
                                                                ? Radius
                                                                    .circular(
                                                                        15)
                                                                : Radius
                                                                    .circular(
                                                                        0),
                                                            topLeft: lang ==
                                                                    'en'
                                                                ? Radius
                                                                    .circular(0)
                                                                : Radius
                                                                    .circular(
                                                                        15),
                                                            bottomLeft: lang ==
                                                                    'en'
                                                                ? Radius
                                                                    .circular(0)
                                                                : Radius
                                                                    .circular(
                                                                        15),
                                                          ),
                                                          border: Border.all(
                                                            color:
                                                                Color.fromARGB(
                                                                    255,
                                                                    185,
                                                                    185,
                                                                    185),
                                                          ),
                                                        ),
                                                        child: Column(
                                                            children: [
                                                              SizedBox(
                                                                height: SizeConfig
                                                                        .heightMultiplier! *
                                                                    1.5,
                                                              ),
                                                              SizedBox(
                                                                  // <-- use a sized box and change the height
                                                                  height: SizeConfig
                                                                          .heightMultiplier! *
                                                                      15,
                                                                  child:
                                                                      Container(
                                                                    height:
                                                                        SizeConfig.heightMultiplier! *
                                                                            15,

                                                                    //   color: Colors.amber,
                                                                    child:
                                                                        Stack(
                                                                      children: <
                                                                          Widget>[
                                                                        Container(
                                                                          margin:
                                                                              EdgeInsets.symmetric(horizontal: 5),
                                                                          padding:
                                                                              const EdgeInsets.only(top: 10),
                                                                          child:
                                                                              TextField(
                                                                            style:
                                                                                TextStyle(color: Colors.grey, fontSize: SizeConfig.textMultiplier! * 1.9),
                                                                            readOnly:
                                                                                true,
                                                                            textAlign:
                                                                                TextAlign.center,
                                                                            controller:
                                                                                date,
                                                                            //  focusNode: focusNode,
                                                                            decoration:
                                                                                InputDecoration(
                                                                              focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(30)), borderSide: BorderSide(color: Colors.red)),
                                                                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                        Align(
                                                                          alignment:
                                                                              Alignment.topCenter,
                                                                          child:
                                                                              Container(
                                                                            color:
                                                                                Colors.white,
                                                                            child:
                                                                                Padding(
                                                                              padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                                                              child: Text(
                                                                                getLang(context, 'Date'),
                                                                                style: TextStyle(color: Colors.red[800], fontSize: SizeConfig.textMultiplier! * 1.9),
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  )),
                                                              //=========================
                                                              Row(children: [
                                                                Expanded(
                                                                    child:
                                                                        Container(
                                                                  margin: EdgeInsets
                                                                      .symmetric(
                                                                          horizontal:
                                                                              5),

                                                                  height: SizeConfig
                                                                          .heightMultiplier! *
                                                                      15,
                                                                  //   color: Colors.amber,
                                                                  child: Stack(
                                                                    children: <
                                                                        Widget>[
                                                                      Container(
                                                                        padding:
                                                                            const EdgeInsets.only(top: 10),
                                                                        child:
                                                                            TextField(
                                                                          readOnly:
                                                                              true,
                                                                          textAlign:
                                                                              TextAlign.center,
                                                                          style: TextStyle(
                                                                              color: Colors.grey,
                                                                              fontSize: SizeConfig.textMultiplier! * 1.9),
                                                                          controller:
                                                                              job,
                                                                          //  focusNode: focusNode,
                                                                          decoration:
                                                                              InputDecoration(
                                                                            focusedBorder:
                                                                                OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(30)), borderSide: BorderSide(color: Colors.red)),
                                                                            border:
                                                                                OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                      Align(
                                                                        alignment:
                                                                            Alignment.topCenter,
                                                                        child:
                                                                            Container(
                                                                          color:
                                                                              Colors.white,
                                                                          child:
                                                                              Padding(
                                                                            padding:
                                                                                const EdgeInsets.symmetric(horizontal: 8.0),
                                                                            child:
                                                                                Text(
                                                                              getLang(context, 'Job'),
                                                                              style: TextStyle(color: Colors.red[800], fontSize: SizeConfig.textMultiplier! * 1.9),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                )),
                                                              ]),
                                                              //======================
                                                              if (_JobStatus ==
                                                                  1)
                                                                Row(children: [
                                                                  Expanded(
                                                                      child:
                                                                          Container(
                                                                    margin: EdgeInsets
                                                                        .symmetric(
                                                                            horizontal:
                                                                                5),
                                                                    height:
                                                                        SizeConfig.heightMultiplier! *
                                                                            20,

                                                                    //   color: Colors.amber,
                                                                    child:
                                                                        Stack(
                                                                      children: <
                                                                          Widget>[
                                                                        Container(
                                                                          padding:
                                                                              const EdgeInsets.only(top: 10),
                                                                          child:
                                                                              TextField(
                                                                            style:
                                                                                TextStyle(color: Colors.grey, fontSize: SizeConfig.textMultiplier! * 1.9),
                                                                            readOnly:
                                                                                true,
                                                                            maxLines:
                                                                                4,
                                                                            maxLength:
                                                                                400,
                                                                            onChanged:
                                                                                _onChangedIntrest,
                                                                            textAlign:
                                                                                TextAlign.center,
                                                                            controller:
                                                                                description,
                                                                            //  focusNode: focusNode,
                                                                            decoration:
                                                                                InputDecoration(
                                                                              focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(30)), borderSide: BorderSide(color: Colors.red)),
                                                                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                        Align(
                                                                          alignment:
                                                                              Alignment.topCenter,
                                                                          child:
                                                                              Container(
                                                                            color:
                                                                                Colors.white,
                                                                            child:
                                                                                Padding(
                                                                              padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                                                              child: Text(
                                                                                getLang(context, 'Issue description'),
                                                                                style: TextStyle(color: Colors.red[800], fontSize: SizeConfig.textMultiplier! * 1.9),
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  )),
                                                                ]),
                                                            ]),
                                                      ),
                                                    ),
                                                  ])),
                                          //===================2
                                          Container(
                                              margin: EdgeInsets.only(
                                                  top: SizeConfig
                                                          .heightMultiplier! *
                                                      2,
                                                  left: SizeConfig
                                                          .widthMultiplier! *
                                                      2,
                                                  right: SizeConfig
                                                          .widthMultiplier! *
                                                      2),
                                              //  color: Colors.blue,
                                              height: (_JobStatus == 1)
                                                  ? SizeConfig
                                                          .heightMultiplier! *
                                                      55
                                                  : SizeConfig
                                                          .heightMultiplier! *
                                                      35,
                                              decoration: BoxDecoration(
                                                color: Color(0xffe2e2e2),
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                                border: Border.all(
                                                  color: Color(0xffe2e2e2),
                                                ),
                                              ),
                                              child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .center, //Center Row contents horizontally,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment
                                                          .start, //Center Row contents vertically,
                                                  children: [
                                                    Container(
                                                        // color: Colors.red,
                                                        width: SizeConfig
                                                                .widthMultiplier! *
                                                            12,
                                                        height: SizeConfig
                                                                .heightMultiplier! *
                                                            15,
                                                        child: Padding(
                                                          padding:
                                                              EdgeInsets.only(
                                                            top: SizeConfig
                                                                    .heightMultiplier! *
                                                                2.5,
                                                            left: lang == 'en'
                                                                ? SizeConfig
                                                                        .widthMultiplier! *
                                                                    5
                                                                : 0,
                                                            right: lang == 'ar'
                                                                ? SizeConfig
                                                                        .widthMultiplier! *
                                                                    5
                                                                : 0,
                                                          ),
                                                          child: Text(
                                                            "2",
                                                            style: TextStyle(
                                                                color: Colors
                                                                    .black,
                                                                fontSize: SizeConfig
                                                                        .textMultiplier! *
                                                                    2.5,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold),
                                                          ),
                                                        )),
                                                    Expanded(
                                                      child: Container(
                                                        width: SizeConfig
                                                                .widthMultiplier! *
                                                            20,
                                                        decoration:
                                                            BoxDecoration(
                                                          color: Colors.white,
                                                          borderRadius:
                                                              BorderRadius.only(
                                                            topRight: lang ==
                                                                    'en'
                                                                ? Radius
                                                                    .circular(
                                                                        15)
                                                                : Radius
                                                                    .circular(
                                                                        0),
                                                            bottomRight: lang ==
                                                                    'en'
                                                                ? Radius
                                                                    .circular(
                                                                        15)
                                                                : Radius
                                                                    .circular(
                                                                        0),
                                                            topLeft: lang ==
                                                                    'en'
                                                                ? Radius
                                                                    .circular(0)
                                                                : Radius
                                                                    .circular(
                                                                        15),
                                                            bottomLeft: lang ==
                                                                    'en'
                                                                ? Radius
                                                                    .circular(0)
                                                                : Radius
                                                                    .circular(
                                                                        15),
                                                          ),
                                                          border: Border.all(
                                                            color:
                                                                Color.fromARGB(
                                                                    255,
                                                                    185,
                                                                    185,
                                                                    185),
                                                          ),
                                                        ),
                                                        child: Column(
                                                            children: [
                                                              SizedBox(
                                                                height: SizeConfig
                                                                        .heightMultiplier! *
                                                                    1.5,
                                                              ),
                                                              SizedBox(
                                                                  // <-- use a sized box and change the height
                                                                  height: SizeConfig
                                                                          .heightMultiplier! *
                                                                      15,
                                                                  child:
                                                                      Container(
                                                                    height:
                                                                        SizeConfig.heightMultiplier! *
                                                                            15,

                                                                    //   color: Colors.amber,
                                                                    child:
                                                                        Stack(
                                                                      children: <
                                                                          Widget>[
                                                                        Container(
                                                                          margin:
                                                                              EdgeInsets.symmetric(horizontal: 5),
                                                                          padding:
                                                                              const EdgeInsets.only(top: 10),
                                                                          child:
                                                                              TextField(
                                                                            style:
                                                                                TextStyle(color: Colors.grey, fontSize: SizeConfig.textMultiplier! * 1.9),
                                                                            readOnly:
                                                                                true,
                                                                            textAlign:
                                                                                TextAlign.center,
                                                                            controller:
                                                                                date,
                                                                            //  focusNode: focusNode,
                                                                            decoration:
                                                                                InputDecoration(
                                                                              focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(30)), borderSide: BorderSide(color: Colors.red)),
                                                                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                        Align(
                                                                          alignment:
                                                                              Alignment.topCenter,
                                                                          child:
                                                                              Container(
                                                                            color:
                                                                                Colors.white,
                                                                            child:
                                                                                Padding(
                                                                              padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                                                              child: Text(
                                                                                getLang(context, 'Date'),
                                                                                style: TextStyle(color: Colors.red[800], fontSize: SizeConfig.textMultiplier! * 1.9),
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  )),
                                                              //=========================
                                                              Row(children: [
                                                                Expanded(
                                                                    child:
                                                                        Container(
                                                                  margin: EdgeInsets
                                                                      .symmetric(
                                                                          horizontal:
                                                                              5),

                                                                  height: SizeConfig
                                                                          .heightMultiplier! *
                                                                      15,
                                                                  //   color: Colors.amber,
                                                                  child: Stack(
                                                                    children: <
                                                                        Widget>[
                                                                      Container(
                                                                        padding:
                                                                            const EdgeInsets.only(top: 10),
                                                                        child:
                                                                            TextField(
                                                                          readOnly:
                                                                              true,
                                                                          textAlign:
                                                                              TextAlign.center,
                                                                          style: TextStyle(
                                                                              color: Colors.grey,
                                                                              fontSize: SizeConfig.textMultiplier! * 1.9),
                                                                          controller:
                                                                              job,
                                                                          //  focusNode: focusNode,
                                                                          decoration:
                                                                              InputDecoration(
                                                                            focusedBorder:
                                                                                OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(30)), borderSide: BorderSide(color: Colors.red)),
                                                                            border:
                                                                                OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                      Align(
                                                                        alignment:
                                                                            Alignment.topCenter,
                                                                        child:
                                                                            Container(
                                                                          color:
                                                                              Colors.white,
                                                                          child:
                                                                              Padding(
                                                                            padding:
                                                                                const EdgeInsets.symmetric(horizontal: 8.0),
                                                                            child:
                                                                                Text(
                                                                              getLang(context, 'Job'),
                                                                              style: TextStyle(color: Colors.red[800], fontSize: SizeConfig.textMultiplier! * 1.9),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                )),
                                                              ]),
                                                              //======================
                                                              if (_JobStatus ==
                                                                  1)
                                                                Row(children: [
                                                                  Expanded(
                                                                      child:
                                                                          Container(
                                                                    margin: EdgeInsets
                                                                        .symmetric(
                                                                            horizontal:
                                                                                5),
                                                                    height:
                                                                        SizeConfig.heightMultiplier! *
                                                                            20,

                                                                    //   color: Colors.amber,
                                                                    child:
                                                                        Stack(
                                                                      children: <
                                                                          Widget>[
                                                                        Container(
                                                                          padding:
                                                                              const EdgeInsets.only(top: 10),
                                                                          child:
                                                                              TextField(
                                                                            style:
                                                                                TextStyle(color: Colors.grey, fontSize: SizeConfig.textMultiplier! * 1.9),
                                                                            readOnly:
                                                                                true,
                                                                            maxLines:
                                                                                4,
                                                                            maxLength:
                                                                                400,
                                                                            onChanged:
                                                                                _onChangedIntrest,
                                                                            textAlign:
                                                                                TextAlign.center,
                                                                            controller:
                                                                                description,
                                                                            //  focusNode: focusNode,
                                                                            decoration:
                                                                                InputDecoration(
                                                                              focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(30)), borderSide: BorderSide(color: Colors.red)),
                                                                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                        Align(
                                                                          alignment:
                                                                              Alignment.topCenter,
                                                                          child:
                                                                              Container(
                                                                            color:
                                                                                Colors.white,
                                                                            child:
                                                                                Padding(
                                                                              padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                                                              child: Text(
                                                                                getLang(context, 'Issue description'),
                                                                                style: TextStyle(color: Colors.red[800], fontSize: SizeConfig.textMultiplier! * 1.9),
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  )),
                                                                ]),
                                                            ]),
                                                      ),
                                                    ),
                                                  ])),
                                          //===================2
                                          Container(
                                              margin: EdgeInsets.only(
                                                  top: SizeConfig
                                                          .heightMultiplier! *
                                                      2,
                                                  left: SizeConfig
                                                          .widthMultiplier! *
                                                      2,
                                                  right: SizeConfig
                                                          .widthMultiplier! *
                                                      2),
                                              //  color: Colors.blue,
                                              height: (_JobStatus == 1)
                                                  ? SizeConfig
                                                          .heightMultiplier! *
                                                      55
                                                  : SizeConfig
                                                          .heightMultiplier! *
                                                      35,
                                              decoration: BoxDecoration(
                                                color: Color(0xffe2e2e2),
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                                border: Border.all(
                                                  color: Color(0xffe2e2e2),
                                                ),
                                              ),
                                              child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .center, //Center Row contents horizontally,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment
                                                          .start, //Center Row contents vertically,
                                                  children: [
                                                    Container(
                                                        // color: Colors.red,
                                                        width: SizeConfig
                                                                .widthMultiplier! *
                                                            12,
                                                        height: SizeConfig
                                                                .heightMultiplier! *
                                                            15,
                                                        child: Padding(
                                                          padding:
                                                              EdgeInsets.only(
                                                            top: SizeConfig
                                                                    .heightMultiplier! *
                                                                2.5,
                                                            left: lang == 'en'
                                                                ? SizeConfig
                                                                        .widthMultiplier! *
                                                                    5
                                                                : 0,
                                                            right: lang == 'ar'
                                                                ? SizeConfig
                                                                        .widthMultiplier! *
                                                                    5
                                                                : 0,
                                                          ),
                                                          child: Text(
                                                            "3",
                                                            style: TextStyle(
                                                                color: Colors
                                                                    .black,
                                                                fontSize: SizeConfig
                                                                        .textMultiplier! *
                                                                    2.5,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold),
                                                          ),
                                                        )),
                                                    Expanded(
                                                      child: Container(
                                                        width: SizeConfig
                                                                .widthMultiplier! *
                                                            20,
                                                        decoration:
                                                            BoxDecoration(
                                                          color: Colors.white,
                                                          borderRadius:
                                                              BorderRadius.only(
                                                            topRight: lang ==
                                                                    'en'
                                                                ? Radius
                                                                    .circular(
                                                                        15)
                                                                : Radius
                                                                    .circular(
                                                                        0),
                                                            bottomRight: lang ==
                                                                    'en'
                                                                ? Radius
                                                                    .circular(
                                                                        15)
                                                                : Radius
                                                                    .circular(
                                                                        0),
                                                            topLeft: lang ==
                                                                    'en'
                                                                ? Radius
                                                                    .circular(0)
                                                                : Radius
                                                                    .circular(
                                                                        15),
                                                            bottomLeft: lang ==
                                                                    'en'
                                                                ? Radius
                                                                    .circular(0)
                                                                : Radius
                                                                    .circular(
                                                                        15),
                                                          ),
                                                          border: Border.all(
                                                            color:
                                                                Color.fromARGB(
                                                                    255,
                                                                    185,
                                                                    185,
                                                                    185),
                                                          ),
                                                        ),
                                                        child: Column(
                                                            children: [
                                                              SizedBox(
                                                                height: SizeConfig
                                                                        .heightMultiplier! *
                                                                    1.5,
                                                              ),
                                                              SizedBox(
                                                                  // <-- use a sized box and change the height
                                                                  height: SizeConfig
                                                                          .heightMultiplier! *
                                                                      15,
                                                                  child:
                                                                      Container(
                                                                    height:
                                                                        SizeConfig.heightMultiplier! *
                                                                            15,

                                                                    //   color: Colors.amber,
                                                                    child:
                                                                        Stack(
                                                                      children: <
                                                                          Widget>[
                                                                        Container(
                                                                          margin:
                                                                              EdgeInsets.symmetric(horizontal: 5),
                                                                          padding:
                                                                              const EdgeInsets.only(top: 10),
                                                                          child:
                                                                              TextField(
                                                                            style:
                                                                                TextStyle(color: Colors.grey, fontSize: SizeConfig.textMultiplier! * 1.9),
                                                                            readOnly:
                                                                                true,
                                                                            textAlign:
                                                                                TextAlign.center,
                                                                            controller:
                                                                                date,
                                                                            //  focusNode: focusNode,
                                                                            decoration:
                                                                                InputDecoration(
                                                                              focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(30)), borderSide: BorderSide(color: Colors.red)),
                                                                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                        Align(
                                                                          alignment:
                                                                              Alignment.topCenter,
                                                                          child:
                                                                              Container(
                                                                            color:
                                                                                Colors.white,
                                                                            child:
                                                                                Padding(
                                                                              padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                                                              child: Text(
                                                                                getLang(context, 'Date'),
                                                                                style: TextStyle(color: Colors.red[800], fontSize: SizeConfig.textMultiplier! * 1.9),
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  )),
                                                              //=========================
                                                              Row(children: [
                                                                Expanded(
                                                                    child:
                                                                        Container(
                                                                  margin: EdgeInsets
                                                                      .symmetric(
                                                                          horizontal:
                                                                              5),

                                                                  height: SizeConfig
                                                                          .heightMultiplier! *
                                                                      15,
                                                                  //   color: Colors.amber,
                                                                  child: Stack(
                                                                    children: <
                                                                        Widget>[
                                                                      Container(
                                                                        padding:
                                                                            const EdgeInsets.only(top: 10),
                                                                        child:
                                                                            TextField(
                                                                          readOnly:
                                                                              true,
                                                                          textAlign:
                                                                              TextAlign.center,
                                                                          style: TextStyle(
                                                                              color: Colors.grey,
                                                                              fontSize: SizeConfig.textMultiplier! * 1.9),
                                                                          controller:
                                                                              job,
                                                                          //  focusNode: focusNode,
                                                                          decoration:
                                                                              InputDecoration(
                                                                            focusedBorder:
                                                                                OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(30)), borderSide: BorderSide(color: Colors.red)),
                                                                            border:
                                                                                OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                      Align(
                                                                        alignment:
                                                                            Alignment.topCenter,
                                                                        child:
                                                                            Container(
                                                                          color:
                                                                              Colors.white,
                                                                          child:
                                                                              Padding(
                                                                            padding:
                                                                                const EdgeInsets.symmetric(horizontal: 8.0),
                                                                            child:
                                                                                Text(
                                                                              getLang(context, 'Job'),
                                                                              style: TextStyle(color: Colors.red[800], fontSize: SizeConfig.textMultiplier! * 1.9),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                )),
                                                              ]),
                                                              //======================
                                                              if (_JobStatus ==
                                                                  1)
                                                                Row(children: [
                                                                  Expanded(
                                                                      child:
                                                                          Container(
                                                                    margin: EdgeInsets
                                                                        .symmetric(
                                                                            horizontal:
                                                                                5),
                                                                    height:
                                                                        SizeConfig.heightMultiplier! *
                                                                            20,

                                                                    //   color: Colors.amber,
                                                                    child:
                                                                        Stack(
                                                                      children: <
                                                                          Widget>[
                                                                        Container(
                                                                          padding:
                                                                              const EdgeInsets.only(top: 10),
                                                                          child:
                                                                              TextField(
                                                                            style:
                                                                                TextStyle(color: Colors.grey, fontSize: SizeConfig.textMultiplier! * 1.9),
                                                                            readOnly:
                                                                                true,
                                                                            maxLines:
                                                                                4,
                                                                            maxLength:
                                                                                400,
                                                                            onChanged:
                                                                                _onChangedIntrest,
                                                                            textAlign:
                                                                                TextAlign.center,
                                                                            controller:
                                                                                description,
                                                                            //  focusNode: focusNode,
                                                                            decoration:
                                                                                InputDecoration(
                                                                              focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(30)), borderSide: BorderSide(color: Colors.red)),
                                                                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                        Align(
                                                                          alignment:
                                                                              Alignment.topCenter,
                                                                          child:
                                                                              Container(
                                                                            color:
                                                                                Colors.white,
                                                                            child:
                                                                                Padding(
                                                                              padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                                                              child: Text(
                                                                                getLang(context, 'Issue description'),
                                                                                style: TextStyle(color: Colors.red[800], fontSize: SizeConfig.textMultiplier! * 1.9),
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  )),
                                                                ]),
                                                            ]),
                                                      ),
                                                    ),
                                                  ])),
                                       */
                                        ]),
                                      ),
                                    ])),
                              );
                            }
                                //==================
                                )),
                        //==================
                      ])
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
        ));
  }
}
