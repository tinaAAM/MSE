import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:mse/Dash.dart';
import 'package:mse/applocal.dart';
import 'package:mse/classe/servey/SrveyClass.dart';
import 'package:mse/classe/servey/multipleQusetionServeyAnswer.dart';
import 'package:mse/classe/servey/submintServey.dart';
import 'package:mse/closedart.dart';
import 'package:mse/config.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:io';

import 'package:mse/customerCare.dart';

class OpenServey extends StatefulWidget {
  final String id;
  OpenServey({Key? key, required this.id}) : super(key: key);

  @override
  State<OpenServey> createState() => _OpenServeyState();
}

class _OpenServeyState extends State<OpenServey> {
  List<TextEditingController> _controllers = [];
  List<Answer> answer = [];
  var _yesNovalue = 1;
  List<String> _yesNovalueList = [];
  bool _absorbing = false;

  List<String> ratingAnswer = [];
  List<String> selectAnswer = [];
  bool loaded = false;
  String? selectedValue;
  String? selectedValue1;
  List<serveyClass> servey = [];
  Future<List<serveyClass>> fetchServey() async {
    ///api/get/store_orders/{id}

    final response = await http
        .get(
      Uri.parse(
          'http://mse.mahgoubsons.com/surveys/get_survey_question_api/${widget.id}'),
    )
        .then((http.Response e) {
      print("(http.Response e ${e.statusCode}");
      if (e.statusCode == 200) {
        print("e.body ${json.decode(e.body)}");
        var values = json.decode(e.body);
        for (int i = 0; i < values.length; i++) {
          print("e.body values ${values[i]}  ");
          print("e.body values ${serveyClass.fromJson(values[i]).question} i");
          Map<String, dynamic> map = values[i];

          servey.add(serveyClass.fromJson(map));
        }
        /*  Map<String, dynamic> map = values;
        order.add(Order.fromJson(map[0]));*/
      }
    });

    return servey;
  }

  //http://mse.mahgoubsons.com/surveys/get_survey_question_multiple_choice_answers_api/5
  List<multipleAnswerServeyQuestion> multipleChoices = [];
  Future<List<multipleAnswerServeyQuestion>> fetchMultipleAnswer(
      String id) async {
    ///api/get/store_orders/{id}

    final response = await http
        .get(
      Uri.parse(
          'http://mse.mahgoubsons.com/surveys/get_survey_question_multiple_choice_answers_api/${id}'),
    )
        .then((http.Response e) {
      print("(http.Response e multipleChoices ${e.statusCode}");
      if (e.statusCode == 200) {
        print("e.body  multipleChoices  ${json.decode(e.body)}");
        var values = json.decode(e.body);
        for (int i = 0; i < values.length; i++) {
          Map<String, dynamic> map = values[i];

          multipleChoices.add(multipleAnswerServeyQuestion.fromJson(map));
          print("multipleChoices ${multipleChoices.length}");
        }
        /*  Map<String, dynamic> map = values;
        order.add(Order.fromJson(map[0]));*/
      }
    });

    return multipleChoices;
  }

  @override
  void initState() {
    // TODO: implement initState
    fetchServey().then((value) {
      setState(() {
        final index = servey
            .indexWhere((element) => element.answer_type == "multiple_choice");
        print("  final index = servey ${index} ${servey[index].id}");
        _yesNovalueList =
            List<String>.filled(servey.length, "1", growable: true);
        ratingAnswer = List<String>.filled(servey.length, "1", growable: true);
        selectAnswer = List<String>.filled(servey.length, "1", growable: true);

        fetchMultipleAnswer(servey[index].id).then((value) {
          setState(() {
            loaded = true;
          });
        });

        print("servey length ${servey.length}");
      });
    });
    super.initState();
  }

