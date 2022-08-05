import 'package:flutter/material.dart';
import 'package:expandable/expandable.dart';

import 'package:mse/Dash.dart';
import 'package:mse/classe/FQSClass.dart';
import 'package:mse/closedart.dart';
import 'package:mse/config.dart';

import 'package:http/http.dart' as http;

import 'dart:convert';

class FQS extends StatefulWidget {
  const FQS({Key? key}) : super(key: key);

  @override
  State<FQS> createState() => _FQSState();
}

class _FQSState extends State<FQS> {
  List<FQSClass> FQS = [];

  Future<List<FQSClass>> DisplayFQS() async {
    //http://mse.mahgoubsons.com/api/get/faqs
    final response = await http.get(
      Uri.parse('http://mse.mahgoubsons.com/api/get/faqs'),
    );
    if (response.statusCode == 200) {
      // If the call to the server was successful, parse the JSON
      // List<dynamic> values = <dynamic>[];

      var values = json.decode(response.body);
      // print("am here ${values.toString()}");
      if (values.length > 0) {
        for (int i = 0; i < values.length; i++) {
          if (values[i] != null) {
            Map<String, dynamic> map = values[i];
            if (FQSClass.fromJson(map).active == '1')
              FQS.add(FQSClass.fromJson(map));
          }
        }
      }
      print(" fqs.length ${FQS.length}");
    } else {
      print("response.statusCode ${response.statusCode}");
    }
    return FQS;
  }

  bool loaded = false;

  @override
  void initState() {
    DisplayFQS().whenComplete(() {
      setState(() {
        loaded = true;
      });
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
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Align(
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
                        Expanded(
                            flex: 5,
                            child: Container(
                                // color: Colors.amber,
                                child: Align(
                              alignment: Alignment.center,
                              child: Text(
                                lang == "en"
                                    ? "FAQ (${FQS.length})"
                                    : "الأسئلة الأكثر شيوعا (${FQS.length})",
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: SizeConfig.textMultiplier! * 2.5,
                                    fontWeight: FontWeight.bold,
                                    fontFamily: 'Arial'),
                              ),
                            ))),
                        Spacer()
                      ],
                    )),
              ),
            ),
            resizeToAvoidBottomInset: true,
            body: LayoutBuilder(builder:
                (BuildContext context, BoxConstraints viewportConstraints) {
              return SingleChildScrollView(
                  child: ConstrainedBox(
                      constraints: BoxConstraints(
                          minHeight: viewportConstraints.maxHeight * 20),
                      child: Container(
                        color: Colors.white,
                        margin: EdgeInsets.only(
                          top: SizeConfig.heightMultiplier! * 2,
                          left: SizeConfig.widthMultiplier!,
                          right: SizeConfig.widthMultiplier!,
                        ),
                        width: SizeConfig.widthMultiplier! * 100,
                        height: SizeConfig.heightMultiplier! * 100,
                        child: loaded
                            ? Column(
                                mainAxisAlignment: MainAxisAlignment
                                    .start, //Center Column contents vertically,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                    SizedBox(
                                      height:
                                          SizeConfig.heightMultiplier! * 1.5,
                                    ),
                                    GridView.builder(
                                        scrollDirection: Axis.vertical,
                                        shrinkWrap: true,
                                        physics: ScrollPhysics(),
                                        gridDelegate:
                                            SliverGridDelegateWithFixedCrossAxisCount(
                                          crossAxisCount: 1,
                                          mainAxisExtent:
                                              SizeConfig.heightMultiplier! * 10,
                                        ),
                                        itemCount: FQS.length,
                                        itemBuilder: (BuildContext ctx, i) {
                                          return Container(
                                              // color: Colors.red,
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
                                              height:
                                                  SizeConfig.heightMultiplier! *
                                                      25,
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                                border: Border.all(
                                                    color: Colors
                                                        .red // Color(0xffe2e2e2),
                                                    ),
                                              ),
                                              child: Row(
                                                children: [
                                                  SizedBox(
                                                    width: SizeConfig
                                                            .widthMultiplier! *
                                                        5,
                                                  ),
                                                  Expanded(
                                                      flex: 2,
                                                      child: Container(
                                                          child: Text(lang ==
                                                                  'en'
                                                              ? "${FQS[i].question_english}"
                                                              : "${FQS[i].question_arabic}"))),
                                                  Spacer(),
                                                  InkWell(
                                                    child: Container(
                                                      width: SizeConfig
                                                              .widthMultiplier! *
                                                          7,
                                                      decoration: BoxDecoration(
                                                        color: Colors.red,
                                                        shape: BoxShape.circle,
                                                      ),
                                                      child: Center(
                                                        child: RotatedBox(
                                                          quarterTurns:
                                                              lang == 'ar'
                                                                  ? 3
                                                                  : 1,
                                                          child: Icon(
                                                            Icons
                                                                .arrow_forward_ios_sharp,
                                                            size: SizeConfig
                                                                    .imageSizeMultiplier! *
                                                                3,
                                                            color: Colors.white,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    onTap: () {
                                                      sub_menue(
                                                          context, FQS[i]);
                                                    },
                                                  ),
                                                  SizedBox(
                                                    width: SizeConfig
                                                            .widthMultiplier! *
                                                        5,
                                                  ),
                                                ],
                                              ));
                                        })
                                  ])
                            : Center(
                                child: Container(
                                    width: SizeConfig.widthMultiplier! * 100,
                                    height: SizeConfig.heightMultiplier! * 50,
                                    //  color: Colors.red,
                                    alignment: Alignment.center,
                                    child: Container(
                                        child: CircularProgressIndicator(
                                      valueColor:
                                          new AlwaysStoppedAnimation<Color>(
                                              Colors
                                                  .red), //choose your own color
                                    ))),
                              ),
                      )));
            })));
  }

  Future<dynamic> sub_menue(BuildContext context, FQSClass FQS) async {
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
                child: SingleChildScrollView(
                    physics: AlwaysScrollableScrollPhysics(),
                    child: Container(
                      height: SizeConfig.heightMultiplier! * 100,
                      child: Column(
                        children: [
                          Row(
                            children: [
                              SizedBox(width: SizeConfig.widthMultiplier! * 5),
                              Expanded(
                                  flex: 3,
                                  child: Container(
                                      child: Text(lang == 'en'
                                          ? FQS.question_english
                                          : FQS.question_arabic))),
                              Spacer(),
                              InkWell(
                                child: Container(
                                  alignment: lang == 'en'
                                      ? Alignment.centerRight
                                      : Alignment.centerLeft,
                                  padding: EdgeInsets.all(10),
                                  child: Icon(
                                    Icons.close,
                                    color: Colors.red,
                                  ),
                                ),
                                onTap: () {
                                  Navigator.of(context).pop();
                                },
                              ),
                              SizedBox(width: SizeConfig.widthMultiplier! * 5),
                            ],
                          ),
                          Divider(color: Colors.red),
                          Expanded(
                              flex: 4,
                              child: Container(
                                  padding: EdgeInsets.only(
                                      left: SizeConfig.widthMultiplier! * 2,
                                      right: SizeConfig.widthMultiplier! * 2,
                                      top: SizeConfig.heightMultiplier! * 5),
                                  child: Text(lang == "en"
                                      ? FQS.answer_english
                                      : FQS.answer_arabic)))
                          // The loading indicator
                        ],
                      ),
                    )),
              ));
        });
  }
}
