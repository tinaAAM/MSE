import 'package:flutter/material.dart';
import 'package:mse/Dash.dart';
import 'package:mse/applocal.dart';
import 'package:mse/classe/BestBracticeClass.dart';
import 'package:mse/closedart.dart';
import 'package:mse/config.dart';
import 'dart:ui' as ui;

class bestPractice extends StatefulWidget {
  BestPracticeClass type;
  List<BestPracticeClass> menue;
  int index;
  bestPractice(
      {required this.type, Key? key, required this.menue, required this.index})
      : super(key: key);

  @override
  State<bestPractice> createState() => _bestPracticeState();
}

class _bestPracticeState extends State<bestPractice> {
  int length = 0;

  @override
  void initState() {
    setState(() {
      length = widget.menue.length;
    });
    super.initState();
  }

  Widget build(BuildContext context) {
    return WillPopScope(
        onWillPop: new closeDart(context).onBackPressed,
        child: Scaffold(
            resizeToAvoidBottomInset: true,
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
                        width: SizeConfig.widthMultiplier! * 12,
                        //   margin:
                        //  const EdgeInsets.symmetric(horizontal: 50),
                        decoration: BoxDecoration(
                          color: widget.index == (length - 1)
                              ? Color(0xff707071)
                              : Colors.white,
                          borderRadius: BorderRadius.circular(40),
                          border: Border.all(
                            color: widget.index == (length - 1)
                                ? Color(0xff707071)
                                : Color(0xffEA2127),
                          ),
                        ),
                        child: Center(
                            child: Row(
                                mainAxisAlignment: MainAxisAlignment
                                    .center, //Center Row contents horizontally,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                              Text(
                                "<<",
                                style: TextStyle(
                                    color: widget.index == (length - 1)
                                        ? Colors.white
                                        : Colors.red,
                                    fontSize: SizeConfig.textMultiplier! * 3,
                                    fontWeight: FontWeight.normal,
                                    fontFamily: 'Arial'),
                              ),
                            ])),
                      ),
                      onTap: () async {
                        if (widget.index < (length - 1)) {
                          setState(() {
                            widget.index = widget.index + 1;
                            widget.type = widget.menue[widget.index];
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
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(40),
                          border: Border.all(color: Colors.red)),
                      child: Center(
                        child: Text(
                          getLang(context, "Home"),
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
                          MaterialPageRoute(builder: (context) => Dash()),
                          (route) => false);
                    },
                  ),
                  Spacer(),
                  InkWell(
                    child: Container(
                      height: SizeConfig.heightMultiplier! * 7,
                      width: SizeConfig.widthMultiplier! * 12,
                      //   margin:
                      //  const EdgeInsets.symmetric(horizontal: 50),
                      decoration: BoxDecoration(
                        color: widget.index > 0
                            ? Color(0xffEA2127)
                            : Color(0xff707071),
                        borderRadius: BorderRadius.circular(40),
                      ),
                      child: Center(
                        child: Text(
                          ">>",
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: SizeConfig.textMultiplier! * 3,
                              fontWeight: FontWeight.normal,
                              fontFamily: 'Arial'),
                        ),
                      ),
                    ),
                    onTap: () {
                      if (widget.index > 0) {
                        setState(() {
                          widget.index = widget.index - 1;
                          widget.type = widget.menue[widget.index];
                        });
                      }
                    },
                  ),
                ],
              ),
            ),
            body: Container(
                //color: Colors.amber,
                margin: EdgeInsets.only(
                  top: SizeConfig.heightMultiplier! * 2,
                  left: SizeConfig.widthMultiplier!,
                  right: SizeConfig.widthMultiplier!,
                ),
                width: SizeConfig.widthMultiplier! * 100,
                height: SizeConfig.heightMultiplier! * 100,
                child: Column(children: <Widget>[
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
                                      "${lang == 'en' ? widget.type.title_english : widget.type.title_arabic}",
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize:
                                              SizeConfig.textMultiplier! * 1.5,
                                          fontWeight: FontWeight.bold,
                                          fontFamily: 'Arial'),
                                    ),
                                  ))),
                              Spacer(),
                            ],
                          )),
                    ),
                  ),
                  Expanded(
                      flex: 1,
                      child: Container(
                        alignment: lang == 'en'
                            ? Alignment.centerLeft
                            : Alignment.centerRight,
                        // color: Colors.red,
                        margin: EdgeInsets.all(5),
                        padding: EdgeInsets.all(5),
                        height: SizeConfig.heightMultiplier! * 10,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.2),
                              spreadRadius: 3,
                              blurRadius: 10,
                              offset:
                                  Offset(0, 3), // changes position of shadow
                            ),
                          ],
                        ),
                        child: Text(
                          lang == 'en'
                              ? widget.type.content_english
                              : widget.type.content_arabic,
                          style: TextStyle(
                              fontSize: SizeConfig.textMultiplier! * 1.5),
                        ),
                      )),
                ]))));
  }
}