  Widget build(BuildContext context) {
    return WillPopScope(
        onWillPop: new closeDart(context).onBackPressed,
        child: Scaffold(
            bottomSheet: Container(
                padding: EdgeInsets.only(
                    top: SizeConfig.heightMultiplier! * 2.5,
                    left: SizeConfig.widthMultiplier!,
                    right: SizeConfig.widthMultiplier!),
                // color: Colors.green,
                height: SizeConfig.heightMultiplier! * 15,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: Color(0xfff1f1f1),
                  ),
                ),
                child: Column(
                    mainAxisAlignment: MainAxisAlignment
                        .center, //Center Column contents vertically,
                    crossAxisAlignment: CrossAxisAlignment
                        .center, //Center Column contents horizontally,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment
                            .center, //Center Row contents horizontally,
                        crossAxisAlignment: CrossAxisAlignment
                            .center, //Center Row contents vertically,
                        children: [
                          InkWell(
                            onTap: () async {
                              showDialog(
                                  // The user CANNOT close this dialog  by pressing outsite it
                                  barrierDismissible: false,
                                  context: context,
                                  builder: (_) {
                                    return Dialog(
                                      // The background color
                                      backgroundColor: Colors.white,
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 20),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          children: const [
                                            // The loading indicator
                                            CircularProgressIndicator(
                                                color: Colors.red),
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
                              for (int i = 0; i < servey.length; i++) {
                                if (servey[i].answer_type == "text_field") {
                                  answer.add(Answer(
                                      survey_question_id: servey[i].id,
                                      answer: _controllers[i].text));
                                } else {
                                  if (servey[i].answer_type == "yes_or_no") {
                                    answer.add(Answer(
                                        survey_question_id: servey[i].id,
                                        answer: _yesNovalueList[i]));
                                  } else {
                                    if (servey[i].answer_type ==
                                        "rating_1_10") {
                                      answer.add(Answer(
                                          survey_question_id: servey[i].id,
                                          answer: ratingAnswer[i]));
                                    } else {
                                      if (servey[i].answer_type ==
                                          "multiple_choice") {
                                        answer.add(Answer(
                                            survey_question_id: servey[i].id,
                                            answer: selectAnswer[i]));
                                      }
                                    }
                                  }
                                }
                              }
                              for (int i = 0; i < answer.length; i++)
                                print(
                                    "Answer ${answer[i].survey_question_id}  ${answer[i].answer} length  ${answer.length}");
                              //surveys/submit_fill_survey_api
                              print(
                                  " List<dynamic>.from(answer.map((x) => x.toJson())) ${List<dynamic>.from(answer.map((x) => x.toJson())).length}");
                              final response = await http.post(
                                  Uri.parse(
                                      'http://mse.mahgoubsons.com/surveys/submit_fill_survey_api'),
                                  headers: {
                                    "TRONGATETOKEN": token!,
                                  },
                                  body: json.encode(
                                    {
                                      "survey_id": widget.id,
                                      "survey_answers": List<dynamic>.from(
                                          answer.map((x) => x.toJson())),
                                    },
                                  ));
                              await Future.delayed(const Duration(seconds: 1))
                                  .then((value) {
                                print(
                                    "response.statusCode ${response.statusCode} ${response.body}");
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
                                          MaterialPageRoute(
                                              builder: (context) => Dash()),
                                          (route) => false);
                                    });
                                  });
                                } else {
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
                                          MaterialPageRoute(
                                              builder: (context) => Dash()),
                                          (route) => false);
                                    });
                                  });
                                }
                              });
                            },
                            child: Container(
                              //   color: Colors.red,
                              height: SizeConfig.heightMultiplier! * 12,
                              child: Center(
                                child: Container(
                                  height: SizeConfig.heightMultiplier! * 7,
                                  width: SizeConfig.widthMultiplier! * 50,
                                  //   margin:
                                  //  const EdgeInsets.symmetric(horizontal: 50),
                                  decoration: BoxDecoration(
                                    color: Color(0xffEA2127),
                                    borderRadius: BorderRadius.circular(40),
                                  ),
                                  child: Center(
                                    child: Text(
                                      getLang(context, "Submint"),
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize:
                                              SizeConfig.textMultiplier! * 2,
                                          fontWeight: FontWeight.normal,
                                          fontFamily: 'Arial'),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            width: SizeConfig.widthMultiplier,
                          ),
                          InkWell(
                            child: Container(
                              height: SizeConfig.heightMultiplier! * 7,
                              width: SizeConfig.widthMultiplier! * 30,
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
                                  "${getLang(context, "Home")}",
                                  style: TextStyle(
                                      color: Colors.red,
                                      fontSize: SizeConfig.textMultiplier! * 2,
                                      fontWeight: FontWeight.normal,
                                      fontFamily: 'Arial'),
                                ),
                              ),
                            ),
                            onTap: () {
                              Navigator.of(context).pushAndRemoveUntil(
                                  MaterialPageRoute(
                                      builder: (context) => Dash()),
                                  (route) => false);
                            },
                          ),
                        ],
                      ),
                    ])),
            appBar: AppBar(
                elevation: 0,
                backgroundColor: Colors.white,
                automaticallyImplyLeading: false,
                title: Directionality(
                    textDirection: TextDirection.ltr,
                    child: Container(
                        margin: EdgeInsets.only(
                            top: SizeConfig.heightMultiplier! * 4,
                            //  left: SizeConfig.widthMultiplier!,
                            // right: SizeConfig.widthMultiplier!,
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
                                    Navigator.of(context).pushAndRemoveUntil(
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                CustomerCare()),
                                        (route) => false);
                                  },
                                  icon: Icon(Icons.arrow_back_ios_sharp,
                                      color: Colors.white,
                                      size:
                                          SizeConfig.imageSizeMultiplier! * 5),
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
                                  getLang(context, "Survey"),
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
            resizeToAvoidBottomInset: false,
            body: SingleChildScrollView(
                physics: AlwaysScrollableScrollPhysics(),
                child: AbsorbPointer(
                    absorbing: _absorbing,
                    child: loaded
                        ? Container(
                            padding: EdgeInsets.only(
                              top: SizeConfig.heightMultiplier! * 2,
                            ),
                            width: SizeConfig.widthMultiplier! * 100,
                            height: SizeConfig.heightMultiplier! * 130,
                            child: Column(
                                mainAxisAlignment: MainAxisAlignment
                                    .start, //Center Column contents vertically,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Row(children: [
                                    Expanded(
                                        child: Container(
                                            padding: EdgeInsets.only(
                                                left: SizeConfig
                                                        .widthMultiplier! *
                                                    5,
                                                right: SizeConfig
                                                        .widthMultiplier! *
                                                    5),
                                            // color: Colors.red,
                                            child: Text(lang == 'en'
                                                ? "you have ${servey.length} questions"
                                                : "لديك ${servey.length}أسئلة"))),
                                  ]),
                                  Container(
                                      // color: Colors.yellow,
                                      height:
                                          SizeConfig.heightMultiplier! * 100,
                                      width: SizeConfig.widthMultiplier! * 100,
                                      child: LayoutBuilder(builder:
                                          (BuildContext context,
                                              BoxConstraints
                                                  viewportConstraints) {
                                        return SingleChildScrollView(
                                            child: ConstrainedBox(
                                                constraints: BoxConstraints(
                                                    minHeight:
                                                        viewportConstraints
                                                                .maxHeight *
                                                            servey.length),
                                                child: GridView.builder(
                                                    scrollDirection:
                                                        Axis.vertical,
                                                    shrinkWrap: true,
                                                    physics: ScrollPhysics(),
                                                    gridDelegate:
                                                        SliverGridDelegateWithFixedCrossAxisCount(
                                                      crossAxisCount: 1,
                                                      mainAxisExtent: SizeConfig
                                                              .heightMultiplier! *
                                                          20,
                                                    ),
                                                    itemCount: servey.length,
                                                    itemBuilder:
                                                        (BuildContext ctx, i) {
                                                      _controllers.add(
                                                          new TextEditingController());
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
                                                        padding: EdgeInsets.only(
                                                            top: SizeConfig
                                                                .heightMultiplier!,
                                                            left: SizeConfig
                                                                .widthMultiplier!,
                                                            right: SizeConfig
                                                                .widthMultiplier!),
                                                        height: SizeConfig
                                                                .heightMultiplier! *
                                                            25,
                                                        decoration:
                                                            BoxDecoration(
                                                          color: Colors.white,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(10),
                                                          border: Border.all(
                                                            color: Color(
                                                                0xff707071),
                                                          ),
                                                        ),
                                                        child: Column(
                                                          children: [
                                                            Align(
                                                                alignment: lang ==
                                                                        'en'
                                                                    ? Alignment
                                                                        .centerLeft
                                                                    : Alignment
                                                                        .centerRight,
                                                                child: Text(lang ==
                                                                        'en'
                                                                    ? "${servey[i].question} "
                                                                    : "${servey[i].question_ar} ")),
                                                            SizedBox(
                                                              height: SizeConfig
                                                                  .heightMultiplier,
                                                            ),
                                                            if (servey[i]
                                                                    .answer_type ==
                                                                "text_field")
                                                              Container(
                                                                height: SizeConfig
                                                                        .heightMultiplier! *
                                                                    8,
                                                                width: SizeConfig
                                                                        .widthMultiplier! *
                                                                    90,
                                                                padding: EdgeInsets.only(
                                                                    left: SizeConfig
                                                                            .widthMultiplier! *
                                                                        3,
                                                                    right: SizeConfig
                                                                            .widthMultiplier! *
                                                                        3),
                                                                decoration:
                                                                    BoxDecoration(
                                                                  color: Colors
                                                                      .white,
                                                                  border: Border
                                                                      .all(
                                                                          color: Color(
                                                                              0xffD5D3D3), // set border color
                                                                          width:
                                                                              1.5), // set border width
                                                                  borderRadius: const BorderRadius
                                                                          .all(
                                                                      Radius.circular(
                                                                          10.0)), // set rounded corner radius
                                                                ),
                                                                child:
                                                                    TextField(
                                                                  onChanged:
                                                                      (value) {
                                                                    setState(
                                                                        () {
                                                                      print(
                                                                          "value of text ${value}");
                                                                    });
                                                                  },
                                                                  textAlignVertical:
                                                                      TextAlignVertical
                                                                          .center,
                                                                  textAlign: lang ==
                                                                          'ar'
                                                                      ? TextAlign
                                                                          .right
                                                                      : TextAlign
                                                                          .left,
                                                                  controller:
                                                                      _controllers[
                                                                          i],
                                                                  style:
                                                                      TextStyle(
                                                                    color: Color(
                                                                        0xffC1C1C1),
                                                                    fontSize:
                                                                        SizeConfig.textMultiplier! *
                                                                            2,
                                                                  ),
                                                                  decoration:
                                                                      InputDecoration(
                                                                    hintStyle: TextStyle(
                                                                        color: Color(
                                                                            0xffC1C1C1),
                                                                        fontSize:
                                                                            SizeConfig.textMultiplier! *
                                                                                2,
                                                                        fontFamily:
                                                                            "Arial"),
                                                                    border:
                                                                        InputBorder
                                                                            .none,
                                                                    hintText:
                                                                        "${getLang(context, "Enter your answer")}",
                                                                  ),
                                                                ),
                                                              ),
                                                            if (servey[i]
                                                                    .answer_type ==
                                                                "yes_or_no")
                                                              Row(children: [
                                                                Expanded(
                                                                    child: Container(
                                                                        height: SizeConfig.widthMultiplier! * 8,
                                                                        width: SizeConfig.widthMultiplier! * 40,
                                                                        //color: Colors.red,
                                                                        margin: EdgeInsets.all(2),
                                                                        padding: EdgeInsets.symmetric(horizontal: 4),
                                                                        alignment: Alignment.center,
                                                                        child: Row(
                                                                          mainAxisAlignment:
                                                                              MainAxisAlignment.start, //Center Row contents horizontally,
                                                                          crossAxisAlignment:
                                                                              CrossAxisAlignment.center,
                                                                          children: [
                                                                            InkWell(
                                                                                child: Container(
                                                                                  width: SizeConfig.widthMultiplier! * 40,
                                                                                  height: SizeConfig.heightMultiplier! * 8,
                                                                                  //  color: Colors.white,
                                                                                  margin: EdgeInsets.all(2),
                                                                                  padding: EdgeInsets.symmetric(horizontal: 4),
                                                                                  child: Row(
                                                                                    mainAxisAlignment: MainAxisAlignment.start, //Center Row contents horizontally,
                                                                                    crossAxisAlignment: CrossAxisAlignment.center,
                                                                                    children: [
                                                                                      Align(
                                                                                        alignment: Alignment.center,
                                                                                        child: Container(
                                                                                          width: SizeConfig.widthMultiplier! * 3,
                                                                                          height: SizeConfig.heightMultiplier! * 5,
                                                                                          child: Radio(
                                                                                            value: 1,
                                                                                            groupValue: int.parse(_yesNovalueList[i]),
                                                                                            activeColor: Colors.red,
                                                                                            onChanged: (value) {
                                                                                              setState(() {
                                                                                                _yesNovalue = 1;
                                                                                                _yesNovalueList[i] = "1";
                                                                                              });
                                                                                            },
                                                                                          ),
                                                                                        ),
                                                                                      ),
                                                                                      SizedBox(width: SizeConfig.widthMultiplier! * 2),
                                                                                      Container(
                                                                                        alignment: lang == 'ar' ? Alignment.centerRight : Alignment.centerLeft,
                                                                                        width: SizeConfig.widthMultiplier! * 20,
                                                                                        height: SizeConfig.heightMultiplier! * 5,
                                                                                        child: Text(
                                                                                          getLang(context, "Yes"),
                                                                                          style: TextStyle(color: Colors.black, fontSize: SizeConfig.textMultiplier! * 2, fontWeight: FontWeight.normal, fontFamily: 'Arial'),
                                                                                        ),
                                                                                      ),
                                                                                    ],
                                                                                  ),
                                                                                ),
                                                                                onTap: () {
                                                                                  setState(() {
                                                                                    _yesNovalue = 1;
                                                                                    _yesNovalueList[i] = "1";
                                                                                  });
                                                                                }),
                                                                            SizedBox(
                                                                              width: SizeConfig.widthMultiplier! * 2.5,
                                                                            ),
                                                                            InkWell(
                                                                                child: Container(
                                                                                  width: SizeConfig.widthMultiplier! * 40,
                                                                                  height: SizeConfig.heightMultiplier! * 8,
                                                                                  //  color: Colors.yellow,
                                                                                  margin: EdgeInsets.all(2),
                                                                                  padding: EdgeInsets.symmetric(horizontal: 4),
                                                                                  child: Row(
                                                                                    mainAxisAlignment: MainAxisAlignment.start, //Center Row contents horizontally,
                                                                                    crossAxisAlignment: CrossAxisAlignment.center,
                                                                                    children: [
                                                                                      Container(
                                                                                        width: SizeConfig.widthMultiplier! * 3,
                                                                                        height: SizeConfig.heightMultiplier! * 5,
                                                                                        child: Radio(
                                                                                          activeColor: Colors.red,
                                                                                          value: 2,
                                                                                          groupValue: int.parse(_yesNovalueList[i]),
                                                                                          onChanged: (value) {
                                                                                            setState(() {
                                                                                              _yesNovalue = 2;
                                                                                              _yesNovalueList[i] = "2";
                                                                                            });
                                                                                          },
                                                                                        ),
                                                                                      ),
                                                                                      SizedBox(width: SizeConfig.widthMultiplier! * 2),
                                                                                      Container(
                                                                                        //  color: Colors.red,
                                                                                        alignment: lang == 'ar' ? Alignment.centerRight : Alignment.centerLeft,
                                                                                        padding: EdgeInsets.zero,
                                                                                        width: SizeConfig.widthMultiplier! * 20,
                                                                                        height: SizeConfig.heightMultiplier! * 5,
                                                                                        child: Text(
                                                                                          getLang(context, "No"),
                                                                                          style: TextStyle(color: Colors.black, fontSize: SizeConfig.textMultiplier! * 2, fontWeight: FontWeight.normal, fontFamily: 'Arial'),
                                                                                        ),
                                                                                      ),
                                                                                    ],
                                                                                  ),
                                                                                ),
                                                                                onTap: () {
                                                                                  setState(() {
                                                                                    _yesNovalue = 2;
                                                                                    _yesNovalueList[i] = "2";
                                                                                  });
                                                                                }),
                                                                          ],
                                                                        ))),
                                                              ]),
                                                            if (servey[i]
                                                                    .answer_type ==
                                                                "rating_1_10")
                                                              Row(children: [
                                                                Expanded(
                                                                  child:
                                                                      Container(
                                                                    height:
                                                                        SizeConfig.heightMultiplier! *
                                                                            7,
                                                                    margin: EdgeInsets.symmetric(
                                                                        horizontal:
                                                                            SizeConfig.widthMultiplier!),
                                                                    padding: EdgeInsets.only(
                                                                        left: SizeConfig.widthMultiplier! *
                                                                            5,
                                                                        right: SizeConfig.widthMultiplier! *
                                                                            5),
                                                                    decoration:
                                                                        BoxDecoration(
                                                                      color: Colors
                                                                          .white,
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              12),
                                                                      border:
                                                                          Border
                                                                              .all(
                                                                        color: Color(
                                                                            0xff707070),
                                                                      ),
                                                                    ),
                                                                    child:
                                                                        DropdownButton2(
                                                                      isExpanded:
                                                                          true,
                                                                      underline:
                                                                          SizedBox
                                                                              .shrink(),
                                                                      hint: Row(
                                                                        children: [
                                                                          SizedBox(
                                                                            width:
                                                                                4,
                                                                          ),
                                                                          Expanded(
                                                                            child:
                                                                                Text(
                                                                              getLang(context, "Rate"),
                                                                              style: TextStyle(color: Color(0xff707070), fontSize: SizeConfig.textMultiplier! * 2, fontWeight: FontWeight.normal),
                                                                              overflow: TextOverflow.ellipsis,
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                      items: [
                                                                        '1',
                                                                        '2',
                                                                        '3',
                                                                        '4',
                                                                        '5',
                                                                        '6',
                                                                        '7',
                                                                        '8',
                                                                        '9',
                                                                        '10'
                                                                      ]
                                                                          .map((item) =>
                                                                              DropdownMenuItem<String>(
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
                                                                      value: selectedValue ==
                                                                              null
                                                                          ? selectedValue
                                                                          : ratingAnswer[
                                                                              i],
                                                                      onChanged:
                                                                          (value) {
                                                                        setState(
                                                                            () {
                                                                          selectedValue =
                                                                              value as String;
                                                                          ratingAnswer[i] =
                                                                              value as String;
                                                                        });

                                                                        print(
                                                                            selectedValue);
                                                                      },
                                                                      icon:
                                                                          RotatedBox(
                                                                        quarterTurns: lang ==
                                                                                "ar"
                                                                            ? 3
                                                                            : 1,
                                                                        child:
                                                                            Icon(
                                                                          Icons
                                                                              .arrow_forward_ios_sharp,
                                                                          size: SizeConfig.imageSizeMultiplier! *
                                                                              3,
                                                                          color:
                                                                              Colors.black,
                                                                        ),
                                                                      ),
                                                                      dropdownMaxHeight:
                                                                          200,
                                                                      //  dropdownWidth: 200,
                                                                      dropdownPadding:
                                                                          null,
                                                                      dropdownDecoration:
                                                                          BoxDecoration(
                                                                        borderRadius:
                                                                            BorderRadius.circular(14),
                                                                        //color: Colors.redAccent,
                                                                      ),
                                                                      dropdownElevation:
                                                                          8,
                                                                      scrollbarRadius:
                                                                          const Radius.circular(
                                                                              40),
                                                                      scrollbarThickness:
                                                                          6,
                                                                      scrollbarAlwaysShow:
                                                                          true,
                                                                      //  offset: const Offset(-20, 0),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ]),
                                                            if (servey[i]
                                                                    .answer_type ==
                                                                "multiple_choice")
                                                              Row(children: [
                                                                Expanded(
                                                                  child:
                                                                      Container(
                                                                    height:
                                                                        SizeConfig.heightMultiplier! *
                                                                            7,
                                                                    margin: EdgeInsets.symmetric(
                                                                        horizontal:
                                                                            SizeConfig.widthMultiplier!),
                                                                    padding: EdgeInsets.only(
                                                                        left: SizeConfig.widthMultiplier! *
                                                                            5,
                                                                        right: SizeConfig.widthMultiplier! *
                                                                            5),
                                                                    decoration:
                                                                        BoxDecoration(
                                                                      color: Colors
                                                                          .white,
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              12),
                                                                      border:
                                                                          Border
                                                                              .all(
                                                                        color: Color(
                                                                            0xff707070),
                                                                      ),
                                                                    ),
                                                                    child:
                                                                        DropdownButton2(
                                                                      isExpanded:
                                                                          true,
                                                                      underline:
                                                                          SizedBox
                                                                              .shrink(),
                                                                      hint: Row(
                                                                        children: [
                                                                          SizedBox(
                                                                            width:
                                                                                4,
                                                                          ),
                                                                          Expanded(
                                                                            child:
                                                                                Text(
                                                                              getLang(context, "Select Answer"),
                                                                              style: TextStyle(color: Color(0xff707070), fontSize: SizeConfig.textMultiplier! * 2, fontWeight: FontWeight.normal),
                                                                              overflow: TextOverflow.ellipsis,
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                      items: multipleChoices
                                                                          .map((item) => DropdownMenuItem<String>(
                                                                                value: item.id,
                                                                                child: Text(
                                                                                  lang == 'en' ? item.answer_en : item.answer_ar,
                                                                                  style: TextStyle(
                                                                                    fontSize: 14,
                                                                                    fontWeight: FontWeight.bold,
                                                                                    color: Color(0xff707070),
                                                                                  ),
                                                                                  overflow: TextOverflow.ellipsis,
                                                                                ),
                                                                              ))
                                                                          .toList(),
                                                                      value: selectedValue1 ==
                                                                              null
                                                                          ? selectedValue1
                                                                          : selectAnswer[
                                                                              i],
                                                                      onChanged:
                                                                          (value) {
                                                                        setState(
                                                                            () {
                                                                          selectedValue1 =
                                                                              value as String;
                                                                          selectAnswer[i] =
                                                                              value as String;
                                                                        });

                                                                        print(
                                                                            selectedValue1);
                                                                      },
                                                                      icon:
                                                                          RotatedBox(
                                                                        quarterTurns: lang ==
                                                                                "ar"
                                                                            ? 3
                                                                            : 1,
                                                                        child:
                                                                            Icon(
                                                                          Icons
                                                                              .arrow_forward_ios_sharp,
                                                                          size: SizeConfig.imageSizeMultiplier! *
                                                                              3,
                                                                          color:
                                                                              Colors.black,
                                                                        ),
                                                                      ),
                                                                      dropdownMaxHeight:
                                                                          200,
                                                                      //  dropdownWidth: 200,
                                                                      dropdownPadding:
                                                                          null,
                                                                      dropdownDecoration:
                                                                          BoxDecoration(
                                                                        borderRadius:
                                                                            BorderRadius.circular(14),
                                                                        //color: Colors.redAccent,
                                                                      ),
                                                                      dropdownElevation:
                                                                          8,
                                                                      scrollbarRadius:
                                                                          const Radius.circular(
                                                                              40),
                                                                      scrollbarThickness:
                                                                          6,
                                                                      scrollbarAlwaysShow:
                                                                          true,
                                                                      //  offset: const Offset(-20, 0),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ])
                                                          ],
                                                        ),
                                                      );
                                                    })));
                                      }))
                                ]))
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
                          ))))));
  }
}
