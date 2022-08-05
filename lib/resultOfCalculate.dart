import 'package:flutter/material.dart';
import 'package:mse/Dash.dart';
import 'package:mse/applocal.dart';
import 'package:mse/CropCaclulater.dart';
import 'package:mse/cart.dart';
import 'package:mse/classe/cropCalculaterResult.dart';
import 'package:mse/closedart.dart';
import 'package:mse/config.dart';
import 'package:mse/main.dart';
import 'package:intl/intl.dart' as intl;
import 'package:path/path.dart';

class resultOfCal extends StatefulWidget {
  final List<CropCalculaterClass> result;
  final String size;
  final String name;
  resultOfCal(
      {Key? key, required this.result, required this.size, required this.name})
      : super(key: key);

  @override
  State<resultOfCal> createState() => _resultOfCalState();
}

class _resultOfCalState extends State<resultOfCal> {
  final formatter = intl.NumberFormat.decimalPattern();
  TextEditingController Crop = TextEditingController();
  TextEditingController price = TextEditingController();
  TextEditingController faddan = TextEditingController();
  TextEditingController Cost = TextEditingController();
  TextEditingController estimate = TextEditingController();
  TextEditingController Revenue = TextEditingController();
  double totalcost = 0;
  double estimatedbag = 0;
  List<CropCalculaterClass> products = [];
  List<CropCalculaterClass> fertiliserList = [];
  List<CropCalculaterClass> ChmicalList = [];
  var lang;
  @override
  void initState() {
    // TODO: implement initState

    setState(() {
      print("result ${widget.result.length}");
      lang = mySharedPreferences!.getString('lang');

      Crop.text = widget.name;
      price.text =
          formatter.format(double.parse(widget.result[0].bagprice)) + " SDG";
      faddan.text = formatter.format(double.parse(widget.size));
      //  produts "steps":"Fertiliser Step"
      //List males = arrayData.where((o) => o['gender'] == "male").toList();
      products.addAll(widget.result);

      for (int i = 0; i < widget.result.length; i++) {
        print("result ${widget.result[i]}");
      }
      int i = 1;
      while (widget.result[i].steps != "Chemical Step") {
        fertiliserList.add(widget.result[i]);
        totalcost = totalcost +
            double.parse(widget.result[i].qtyprice) * double.parse(widget.size);
        estimatedbag =
            estimatedbag + double.parse(widget.result[i].estimatedbagsperfed);
        i = i + 1;
      }
      i = i + 1;
      for (int j = i; j < widget.result.length; j++) {
        ChmicalList.add(widget.result[j]);
        totalcost = totalcost +
            double.parse(widget.result[j].qtyprice) * double.parse(widget.size);
        estimatedbag =
            estimatedbag + double.parse(widget.result[j].estimatedbagsperfed);
      }
      Cost.text = formatter.format(totalcost).toString() + " " + "SDG";
      estimate.text = formatter
              .format(estimatedbag * double.parse(widget.size))
              .toString() +
          " " +
          "Bag";
      Revenue.text = formatter
              .format(((estimatedbag * double.parse(widget.size)) *
                  double.parse(widget.result[0].bagprice)))
              .toString() +
          " SDG";
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
        onWillPop: new closeDart(context).onBackPressed,
        child: Scaffold(
            resizeToAvoidBottomInset: false,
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
                                // color: Colors.pink,
                                width: SizeConfig.widthMultiplier! * 10,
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
                                  getLang(context, "Calculator Result"),
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize:
                                          SizeConfig.textMultiplier! * 2.5,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: 'Arial'),
                                ),
                              ),
                            ),
                            Spacer(flex: 1),
                          ],
                        )))),
            bottomSheet: Container(
              height: SizeConfig.heightMultiplier! * 10,
              padding: EdgeInsets.only(
                  left: SizeConfig.widthMultiplier! * 3,
                  right: SizeConfig.widthMultiplier! * 3),
              child: Row(
                mainAxisAlignment: MainAxisAlignment
                    .center, //Center Row contents horizontally,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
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
                      Navigator.of(context).push(
                          MaterialPageRoute(builder: (context) => Dash()));
                    },
                  ),
                ],
              ),
            ),
            body: SingleChildScrollView(
                physics: AlwaysScrollableScrollPhysics(),
                child: Container(
                    // color: Colors.amber,
                    padding: EdgeInsets.symmetric(
                      horizontal: SizeConfig.widthMultiplier! * 4,
                    ),
                    width: SizeConfig.widthMultiplier! * 100,
                    height: SizeConfig.heightMultiplier! * 300,
                    child: Column(
                        mainAxisAlignment: MainAxisAlignment
                            .start, //Center Column contents vertically,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SizedBox(
                            height: SizeConfig.heightMultiplier! * 5,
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
                                                SizeConfig.heightMultiplier! *
                                                    8,
                                            margin: EdgeInsets.all(10),
                                            child: Row(
                                                mainAxisAlignment: MainAxisAlignment
                                                    .center, //Center Row contents horizontally,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment
                                                        .center, //Center Row contents vertically,
                                                children: [
                                                  Container(
                                                    padding: EdgeInsets.only(
                                                        left: SizeConfig
                                                                .widthMultiplier! *
                                                            3),
                                                    //  color: Colors.red,
                                                    //alignment: Alignment.centerLeft,
                                                    child: Text(
                                                      getLang(context,
                                                          "Crop name:"),
                                                      style: TextStyle(
                                                          color: Colors.black,
                                                          fontSize: SizeConfig
                                                                  .textMultiplier! *
                                                              1.5,
                                                          fontFamily: 'Arial'),
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: SizeConfig
                                                            .widthMultiplier! *
                                                        2,
                                                  ),
                                                  Expanded(
                                                    child: TextFormField(
                                                        readOnly: true,
                                                        textAlign:
                                                            TextAlign.center,
                                                        controller: Crop,
                                                        style: TextStyle(
                                                            color: Colors.black,
                                                            fontSize: SizeConfig
                                                                    .textMultiplier! *
                                                                1.5,
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal,
                                                            fontFamily:
                                                                'Arial'),
                                                        decoration:
                                                            InputDecoration(
                                                          enabledBorder:
                                                              UnderlineInputBorder(
                                                            borderSide: BorderSide(
                                                                color: Color(
                                                                    0xffDfDfDf)),
                                                          ),
                                                        )),
                                                  )
                                                ])),
                                        /////////////////
                                        Container(
                                            // color: Colors.amber,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    5,
                                            margin: EdgeInsets.only(
                                                left: 10, right: 10, top: 2),
                                            child: Row(
                                                mainAxisAlignment: MainAxisAlignment
                                                    .center, //Center Row contents horizontally,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment
                                                        .center, //Center Row contents vertically,
                                                children: [
                                                  Container(
                                                    padding: EdgeInsets.only(
                                                        left: SizeConfig
                                                                .widthMultiplier! *
                                                            3),
                                                    //  color: Colors.red,
                                                    // alignment: Alignment.centerLeft,
                                                    child: Text(
                                                      getLang(context,
                                                              "Bag Price") +
                                                          " :",
                                                      style: TextStyle(
                                                          color: Colors.black,
                                                          fontSize: SizeConfig
                                                                  .textMultiplier! *
                                                              1.5,
                                                          fontFamily: 'Arial'),
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: SizeConfig
                                                            .widthMultiplier! *
                                                        2,
                                                  ),
                                                  Expanded(
                                                    child: TextFormField(
                                                        readOnly: true,
                                                        textAlign:
                                                            TextAlign.center,
                                                        controller: price,
                                                        style: TextStyle(
                                                            color: Colors.black,
                                                            fontSize: SizeConfig
                                                                    .textMultiplier! *
                                                                1.5,
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal,
                                                            fontFamily:
                                                                'Arial'),
                                                        decoration:
                                                            InputDecoration(
                                                          enabledBorder:
                                                              UnderlineInputBorder(
                                                            borderSide: BorderSide(
                                                                color: Color(
                                                                    0xffDfDfDf)),
                                                          ),
                                                        )),
                                                  )
                                                ])),
                                        Container(
                                            //  color: Colors.green,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    8,
                                            margin: EdgeInsets.all(10),
                                            child: Row(
                                                mainAxisAlignment: MainAxisAlignment
                                                    .center, //Center Row contents horizontally,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment
                                                        .center, //Center Row contents vertically,
                                                children: [
                                                  Container(
                                                    padding: EdgeInsets.only(
                                                        left: SizeConfig
                                                                .widthMultiplier! *
                                                            3),
                                                    //  color: Colors.red,
                                                    // alignment: Alignment.centerLeft,
                                                    child: Text(
                                                      getLang(context,
                                                              "size by fadan") +
                                                          " :",
                                                      style: TextStyle(
                                                          color: Colors.black,
                                                          fontSize: SizeConfig
                                                                  .textMultiplier! *
                                                              1.5,
                                                          fontFamily: 'Arial'),
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: SizeConfig
                                                            .widthMultiplier! *
                                                        2,
                                                  ),
                                                  Expanded(
                                                    child: TextFormField(
                                                        readOnly: true,
                                                        textAlign:
                                                            TextAlign.center,
                                                        controller: faddan,
                                                        style: TextStyle(
                                                            color: Colors.black,
                                                            fontSize: SizeConfig
                                                                    .textMultiplier! *
                                                                1.5,
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal,
                                                            fontFamily:
                                                                'Arial'),
                                                        decoration:
                                                            InputDecoration(
                                                          enabledBorder:
                                                              UnderlineInputBorder(
                                                            borderSide: BorderSide(
                                                                color: Color(
                                                                    0xffDfDfDf)),
                                                          ),
                                                        )),
                                                  )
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
                                  child: Text(
                                      getLang(context, "Calculate input"),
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
                            height: SizeConfig.heightMultiplier! * 5,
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
                                                SizeConfig.heightMultiplier! *
                                                    8,
                                            margin: EdgeInsets.all(10),
                                            child: Row(
                                                mainAxisAlignment: MainAxisAlignment
                                                    .center, //Center Row contents horizontally,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment
                                                        .center, //Center Row contents vertically,
                                                children: [
                                                  Container(
                                                    padding: EdgeInsets.only(
                                                        left: SizeConfig
                                                                .widthMultiplier! *
                                                            3),
                                                    //  color: Colors.red,
                                                    //alignment: Alignment.centerLeft,
                                                    child: Text(
                                                      getLang(context,
                                                          "Total Cost:"),
                                                      style: TextStyle(
                                                          color: Colors.black,
                                                          fontSize: SizeConfig
                                                                  .textMultiplier! *
                                                              1.5,
                                                          fontFamily: 'Arial'),
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: SizeConfig
                                                            .widthMultiplier! *
                                                        2,
                                                  ),
                                                  Expanded(
                                                    child: TextFormField(
                                                        readOnly: true,
                                                        textAlign:
                                                            TextAlign.center,
                                                        controller: Cost,
                                                        style: TextStyle(
                                                            color: Colors.black,
                                                            fontSize: SizeConfig
                                                                    .textMultiplier! *
                                                                1.5,
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal,
                                                            fontFamily:
                                                                'Arial'),
                                                        decoration:
                                                            InputDecoration(
                                                          enabledBorder:
                                                              UnderlineInputBorder(
                                                            borderSide: BorderSide(
                                                                color: Color(
                                                                    0xffDfDfDf)),
                                                          ),
                                                        )),
                                                  )
                                                ])),
                                        /////////////////
                                        Container(
                                            // color: Colors.amber,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    5,
                                            margin: EdgeInsets.only(
                                                left: 10, right: 10, top: 2),
                                            child: Row(
                                                mainAxisAlignment: MainAxisAlignment
                                                    .center, //Center Row contents horizontally,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment
                                                        .center, //Center Row contents vertically,
                                                children: [
                                                  Container(
                                                    padding: EdgeInsets.only(
                                                        left: SizeConfig
                                                                .widthMultiplier! *
                                                            3),
                                                    //  color: Colors.red,
                                                    // alignment: Alignment.centerLeft,
                                                    child: Text(
                                                      getLang(context,
                                                              "Estimated Bags") +
                                                          " :",
                                                      style: TextStyle(
                                                          color: Colors.black,
                                                          fontSize: SizeConfig
                                                                  .textMultiplier! *
                                                              1.5,
                                                          fontFamily: 'Arial'),
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: SizeConfig
                                                            .widthMultiplier! *
                                                        2,
                                                  ),
                                                  Expanded(
                                                    child: TextFormField(
                                                        readOnly: true,
                                                        textAlign:
                                                            TextAlign.center,
                                                        controller: estimate,
                                                        style: TextStyle(
                                                            color: Colors.black,
                                                            fontSize: SizeConfig
                                                                    .textMultiplier! *
                                                                1.5,
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal,
                                                            fontFamily:
                                                                'Arial'),
                                                        decoration:
                                                            InputDecoration(
                                                          enabledBorder:
                                                              UnderlineInputBorder(
                                                            borderSide: BorderSide(
                                                                color: Color(
                                                                    0xffDfDfDf)),
                                                          ),
                                                        )),
                                                  )
                                                ])),
                                        Container(
                                            //  color: Colors.green,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    8,
                                            margin: EdgeInsets.all(10),
                                            child: Row(
                                                mainAxisAlignment: MainAxisAlignment
                                                    .center, //Center Row contents horizontally,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment
                                                        .center, //Center Row contents vertically,
                                                children: [
                                                  Container(
                                                    padding: EdgeInsets.only(
                                                        left: SizeConfig
                                                                .widthMultiplier! *
                                                            3),
                                                    //  color: Colors.red,
                                                    // alignment: Alignment.centerLeft,
                                                    child: Text(
                                                      getLang(context,
                                                              "Total Revenue") +
                                                          " :",
                                                      style: TextStyle(
                                                          color: Colors.black,
                                                          fontSize: SizeConfig
                                                                  .textMultiplier! *
                                                              1.5,
                                                          fontFamily: 'Arial'),
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: SizeConfig
                                                            .widthMultiplier! *
                                                        2,
                                                  ),
                                                  Expanded(
                                                    child: TextFormField(
                                                        readOnly: true,
                                                        textAlign:
                                                            TextAlign.center,
                                                        controller: Revenue,
                                                        style: TextStyle(
                                                            color: Colors.black,
                                                            fontSize: SizeConfig
                                                                    .textMultiplier! *
                                                                1.5,
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal,
                                                            fontFamily:
                                                                'Arial'),
                                                        decoration:
                                                            InputDecoration(
                                                          enabledBorder:
                                                              UnderlineInputBorder(
                                                            borderSide: BorderSide(
                                                                color: Color(
                                                                    0xffDfDfDf)),
                                                          ),
                                                        )),
                                                  )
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
                                  child: Text(
                                      getLang(context, "Calculater result"),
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
                            height: SizeConfig.heightMultiplier! * 5,
                          ),
                          Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Container(
                                  width: SizeConfig.widthMultiplier! * 100,
                                  height: SizeConfig.heightMultiplier! * 40,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(15),
                                    border: Border.all(color: Colors.red),
                                  ),
                                  child: Column(
                                      mainAxisAlignment: MainAxisAlignment
                                          .start, //Center Column contents vertically,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Container(
                                            //    color: Colors.green,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    5,
                                            // margin: EdgeInsets.al(5),
                                            margin: EdgeInsets.only(
                                                left: lang == 'ar' ? 0 : 15,
                                                top: 20,
                                                right: lang == 'ar' ? 15 : 0),
                                            child: Row(children: [
                                              RichText(
                                                text: TextSpan(
                                                  text: getLang(
                                                      context, "We suggest "),
                                                  style: TextStyle(
                                                      color: Colors.black,
                                                      fontSize: SizeConfig
                                                              .textMultiplier! *
                                                          2,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                      fontFamily: 'Arial'),
                                                  children: <TextSpan>[
                                                    TextSpan(
                                                      text: fertiliserList
                                                          .length
                                                          .toString(),
                                                      style: TextStyle(
                                                          color: Colors.red,
                                                          fontSize: SizeConfig
                                                                  .textMultiplier! *
                                                              2,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          fontFamily: "Arial"),
                                                      children: <TextSpan>[
                                                        TextSpan(
                                                          text: getLang(context,
                                                              "products*"),
                                                          style: TextStyle(
                                                              color:
                                                                  Colors.black,
                                                              fontSize: SizeConfig
                                                                      .textMultiplier! *
                                                                  2,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .normal,
                                                              fontFamily:
                                                                  "Arial"),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ])),
                                        Container(
                                            //  color: Colors.red,
                                            //   margin: EdgeInsets.all(5),
                                            padding: EdgeInsets.zero,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    30,
                                            child: SingleChildScrollView(
                                              // padding: EdgeInsets.zero,
                                              physics:
                                                  AlwaysScrollableScrollPhysics(),
                                              child: ListView.builder(
                                                  padding: EdgeInsets.zero,
                                                  scrollDirection:
                                                      Axis.vertical,
                                                  shrinkWrap: true,
                                                  physics: ScrollPhysics(),
                                                  itemCount:
                                                      fertiliserList.length,
                                                  itemBuilder:
                                                      (BuildContext context,
                                                          int index) {
                                                    return Container(
                                                        //  margin: EdgeInsets.all(5),
                                                        width: SizeConfig
                                                                .widthMultiplier! *
                                                            100,
                                                        height: SizeConfig
                                                                .heightMultiplier! *
                                                            10,
                                                        padding: EdgeInsets.only(
                                                            left: SizeConfig
                                                                    .widthMultiplier! *
                                                                4,
                                                            right: SizeConfig
                                                                    .widthMultiplier! *
                                                                4),
                                                        child: Column(
                                                            children: [
                                                              Row(children: [
                                                                Text(
                                                                  lang == 'en'
                                                                      ? fertiliserList[
                                                                              index]
                                                                          .componentengname
                                                                      : fertiliserList[
                                                                              index]
                                                                          .componentarabname,
                                                                  style: TextStyle(
                                                                      fontSize:
                                                                          SizeConfig.textMultiplier! *
                                                                              1.2,
                                                                      color: Colors
                                                                          .grey,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .bold),
                                                                )
                                                              ]),
                                                              SizedBox(
                                                                height: SizeConfig
                                                                    .heightMultiplier,
                                                              ),
                                                              Row(
                                                                children: [
                                                                  Expanded(
                                                                      child:
                                                                          Container(
                                                                    margin: EdgeInsets.only(
                                                                        left: 2,
                                                                        right:
                                                                            2),
                                                                    color: Colors
                                                                        .red,
                                                                    alignment:
                                                                        Alignment
                                                                            .center,
                                                                    child: Text(
                                                                      lang == "en"
                                                                          ? "Required Quantity"
                                                                          : "الكمية المطلوبة",
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .white,
                                                                          fontSize:
                                                                              SizeConfig.textMultiplier! * 1.4),
                                                                    ),
                                                                  )),
                                                                  Expanded(
                                                                      child:
                                                                          Container(
                                                                    margin: EdgeInsets.only(
                                                                        left: 2,
                                                                        right:
                                                                            2),
                                                                    color: Colors
                                                                        .red,
                                                                    alignment:
                                                                        Alignment
                                                                            .center,
                                                                    child: Text(
                                                                      lang == 'en'
                                                                          ? "Qty Price"
                                                                          : "سعر الكمية",
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .white,
                                                                          fontSize:
                                                                              SizeConfig.textMultiplier! * 1.4),
                                                                    ),
                                                                  ))
                                                                ],
                                                              ),
                                                              Row(
                                                                children: [
                                                                  Expanded(
                                                                      child:
                                                                          Container(
                                                                    margin: EdgeInsets.only(
                                                                        left: 2,
                                                                        right:
                                                                            2),
                                                                    decoration: BoxDecoration(
                                                                        color: Colors
                                                                            .white,
                                                                        border: Border.all(
                                                                            color:
                                                                                Color(0xff707071))),
                                                                    alignment:
                                                                        Alignment
                                                                            .center,
                                                                    child: Text(
                                                                      (double.parse(fertiliserList[index].requiredqty) * double.parse(widget.size))
                                                                              .toString() +
                                                                          " " +
                                                                          fertiliserList[index]
                                                                              .units,
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .red,
                                                                          fontSize:
                                                                              SizeConfig.textMultiplier! * 1.4),
                                                                    ),
                                                                  )),
                                                                  Expanded(
                                                                      child:
                                                                          Container(
                                                                    margin: EdgeInsets.only(
                                                                        left: 2,
                                                                        right:
                                                                            2),
                                                                    decoration: BoxDecoration(
                                                                        color: Colors
                                                                            .white,
                                                                        border: Border.all(
                                                                            color:
                                                                                Color(0xff707071))),
                                                                    alignment:
                                                                        Alignment
                                                                            .center,
                                                                    child: Text(
                                                                      formatter
                                                                              .format(double.parse(fertiliserList[index].qtyprice) * double.parse(widget.size))
                                                                              .toString() +
                                                                          " SDG",
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .red,
                                                                          fontSize:
                                                                              SizeConfig.textMultiplier! * 1.4),
                                                                    ),
                                                                  ))
                                                                ],
                                                              ),
                                                            ]));
                                                  }),
                                            ))
                                      ])),
                              Positioned(
                                top: -10,
                                left: 50,
                                child: Container(
                                  width: SizeConfig.widthMultiplier! * 60,
                                  height: SizeConfig.heightMultiplier! * 5,
                                  child: Center(
                                      child: Text(
                                          lang == 'en'
                                              ? "Fertiliser Step"
                                              : "خطوة الأسمدة",
                                          style: TextStyle(
                                              fontSize:
                                                  SizeConfig.textMultiplier! *
                                                      1.5,
                                              color: Color(0xff707071),
                                              fontWeight: FontWeight.bold))),
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(15),
                                      border: Border.all(color: Colors.red),
                                      color: Colors.white),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: SizeConfig.heightMultiplier! * 5,
                          ),
                          Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Container(
                                  width: SizeConfig.widthMultiplier! * 100,
                                  height: SizeConfig.heightMultiplier! * 40,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(15),
                                    border: Border.all(color: Colors.red),
                                  ),
                                  child: Column(
                                      mainAxisAlignment: MainAxisAlignment
                                          .start, //Center Column contents vertically,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Container(
                                            //    color: Colors.green,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    5,
                                            // margin: EdgeInsets.al(5),
                                            margin: EdgeInsets.only(
                                                left: lang == 'ar' ? 0 : 15,
                                                top: 20,
                                                right: lang == 'ar' ? 15 : 0),
                                            child: Row(children: [
                                              RichText(
                                                text: TextSpan(
                                                  text: getLang(
                                                      context, "We suggest "),
                                                  style: TextStyle(
                                                      color: Colors.black,
                                                      fontSize: SizeConfig
                                                              .textMultiplier! *
                                                          2,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                      fontFamily: 'Arial'),
                                                  children: <TextSpan>[
                                                    TextSpan(
                                                      text: ChmicalList.length
                                                          .toString(),
                                                      style: TextStyle(
                                                          color: Colors.red,
                                                          fontSize: SizeConfig
                                                                  .textMultiplier! *
                                                              2,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          fontFamily: "Arial"),
                                                      children: <TextSpan>[
                                                        TextSpan(
                                                          text: getLang(context,
                                                              "products*"),
                                                          style: TextStyle(
                                                              color:
                                                                  Colors.black,
                                                              fontSize: SizeConfig
                                                                      .textMultiplier! *
                                                                  2,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .normal,
                                                              fontFamily:
                                                                  "Arial"),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ])),
                                        Container(
                                            //  color: Colors.red,
                                            //   margin: EdgeInsets.all(5),
                                            padding: EdgeInsets.zero,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    30,
                                            child: SingleChildScrollView(
                                              // padding: EdgeInsets.zero,
                                              physics:
                                                  AlwaysScrollableScrollPhysics(),
                                              child: ListView.builder(
                                                  padding: EdgeInsets.zero,
                                                  scrollDirection:
                                                      Axis.vertical,
                                                  shrinkWrap: true,
                                                  physics: ScrollPhysics(),
                                                  itemCount: ChmicalList.length,
                                                  itemBuilder:
                                                      (BuildContext context,
                                                          int index) {
                                                    return Container(
                                                        //  margin: EdgeInsets.all(5),
                                                        width: SizeConfig
                                                                .widthMultiplier! *
                                                            100,
                                                        height: SizeConfig
                                                                .heightMultiplier! *
                                                            10,
                                                        padding: EdgeInsets.only(
                                                            left: SizeConfig
                                                                    .widthMultiplier! *
                                                                4,
                                                            right: SizeConfig
                                                                    .widthMultiplier! *
                                                                4),
                                                        child: Column(
                                                            children: [
                                                              Row(children: [
                                                                Text(
                                                                  lang == 'en'
                                                                      ? ChmicalList[
                                                                              index]
                                                                          .componentengname
                                                                      : ChmicalList[index].componentarabname !=
                                                                              '0'
                                                                          ? ChmicalList[index]
                                                                              .componentarabname
                                                                          : ChmicalList[index]
                                                                              .componentengname,
                                                                  style: TextStyle(
                                                                      fontSize:
                                                                          SizeConfig.textMultiplier! *
                                                                              1.2,
                                                                      color: Colors
                                                                          .grey,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .bold),
                                                                )
                                                              ]),
                                                              SizedBox(
                                                                height: SizeConfig
                                                                    .heightMultiplier,
                                                              ),
                                                              Row(
                                                                children: [
                                                                  Expanded(
                                                                      child:
                                                                          Container(
                                                                    margin: EdgeInsets.only(
                                                                        left: 2,
                                                                        right:
                                                                            2),
                                                                    color: Colors
                                                                        .red,
                                                                    alignment:
                                                                        Alignment
                                                                            .center,
                                                                    child: Text(
                                                                      lang == "en"
                                                                          ? "Required Quantity"
                                                                          : "الكمية المطلوبة",
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .white,
                                                                          fontSize:
                                                                              SizeConfig.textMultiplier! * 1.4),
                                                                    ),
                                                                  )),
                                                                  Expanded(
                                                                      child:
                                                                          Container(
                                                                    margin: EdgeInsets.only(
                                                                        left: 2,
                                                                        right:
                                                                            2),
                                                                    color: Colors
                                                                        .red,
                                                                    alignment:
                                                                        Alignment
                                                                            .center,
                                                                    child: Text(
                                                                      lang == 'en'
                                                                          ? "Qty Price"
                                                                          : "سعر الكمية",
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .white,
                                                                          fontSize:
                                                                              SizeConfig.textMultiplier! * 1.4),
                                                                    ),
                                                                  ))
                                                                ],
                                                              ),
                                                              Row(
                                                                children: [
                                                                  Expanded(
                                                                      child:
                                                                          Container(
                                                                    margin: EdgeInsets.only(
                                                                        left: 2,
                                                                        right:
                                                                            2),
                                                                    decoration: BoxDecoration(
                                                                        color: Colors
                                                                            .white,
                                                                        border: Border.all(
                                                                            color:
                                                                                Color(0xff707071))),
                                                                    alignment:
                                                                        Alignment
                                                                            .center,
                                                                    child: Text(
                                                                      (double.parse(ChmicalList[index].requiredqty) * double.parse(widget.size))
                                                                              .toString() +
                                                                          " " +
                                                                          ChmicalList[index]
                                                                              .units,
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .red,
                                                                          fontSize:
                                                                              SizeConfig.textMultiplier! * 1.4),
                                                                    ),
                                                                  )),
                                                                  Expanded(
                                                                      child:
                                                                          Container(
                                                                    margin: EdgeInsets.only(
                                                                        left: 2,
                                                                        right:
                                                                            2),
                                                                    decoration: BoxDecoration(
                                                                        color: Colors
                                                                            .white,
                                                                        border: Border.all(
                                                                            color:
                                                                                Color(0xff707071))),
                                                                    alignment:
                                                                        Alignment
                                                                            .center,
                                                                    child: Text(
                                                                      formatter
                                                                              .format(double.parse(ChmicalList[index].qtyprice) * double.parse(widget.size))
                                                                              .toString() +
                                                                          " SDG",
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .red,
                                                                          fontSize:
                                                                              SizeConfig.textMultiplier! * 1.4),
                                                                    ),
                                                                  ))
                                                                ],
                                                              ),
                                                            ]));
                                                  }),
                                            ))
                                      ])),
                              Positioned(
                                top: -10,
                                left: 50,
                                child: Container(
                                  width: SizeConfig.widthMultiplier! * 60,
                                  height: SizeConfig.heightMultiplier! * 5,
                                  child: Center(
                                      child: Text(
                                          lang == 'en'
                                              ? "Chemical Step"
                                              : "الخطوة الكيميائية",
                                          style: TextStyle(
                                              fontSize:
                                                  SizeConfig.textMultiplier! *
                                                      1.5,
                                              color: Color(0xff707071),
                                              fontWeight: FontWeight.bold))),
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(15),
                                      border: Border.all(color: Colors.red),
                                      color: Colors.white),
                                ),
                              ),
                            ],
                          )
                        ])))));
  }
}
