import 'package:flutter/material.dart';
import 'package:mse/Dash.dart';
import 'package:mse/applocal.dart';
import 'package:mse/classe/internalMsgClass.dart';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:mse/config.dart';
import 'package:mse/internalMsg.dart/oneMsg.dart';

class AllInternalMsg extends StatefulWidget {
  final String token;
  AllInternalMsg({Key? key, required this.token}) : super(key: key);

  @override
  State<AllInternalMsg> createState() => _AllInternalMsgState();
}

class _AllInternalMsgState extends State<AllInternalMsg> {
  List<InternalMsg> msg = [];
  Future<List<InternalMsg>> fetchMsg() async {
    final response = await http.get(
      Uri.parse('http://mse.mahgoubsons.com/your_messages/get_inbox'),
      // Send authorization headers to the backend.
      headers: {"TRONGATETOKEN": widget.token},
    );
    print("response ${response.body}");
    if (response.statusCode == 200) {
      var values = json.decode(response.body);
      // print("am here ${values.toString()}");
      if (values.length > 0) {
        for (int i = 0; i < values.length; i++) {
          if (values[i] != null) {
            Map<String, dynamic> map = values[i];
            msg.add(InternalMsg.fromJson(map));
            print("internal msg ${msg.length}");
          }
        }
      }
    }
    return msg;
  }

  bool loaded = false;
  @override
  void initState() {
    // TODO: implement initState
    fetchMsg().then((value) {
      setState(() {
        loaded = true;
      });
    });
    super.initState();
  }

  Widget build(BuildContext context) {
    return Scaffold(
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
                              Navigator.of(context).push(MaterialPageRoute(
                                  builder: (context) => Dash()));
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
                            "${getLang(context, "Your Inbox")} (${msg.length})",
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
                  )),
            )),
        body: SingleChildScrollView(
            child: Column(children: [
          loaded
              ? GridView.builder(
                  scrollDirection: Axis.vertical,
                  shrinkWrap: true,
                  physics: ScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 1,
                    mainAxisExtent: SizeConfig.heightMultiplier! * 20,
                  ),
                  itemCount: msg.length,
                  itemBuilder: (BuildContext ctx, i) {
                    return Container(
                        // color: Colors.red,
                        margin: EdgeInsets.only(
                            top: SizeConfig.heightMultiplier! * 2,
                            left: SizeConfig.widthMultiplier! * 2.5,
                            right: SizeConfig.widthMultiplier! * 2.5),
                        height: SizeConfig.heightMultiplier! * 25,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: Color(0xffe2e2e2),
                          ),
                        ),
                        child: Column(
                            mainAxisAlignment: MainAxisAlignment
                                .start, //Center Column contents vertically,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                      child: Container(
                                    alignment: Alignment.center,
                                    padding: EdgeInsets.only(left: 5, right: 5),
                                    height: SizeConfig.heightMultiplier! * 8,
                                    decoration: BoxDecoration(
                                      color: Colors.red,
                                      borderRadius: BorderRadius.circular(10),
                                      border: Border.all(
                                        color: Color(0xff707071),
                                      ),
                                    ),
                                    child: Row(children: [
                                      Text(msg[i].date_created,
                                          style: TextStyle(
                                              color: Colors.white,
                                              fontSize:
                                                  SizeConfig.textMultiplier! *
                                                      1.5)),
                                      Spacer(),
                                      InkWell(
                                        child: Text(
                                          getLang(context, "Open"),
                                          style: (TextStyle(
                                              decoration:
                                                  TextDecoration.underline,
                                              color: Colors.white,
                                              fontSize:
                                                  SizeConfig.textMultiplier! *
                                                      2)),
                                        ),
                                        onTap: () {
                                          Navigator.of(context)
                                              .pushAndRemoveUntil(
                                                  MaterialPageRoute(
                                                      builder: (context) =>
                                                          OneMsg(
                                                            msg: msg[i],
                                                          )),
                                                  (route) => false);
                                        },
                                      ),
                                      SizedBox(
                                        width:
                                            SizeConfig.widthMultiplier! * 1.5,
                                      )
                                    ]),
                                  )),
                                ],
                              ),
                              SizedBox(
                                height: SizeConfig.heightMultiplier,
                              ),
                              Row(
                                children: [
                                  Expanded(
                                    child: Container(
                                        alignment: Alignment.center,
                                        padding:
                                            EdgeInsets.only(left: 5, right: 5),
                                        height:
                                            SizeConfig.heightMultiplier! * 8,
                                        decoration: BoxDecoration(
                                          // color: Colors.red,
                                          borderRadius:
                                              BorderRadius.circular(10),
                                          border: Border.all(
                                            color: Color(0xff707071),
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment
                                              .center, //Center Column contents vertically,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Spacer(),
                                            Text(
                                                lang == 'en'
                                                    ? "From :"
                                                    : "المرسل:",
                                                style: TextStyle(
                                                    color: Colors.red,
                                                    fontSize: SizeConfig
                                                            .textMultiplier! *
                                                        1.5)),
                                            Text(msg[i].username,
                                                style: TextStyle(
                                                    color: Colors.red,
                                                    fontSize: SizeConfig
                                                            .textMultiplier! *
                                                        1.5)),
                                            Spacer(),
                                            VerticalDivider(color: Colors.grey),
                                            Spacer(),
                                            Text(
                                                lang == 'en'
                                                    ? "Subject :"
                                                    : "الموضوع:",
                                                style: TextStyle(
                                                    color: Colors.red,
                                                    fontSize: SizeConfig
                                                            .textMultiplier! *
                                                        1.5)),
                                            Text(msg[i].message_subject,
                                                style: TextStyle(
                                                    color: Colors.red,
                                                    fontSize: SizeConfig
                                                            .textMultiplier! *
                                                        1.5)),
                                            Spacer()
                                          ],
                                        )),
                                  ),
                                ],
                              ),
                            ]));
                  })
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
                ))
        ])));
  }
}
