import 'package:flutter/material.dart';
import 'package:mse/Dash.dart';
import 'package:mse/applocal.dart';
import 'package:mse/classe/internalMsgClass.dart';
import 'package:mse/config.dart';
import 'package:mse/internalMsg.dart/allMsg.dart';

class OneMsg extends StatefulWidget {
  InternalMsg msg;
  OneMsg({Key? key, required this.msg}) : super(key: key);

  @override
  State<OneMsg> createState() => _OneMsgState();
}

class _OneMsgState extends State<OneMsg> {
  @override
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
                                  builder: (context) => AllInternalMsg(
                                        token: token!,
                                      )));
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
                            "${getLang(context, "Message Details")}",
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
        bottomSheet: Container(
          height: SizeConfig.heightMultiplier! * 10,
          padding: EdgeInsets.only(
              left: SizeConfig.widthMultiplier! * 2.5,
              right: SizeConfig.widthMultiplier! * 2.5),
          child: Row(
            mainAxisAlignment:
                MainAxisAlignment.center, //Center Row contents horizontally,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              InkWell(
                  child: Container(
                    height: SizeConfig.heightMultiplier! * 7,
                    width: SizeConfig.widthMultiplier! * 50,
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
                        child: Row(
                            mainAxisAlignment: MainAxisAlignment
                                .center, //Center Row contents horizontally,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                          Center(
                              child: Icon(
                            Icons.mail_outline,
                            color: Colors.red,
                            size: SizeConfig.imageSizeMultiplier! * 8,
                          )),
                          Text(
                            getLang(context, "Reply"),
                            style: TextStyle(
                                color: Colors.red,
                                fontSize: SizeConfig.textMultiplier! * 3,
                                fontWeight: FontWeight.normal,
                                fontFamily: 'Arial'),
                          ),
                        ])),
                  ),
                  onTap: () async {}),
              Spacer(),
              InkWell(
                child: Container(
                  height: SizeConfig.heightMultiplier! * 7,
                  width: SizeConfig.widthMultiplier! * 40,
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
                  Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(builder: (context) => Dash()),
                      (route) => false);
                },
              ),
            ],
          ),
        ),
        body: SingleChildScrollView(
            child: Column(children: [
          Card(
              child: Container(
            //   color: Colors.red,
            height: SizeConfig.heightMultiplier! * 100,
            width: SizeConfig.widthMultiplier! * 100,
            margin: EdgeInsets.all(SizeConfig.heightMultiplier! * 5),
            padding: EdgeInsets.all(SizeConfig.heightMultiplier! * 2),
            decoration: BoxDecoration(
              border: Border.all(color: Color(0xff707071)),
              borderRadius: BorderRadius.circular(5),
            ),
            child: Column(
              mainAxisAlignment:
                  MainAxisAlignment.start, //Center Column contents vertically,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      alignment: lang == 'en'
                          ? Alignment.centerLeft
                          : Alignment.centerRight,
                      // height: SizeConfig.heightMultiplier! * 8,
                      child: Text(
                        getLang(context, "Date Created"),
                        style: TextStyle(
                          color: Colors.red,
                          fontSize: SizeConfig.textMultiplier! * 1.7,
                        ),
                      ),
                    ),
                    SizedBox(
                      width: SizeConfig.widthMultiplier! * 1.2,
                    ),
                    Container(
                      alignment: lang == 'en'
                          ? Alignment.centerLeft
                          : Alignment.centerRight,
                      // height: SizeConfig.heightMultiplier! * 8,
                      child: Text(
                        widget.msg.date_created,
                        style: TextStyle(
                          color: Colors.blueGrey,
                          fontSize: SizeConfig.textMultiplier! * 1.7,
                        ),
                      ),
                    ),
                  ],
                ),
                Divider(),
                Row(
                  children: [
                    Container(
                      alignment: lang == 'en'
                          ? Alignment.centerLeft
                          : Alignment.centerRight,
                      // height: SizeConfig.heightMultiplier! * 8,
                      child: Text(
                        getLang(context, "Sent From"),
                        style: TextStyle(
                          color: Colors.red,
                          fontSize: SizeConfig.textMultiplier! * 1.7,
                        ),
                      ),
                    ),
                    SizedBox(
                      width: SizeConfig.widthMultiplier! * 1.2,
                    ),
                    Container(
                      alignment: lang == 'en'
                          ? Alignment.centerLeft
                          : Alignment.centerRight,
                      // height: SizeConfig.heightMultiplier! * 8,
                      child: Text(
                        widget.msg.username,
                        style: TextStyle(
                          color: Colors.blueGrey,
                          fontSize: SizeConfig.textMultiplier! * 1.7,
                        ),
                      ),
                    ),
                  ],
                ),
                Divider(),
                Row(
                  children: [
                    Container(
                      alignment: lang == 'en'
                          ? Alignment.centerLeft
                          : Alignment.centerRight,
                      // height: SizeConfig.heightMultiplier! * 8,
                      child: Text(
                        getLang(context, "Message Subject"),
                        style: TextStyle(
                          color: Colors.red,
                          fontSize: SizeConfig.textMultiplier! * 1.7,
                        ),
                      ),
                    ),
                    SizedBox(
                      width: SizeConfig.widthMultiplier! * 1.2,
                    ),
                    Container(
                      alignment: lang == 'en'
                          ? Alignment.centerLeft
                          : Alignment.centerRight,
                      // height: SizeConfig.heightMultiplier! * 8,
                      child: Text(
                        widget.msg.message_subject,
                        style: TextStyle(
                          color: Colors.blueGrey,
                          fontSize: SizeConfig.textMultiplier! * 1.7,
                        ),
                      ),
                    ),
                  ],
                ),
                Divider(),
                Container(
                  alignment: lang == 'en'
                      ? Alignment.centerLeft
                      : Alignment.centerRight,
                  //  height: SizeConfig.heightMultiplier! * 8,
                  child: Text(
                    widget.msg.message_body,
                    style: TextStyle(
                        color: Color(0xff707071),
                        fontSize: SizeConfig.textMultiplier! * 1.5),
                  ),
                )
              ],
            ),
          ))
        ])));
  }
}
