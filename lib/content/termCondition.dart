import 'package:flutter/material.dart';
import 'package:mse/API/contentAPI.dart';
import 'package:mse/Dash.dart';
import 'package:mse/applocal.dart';
import 'package:mse/classe/contentClass.dart';
import 'package:mse/closedart.dart';
import 'package:mse/config.dart';

class TermCondition extends StatefulWidget {
  final bool afterregister;
  TermCondition({Key? key, required this.afterregister}) : super(key: key);

  @override
  State<TermCondition> createState() => _TermConditionState();
}

class _TermConditionState extends State<TermCondition> {
  bool value = false;
  bool loaded = false;
  List<Content> content = [];
  @override
  void initState() {
    // TODO: implement initState

    ContentAPI().fetchContent().then((value) {
      for (int i = 0; i < value.length; i++) {
        if (value[i] != null && value[i].url_string == "terms--conditions") {
          content.add(value[i]);
          print("refund $value[i]");
        }
      }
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
          resizeToAvoidBottomInset: true,
          bottomSheet: loaded
              ? Container(
                  padding: EdgeInsets.only(
                      top: SizeConfig.heightMultiplier! * 2.5,
                      left: SizeConfig.widthMultiplier!,
                      right: SizeConfig.widthMultiplier!),
                  // color: Colors.green,
                  height: SizeConfig.heightMultiplier! * 20,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: Color(0xff717170),
                    ),
                  ),
                  child: Column(
                      mainAxisAlignment: MainAxisAlignment
                          .center, //Center Column contents vertically,
                      crossAxisAlignment: CrossAxisAlignment
                          .center, //Center Column contents horizontally,
                      children: [
                        if (widget.afterregister)
                          Container(
                              // color: Colors.red,
                              height: SizeConfig.heightMultiplier! * 5,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment
                                    .center, //Center Row contents horizontally,
                                crossAxisAlignment: CrossAxisAlignment
                                    .center, //Center Row contents vertically,
                                children: [
                                  Expanded(
                                    child: Container(
                                      alignment: lang == 'en'
                                          ? Alignment.centerLeft
                                          : Alignment.centerRight,
                                      width: SizeConfig.widthMultiplier! * 30,
                                      margin: EdgeInsets.only(
                                          left: lang == 'en'
                                              ? SizeConfig.heightMultiplier! *
                                                  2.2
                                              : 0,
                                          right: lang == 'ar'
                                              ? SizeConfig.heightMultiplier! *
                                                  2.2
                                              : 0),
                                      child: Text(
                                        lang == "en"
                                            ? "Yes, I accept term and condition"
                                            : "نعم أوافق على البنود و الشروط",
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    1.5,
                                            fontWeight: FontWeight.bold,
                                            fontFamily: 'Arial'),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                      child: Container(
                                    alignment: Alignment.centerRight,
                                    // color: Colors.amber,
                                    width: SizeConfig.widthMultiplier! * 15,
                                    margin: EdgeInsets.only(
                                        right: SizeConfig.widthMultiplier! * 5),
                                    child: Checkbox(
                                      activeColor: Colors.red,
                                      value: value,
                                      onChanged: (value) {
                                        setState(() {
                                          this.value = !this.value;
                                          print("this.value${this.value}");
                                        });
                                      },
                                    ), //Checkbox
                                  ))
                                ],
                              )),
                        Spacer(),
                        InkWell(
                          child: Container(
                            margin: EdgeInsets.all(5),
                            height: SizeConfig.heightMultiplier! * 7,
                            width: SizeConfig.widthMultiplier! * 95,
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
                          onTap: () {
                            print(
                                "this.value || widget.afterregister${this.value || widget.afterregister}");
                            if (this.value) {
                              Navigator.of(context).pushAndRemoveUntil(
                                  MaterialPageRoute(
                                      builder: (context) => Dash()),
                                  (route) => false);
                            } else {
                              if (!widget.afterregister)
                                Navigator.of(context).pushAndRemoveUntil(
                                    MaterialPageRoute(
                                        builder: (context) => Dash()),
                                    (route) => false);
                            }
                          },
                        ),
                      ]))
              : Row() /* Row(children: [
            Column(children: [
              InkWell(
                child: Container(
                  margin: EdgeInsets.all(5),
                  height: SizeConfig.heightMultiplier! * 7,
                  width: SizeConfig.widthMultiplier! * 95,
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
                onTap: () {
                  Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(builder: (context) => Dash()),
                      (route) => false);
                },
              ),
            ]),
          ]),*/
          ,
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
                        .start, //Center Row contents horizontally,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Align(
                        alignment: Alignment.center,
                        child: IconButton(
                          onPressed: () {
                            Navigator.of(context).pushAndRemoveUntil(
                                MaterialPageRoute(builder: (context) => Dash()),
                                (route) => false);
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
                              "${getLang(context, "Terms & Conditions")}",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: SizeConfig.textMultiplier! * 2.5,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'Arial'),
                            ),
                          ))),
                      Spacer(),
                    ],
                  )),
            ),
          ),
          body: loaded
              ? Center(
                  child: Container(
                      margin: EdgeInsets.only(
                          top: SizeConfig.heightMultiplier! * 2,
                          //  left: SizeConfig.widthMultiplier!,
                          //right: SizeConfig.widthMultiplier!,
                          bottom: SizeConfig.heightMultiplier! * 4),
                      width: SizeConfig.widthMultiplier! * 100,
                      height: SizeConfig.heightMultiplier! * 100,
                      // decoration: BoxDecoration(
                      //  color: Colors.blue,
                      //   borderRadius: BorderRadius.circular(18),
                      //  ),
                      child: Column(children: <Widget>[
                        Expanded(
                            child: SingleChildScrollView(
                                physics: AlwaysScrollableScrollPhysics(),
                                child: Card(
                                    child: Container(
                                        margin: EdgeInsets.only(
                                          left: SizeConfig.widthMultiplier! * 4,
                                          right:
                                              SizeConfig.widthMultiplier! * 4,
                                          bottom:
                                              SizeConfig.heightMultiplier! * 4,
                                        ),
                                        child: Text(lang == 'en'
                                            ? content[0].page_body_english
                                            : content[0].page_body_arabic)))))
                      ])))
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
        ));
  }
}
