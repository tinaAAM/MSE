import 'package:flutter/material.dart';
import 'package:mse/Dash.dart';
import 'package:mse/OrdersFunction/showOrders.dart';
import 'package:mse/closedart.dart';
import 'package:mse/config.dart';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:mse/notificationservice.dart';

class ConfermationOrderMsg extends StatefulWidget {
  final String refranceOrderNumber;
  ConfermationOrderMsg({Key? key, required this.refranceOrderNumber})
      : super(key: key);

  @override
  State<ConfermationOrderMsg> createState() => _ConfermationOrderMsgState();
}

class _ConfermationOrderMsgState extends State<ConfermationOrderMsg> {
  NotificationService service = NotificationService();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    service.initNotification();
  }

  Widget build(BuildContext context) {
    return WillPopScope(
        onWillPop: new closeDart(context).onBackPressed,
        child: Scaffold(
            body: Container(
                width: SizeConfig.widthMultiplier! * 100,
                height: SizeConfig.heightMultiplier! * 100,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment
                      .center, //Center Row contents horizontally,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Center(
                        child: Text(
                      lang == 'en'
                          ? "Confermation order number is ${widget.refranceOrderNumber}"
                          : "لقد تم طلبك بنجاح ورقم الطلب : ${widget.refranceOrderNumber}",
                      style: TextStyle(
                          fontSize: SizeConfig.textMultiplier! * 2,
                          color: Color(0xff707071)),
                    )),
                    Row(
                      mainAxisAlignment: MainAxisAlignment
                          .center, //Center Row contents horizontally,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        InkWell(
                          child: Container(
                            //   color: Colors.red,
                            height: SizeConfig.heightMultiplier! * 12,
                            child: Center(
                              child: Container(
                                height: SizeConfig.heightMultiplier! * 7,
                                width: SizeConfig.widthMultiplier! * 30,
                                //   margin:
                                //  const EdgeInsets.symmetric(horizontal: 50),
                                decoration: BoxDecoration(
                                  color: Color(0xffEA2127),
                                  borderRadius: BorderRadius.circular(40),
                                ),
                                child: Center(
                                  child: Text(
                                    lang == "en" ? "Home" : "صفحة الرئيسية",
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
                          onTap: () {
                            service
                                .showNotification(
                                    id: 0,
                                    title: lang == 'en'
                                        ? "Successfully requested"
                                        : "تم الطلب بنجاح",
                                    body: lang == 'en'
                                        ? "Confermation order number is ${widget.refranceOrderNumber}"
                                        : "الرقم المرجعي ${widget.refranceOrderNumber}")
                                .then((value) => Navigator.of(context)
                                    .pushAndRemoveUntil(
                                        MaterialPageRoute(
                                            builder: (context) => Dash()),
                                        (route) => false));
                          },
                        ),
                        SizedBox(
                          width: SizeConfig.widthMultiplier,
                        ),
                        InkWell(
                          child: Container(
                            //   color: Colors.red,
                            height: SizeConfig.heightMultiplier! * 12,
                            child: Center(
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
                                    lang == 'en'
                                        ? "Show Orders"
                                        : "عرض الطلبات",
                                    style: TextStyle(
                                        color: Colors.red,
                                        fontSize:
                                            SizeConfig.textMultiplier! * 2,
                                        fontWeight: FontWeight.normal,
                                        fontFamily: 'Arial'),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          onTap: () {
                            service
                                .showNotification(
                                    id: 0,
                                    title: lang == 'en'
                                        ? "Successfully requested"
                                        : "تم الطلب بنجاح",
                                    body: lang == 'en'
                                        ? "Confermation order number is ${widget.refranceOrderNumber}"
                                        : "الرقم المرجعي ${widget.refranceOrderNumber}")
                                .then((value) => Navigator.of(context)
                                    .pushAndRemoveUntil(
                                        MaterialPageRoute(
                                            builder: (context) => ShowOrder()),
                                        (route) => false));
                          },
                        )
                      ],
                    )
                  ],
                ))));
  }
}
