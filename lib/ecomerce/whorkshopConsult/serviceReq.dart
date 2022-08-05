import 'package:chips_choice_null_safety/chips_choice_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:mse/Dash.dart';
import 'package:mse/applocal.dart';
import 'package:mse/classe/MaintinanceCaculaterClass.dart';
import 'package:mse/closedart.dart';
import 'package:mse/config.dart';
import 'package:mse/ecomerce/whorkshopConsult/workshopMenu.dart';

class serviceReq extends StatefulWidget {
  MaintinanceCalculatioClass service;
  serviceReq({Key? key, required this.service}) : super(key: key);

  @override
  State<serviceReq> createState() => _serviceReqState();
}

class _serviceReqState extends State<serviceReq> {
  List<String> tags = [];
  List<String> crop = [];

  @override
  void initState() {
    setState(() {
      crop = lang == 'en'
          ? widget.service.sparereqeng.split('+')
          : widget.service.sparereqara.split('+');
      print("crop lrngth ${crop.length}");
    });
    // TODO: implement initState
    super.initState();
  }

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
                  textDirection: TextDirection.ltr,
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
                              "${getLang(context, "Service Requirements")}",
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
                          vertical: SizeConfig.heightMultiplier!),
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
            body: SingleChildScrollView(
              physics: AlwaysScrollableScrollPhysics(),
              child: Container(
                  // color: Colors.blue,
                  height: SizeConfig.heightMultiplier! * 100,
                  width: SizeConfig.widthMultiplier! * 100,
                  margin: EdgeInsets.only(
                      top: SizeConfig.widthMultiplier! * 4,
                      left: SizeConfig.widthMultiplier! * 4,
                      right: SizeConfig.widthMultiplier! * 4),
                  child: Column(
                      mainAxisAlignment: MainAxisAlignment
                          .start, //Center Column contents vertically,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            Expanded(
                                child: Container(
                              alignment: Alignment.center,
                              child: Text(
                                lang == 'en'
                                    ? "Please refer to MSE branches or contact 2595 for assistance to book your service"
                                    : "يرجى الرجوع لشركة محجوب و أولاده الهندسية أو تواصل على رقم 2595",
                                style: TextStyle(
                                    fontSize: SizeConfig.textMultiplier! * 1.4),
                              ),
                            ))
                          ],
                        ),
                        SizedBox(
                          height: SizeConfig.widthMultiplier! * 5,
                        ),
                        Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Container(
                                width: SizeConfig.widthMultiplier! * 100,
                                height: SizeConfig.heightMultiplier! * 30,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  border: Border.all(color: Colors.red),
                                ),
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment
                                        .center, //Center Column contents vertically,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Container(
                                          //  color: Colors.green,
                                          height:
                                              SizeConfig.heightMultiplier! * 8,
                                          margin: EdgeInsets.all(10),
                                          child: Row(
                                              mainAxisAlignment: MainAxisAlignment
                                                  .center, //Center Row contents horizontally,
                                              crossAxisAlignment: CrossAxisAlignment
                                                  .center, //Center Row contents vertically,
                                              children: [
                                                Text(
                                                    lang == 'en'
                                                        ? "Tractor Name :"
                                                        : "اسم الجرار :",
                                                    style: TextStyle(
                                                        fontSize: SizeConfig
                                                                .textMultiplier! *
                                                            2,
                                                        fontWeight:
                                                            FontWeight.bold)),
                                                SizedBox(
                                                  width: SizeConfig
                                                          .widthMultiplier! *
                                                      2,
                                                ),
                                                Text(
                                                    lang == 'en'
                                                        ? widget
                                                            .service.tracengname
                                                        : widget.service
                                                            .tracaraname,
                                                    style: TextStyle(
                                                        fontSize: SizeConfig
                                                                .textMultiplier! *
                                                            2,
                                                        fontWeight:
                                                            FontWeight.bold)),
                                              ])),
                                      /////////////////
                                      Container(
                                          // color: Colors.amber,
                                          height:
                                              SizeConfig.heightMultiplier! * 5,
                                          margin: EdgeInsets.only(
                                              left: 10, right: 10, top: 2),
                                          child: Row(
                                              mainAxisAlignment: MainAxisAlignment
                                                  .center, //Center Row contents horizontally,
                                              crossAxisAlignment: CrossAxisAlignment
                                                  .center, //Center Row contents vertically,
                                              children: [
                                                Text(
                                                    lang == 'en'
                                                        ? "Tractor Code :"
                                                        : "رمز الجرار :",
                                                    style: TextStyle(
                                                        fontSize: SizeConfig
                                                                .textMultiplier! *
                                                            1.5,
                                                        fontWeight:
                                                            FontWeight.bold)),
                                                SizedBox(
                                                  width: SizeConfig
                                                          .widthMultiplier! *
                                                      2,
                                                ),
                                                Text(widget.service.tractorid,
                                                    style: TextStyle(
                                                        color: Colors.red,
                                                        fontSize: SizeConfig
                                                                .textMultiplier! *
                                                            1.5,
                                                        fontWeight:
                                                            FontWeight.bold)),
                                              ])),
                                      Container(
                                          //  color: Colors.green,
                                          height:
                                              SizeConfig.heightMultiplier! * 8,
                                          margin: EdgeInsets.all(10),
                                          child: Row(
                                              mainAxisAlignment: MainAxisAlignment
                                                  .center, //Center Row contents horizontally,
                                              crossAxisAlignment: CrossAxisAlignment
                                                  .center, //Center Row contents vertically,
                                              children: [
                                                Text(
                                                    lang == 'en'
                                                        ? "Next maintenance at:"
                                                        : " الصيانة التالية في",
                                                    style: TextStyle(
                                                        fontSize: SizeConfig
                                                                .textMultiplier! *
                                                            1.5,
                                                        fontWeight:
                                                            FontWeight.bold)),
                                                SizedBox(
                                                  width: SizeConfig
                                                          .widthMultiplier! *
                                                      2,
                                                ),
                                                Text(
                                                    " ${widget.service.rangeto}  HRS",
                                                    style: TextStyle(
                                                        color:
                                                            Colors.blueAccent,
                                                        fontSize: SizeConfig
                                                                .textMultiplier! *
                                                            1.5,
                                                        fontWeight:
                                                            FontWeight.bold)),
                                              ])),
                                    ])),
                            Positioned(
                              top: -10,
                              left: 50,
                              child: Container(
                                width: SizeConfig.widthMultiplier! * 60,
                                height: SizeConfig.heightMultiplier! * 5,
                                alignment: Alignment.center,
                                // padding: EdgeInsets.only(left: 30),
                                child: Text(getLang(context, "Calculate input"),
                                    style: TextStyle(
                                        fontSize:
                                            SizeConfig.textMultiplier! * 1.5,
                                        color: Color(0xff707071),
                                        fontWeight: FontWeight.bold)),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(15),
                                    border: Border.all(color: Colors.red),
                                    color: Colors.white),
                              ),
                            )
                          ],
                        ),
                        SizedBox(
                          height: SizeConfig.widthMultiplier! * 5,
                        ),
                        Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Container(
                              width: SizeConfig.widthMultiplier! * 100,
                              height: SizeConfig.heightMultiplier! * 35,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                border: Border.all(color: Colors.red),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment
                                    .center, //Center Column contents vertically,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  SizedBox(
                                    height: SizeConfig.widthMultiplier! * 2,
                                  ),
                                  Container(
                                      margin: EdgeInsets.all(8),
                                      alignment: lang == 'en'
                                          ? Alignment.centerLeft
                                          : Alignment.centerRight,
                                      child: Text(
                                        lang == 'en'
                                            ? "The following should be changed :"
                                            : "يجب تغيير ما يلي:",
                                        style: TextStyle(
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    1.8),
                                      )),
                                  SizedBox(
                                    height: SizeConfig.widthMultiplier! * 2,
                                  ),
                                  Row(children: [
                                    Container(
                                        height:
                                            SizeConfig.heightMultiplier! * 25,
                                        width: SizeConfig.widthMultiplier! * 80,
                                        child: ListView(
                                            addAutomaticKeepAlives: true,
                                            children: <Widget>[
                                              Column(
                                                children: [
                                                  ChipsChoice<String>.multiple(
                                                    choiceActiveStyle:
                                                        C2ChoiceStyle(
                                                      borderColor: Colors.red,
                                                      labelStyle: TextStyle(
                                                          color: Colors.red,
                                                          fontSize: SizeConfig
                                                                  .textMultiplier! *
                                                              1.2),
                                                      color: Colors.red,
                                                    ),
                                                    value: tags,
                                                    onChanged: (val) {
                                                      setState(() {
                                                        tags = val;
                                                      });
                                                    },
                                                    choiceItems:
                                                        C2Choice.listFrom<
                                                            String, String>(
                                                      source: (crop),
                                                      value: (i, v) => v,
                                                      label: (i, v) => v,
                                                    ),
                                                    wrapped: true,
                                                    textDirection:
                                                        TextDirection.rtl,
                                                    choiceStyle: C2ChoiceStyle(
                                                      showCheckmark: false,
                                                      color: Colors.red,
                                                      backgroundColor:
                                                          Colors.white10,
                                                      borderColor: Colors.red,
                                                      borderRadius:
                                                          BorderRadius.all(
                                                              Radius.circular(
                                                                  15)),
                                                    ),
                                                  ),
                                                ],
                                              )
                                            ])),
                                  ])
                                ],
                              ),
                            ),
                            Positioned(
                              top: -10,
                              left: 50,
                              child: Container(
                                width: SizeConfig.widthMultiplier! * 60,
                                height: SizeConfig.heightMultiplier! * 5,
                                alignment: Alignment.center,
                                // padding: EdgeInsets.only(left: 30),
                                child: Text(
                                    lang == 'en'
                                        ? "Next maintenance at: " +
                                            " ${widget.service.rangeto}  HRS"
                                        : " الصيانة التالية في" +
                                            " ${widget.service.rangeto}  HRS",
                                    style: TextStyle(
                                        fontSize:
                                            SizeConfig.textMultiplier! * 1.5,
                                        color: Color(0xff707071),
                                        fontWeight: FontWeight.bold)),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(15),
                                    border: Border.all(color: Colors.red),
                                    color: Colors.white),
                              ),
                            )
                          ],
                        ),
                      ])),
            )));
  }
}
