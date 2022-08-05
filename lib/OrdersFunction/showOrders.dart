import 'package:flutter/material.dart';
import 'package:mse/API/OrderShowAPI.dart';
import 'package:mse/API/fetchOneOrderApi.dart';
import 'package:mse/Dash.dart';
import 'package:mse/OrdersFunction/showOneOrder.dart';
import 'package:mse/applocal.dart';
import 'package:mse/classe/ordersClasses/orders.dart';
import 'package:mse/closedart.dart';
import 'package:mse/config.dart';
import 'package:mse/main.dart';
import 'package:intl/intl.dart' as intl;

class ShowOrder extends StatefulWidget {
  const ShowOrder({Key? key}) : super(key: key);

  @override
  State<ShowOrder> createState() => _ShowOrderState();
}

class _ShowOrderState extends State<ShowOrder> {
  int _index = 0;
  var lang;
  final formatter = intl.NumberFormat.decimalPattern();
  var token;
  List<Order> myorder = [];
  @override
  void initState() {
    // TODO: implement initState
    setState(() {
      token = mySharedPreferences!.getString("token");

      lang = mySharedPreferences!.getString('lang');
    });

    OrderShowAPI().fetchOrder(token).then((value) {
      for (int i = 0; i < value.length; i++) {
        setState(() {
          myorder.add(value[i]);
        });
      }
    });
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
                                            builder: (context) => Dash()),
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
                                  "${getLang(context, "My Order List")} (${myorder.length})",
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
                child: Container(
                    padding: EdgeInsets.only(
                      top: SizeConfig.heightMultiplier! * 2,
                    ),
                    width: SizeConfig.widthMultiplier! * 100,
                    height: SizeConfig.heightMultiplier! * 130,
                    //   color: Colors.amber,
                    child: Column(
                        mainAxisAlignment: MainAxisAlignment
                            .start, //Center Column contents vertically,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                              //   color: Colors.yellow,
                              height: SizeConfig.heightMultiplier! * 100,
                              width: SizeConfig.widthMultiplier! * 100,
                              child: LayoutBuilder(builder:
                                  (BuildContext context,
                                      BoxConstraints viewportConstraints) {
                                return SingleChildScrollView(
                                    child: ConstrainedBox(
                                        constraints: BoxConstraints(
                                            minHeight:
                                                viewportConstraints.maxHeight *
                                                    myorder.length),
                                        child: GridView.builder(
                                            scrollDirection: Axis.vertical,
                                            shrinkWrap: true,
                                            physics: ScrollPhysics(),
                                            gridDelegate:
                                                SliverGridDelegateWithFixedCrossAxisCount(
                                              crossAxisCount: 1,
                                              mainAxisExtent:
                                                  SizeConfig.heightMultiplier! *
                                                      23,
                                            ),
                                            itemCount: myorder.length,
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
                                                  decoration: BoxDecoration(
                                                    color: Colors.white,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10),
                                                    border: Border.all(
                                                      color: Color(0xff707071),
                                                    ),
                                                  ),
                                                  child: Column(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .start, //Center Column contents vertically,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Row(children: [
                                                        Expanded(
                                                          child: Container(
                                                              padding: EdgeInsets
                                                                  .only(
                                                                      left: 5,
                                                                      right: 5),
                                                              height: SizeConfig
                                                                      .heightMultiplier! *
                                                                  8,
                                                              decoration:
                                                                  BoxDecoration(
                                                                color:
                                                                    Colors.red,
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            10),
                                                                border:
                                                                    Border.all(
                                                                  color: Color(
                                                                      0xff707071),
                                                                ),
                                                              ),
                                                              child: Row(
                                                                children: [
                                                                  Text(
                                                                    "${myorder[i].date_created_description}",
                                                                    style: TextStyle(
                                                                        color: Colors
                                                                            .white,
                                                                        fontSize:
                                                                            SizeConfig.textMultiplier! *
                                                                                1.2),
                                                                  ),
                                                                  VerticalDivider(
                                                                    color: Colors
                                                                        .white,
                                                                  ),
                                                                  Text(
                                                                    "${formatter.format(double.parse(myorder[i].mc_gross))} SDG",
                                                                    style: TextStyle(
                                                                        color: Colors
                                                                            .white,
                                                                        fontWeight:
                                                                            FontWeight
                                                                                .bold,
                                                                        fontSize:
                                                                            SizeConfig.textMultiplier! *
                                                                                1.2),
                                                                  ),
                                                                  VerticalDivider(
                                                                    color: Colors
                                                                        .white,
                                                                  ),
                                                                  Spacer(),
                                                                  Text(
                                                                    "${myorder[i].paid == '0' ? lang == 'en' ? "Unpaid" : "غير مدفوع" : lang == 'en' ? "Paid" : "مدفوع"}",
                                                                    style: TextStyle(
                                                                        color: Colors
                                                                            .white,
                                                                        fontSize:
                                                                            SizeConfig.textMultiplier! *
                                                                                1.2),
                                                                  ),
                                                                  Spacer(),
                                                                ],
                                                              )),
                                                        ),
                                                      ]),
                                                      Container(
                                                          margin:
                                                              EdgeInsets.all(5),
                                                          child: Row(children: [
                                                            Text(
                                                              lang == 'en'
                                                                  ? "Order Ref. ${myorder[i].id}"
                                                                  : "رقم مرجعي ${myorder[i].id}",
                                                              style: TextStyle(
                                                                  color: Colors
                                                                      .red,
                                                                  fontSize:
                                                                      SizeConfig
                                                                              .textMultiplier! *
                                                                          1.2),
                                                            ),
                                                            SizedBox(
                                                              width: SizeConfig
                                                                      .widthMultiplier! *
                                                                  15,
                                                            ),
                                                            Text(
                                                              lang == 'en'
                                                                  ? "Items. ${myorder[i].items.length}"
                                                                  : "عدد الطلبات ${myorder[i].items.length}",
                                                              style: TextStyle(
                                                                  color: Colors
                                                                      .red,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                  fontSize:
                                                                      SizeConfig
                                                                              .textMultiplier! *
                                                                          1.2),
                                                            ),
                                                          ])),
                                                      /* this to help to have both scroll x and y  NotificationListener<
                                                              OverscrollNotification>(
                                                          // Suppress OverscrollNotification events that escape from the inner scrollable
                                                          onNotification:
                                                              (notification) =>
                                                                  notification
                                                                      .metrics
                                                                      .axisDirection !=
                                                                  AxisDirection
                                                                      .down,
                                                          child: Container(
                                                            //  color: Colors.amber,
                                                            height: SizeConfig
                                                                    .heightMultiplier! *
                                                                20,
                                                            width: SizeConfig
                                                                    .widthMultiplier! *
                                                                100,
                                                            child: Container(
                                                              //     color: Colors.red,
                                                              height: SizeConfig
                                                                      .heightMultiplier! *
                                                                  20,
                                                              width: SizeConfig
                                                                      .widthMultiplier! *
                                                                  50,
                                                              child: GridView
                                                                  .builder(
                                                                shrinkWrap:
                                                                    true,
                                                                scrollDirection:
                                                                    Axis.horizontal,
                                                                // pageSnapping: false,
                                                                physics:
                                                                    ScrollPhysics(),
                                                                gridDelegate:
                                                                    SliverGridDelegateWithFixedCrossAxisCount(
                                                                  crossAxisCount:
                                                                      1,
                                                                  mainAxisExtent: myorder[i]
                                                                              .items
                                                                              .length >
                                                                          1
                                                                      ? SizeConfig
                                                                              .heightMultiplier! *
                                                                          24
                                                                      : SizeConfig
                                                                              .heightMultiplier! *
                                                                          40,
                                                                ),
                                                                itemCount:
                                                                    myorder[i]
                                                                        .items
                                                                        .length,
                                                                itemBuilder:
                                                                    (context,
                                                                        j) {
                                                                  return Transform
                                                                      .scale(
                                                                    scale: j ==
                                                                            _index
                                                                        ? 1
                                                                        : 0.95,
                                                                    child:
                                                                        Container(
                                                                      //color: Colors.blue,
                                                                      height:
                                                                          SizeConfig.heightMultiplier! *
                                                                              20,
                                                                      width:
                                                                          SizeConfig.widthMultiplier! *
                                                                              20,
                                                                      decoration:
                                                                          BoxDecoration(
                                                                        color: Colors
                                                                            .white,
                                                                        borderRadius:
                                                                            BorderRadius.circular(20),
                                                                        border:
                                                                            Border.all(
                                                                          color:
                                                                              Color(0xffe2e2e2),
                                                                        ),
                                                                      ),
                                                                      child: Row(
                                                                          mainAxisAlignment: MainAxisAlignment.center, //Center Row contents horizontally,
                                                                          crossAxisAlignment: CrossAxisAlignment.start, //Center Row contents vertically,
                                                                          children: [
                                                                            Container(
                                                                              // color: Colors.red,
                                                                              width: SizeConfig.widthMultiplier! * 10,
                                                                              height: SizeConfig.heightMultiplier! * 25,
                                                                              alignment: Alignment.center,
                                                                              child: Text(
                                                                                "${j + 1}",
                                                                                style: TextStyle(color: Colors.black, fontSize: SizeConfig.textMultiplier! * 1.2, fontWeight: FontWeight.bold),
                                                                              ),
                                                                            ),
                                                                            Expanded(
                                                                                child: Container(
                                                                                    width: SizeConfig.widthMultiplier! * 20,
                                                                                    padding: EdgeInsets.only(left: 5),
                                                                                    decoration: BoxDecoration(
                                                                                      // color: Colors.amber,
                                                                                      borderRadius: BorderRadius.only(topRight: lang == 'en' ? Radius.circular(20) : Radius.circular(0), topLeft: lang == 'ar' ? Radius.circular(20) : Radius.circular(0), bottomRight: lang == 'en' ? Radius.circular(20) : Radius.circular(0), bottomLeft: lang == 'ar' ? Radius.circular(20) : Radius.circular(0)),
                                                                                      border: Border.all(
                                                                                        color: Color.fromARGB(255, 185, 185, 185),
                                                                                      ),
                                                                                    ),
                                                                                    child: Row(children: [
                                                                                      Expanded(
                                                                                        child: Container(
                                                                                          //   color: Colors.white,
                                                                                          alignment: Alignment.center,
                                                                                          child: Column(
                                                                                              mainAxisAlignment: MainAxisAlignment.center, //Center Row contents horizontally,
                                                                                              crossAxisAlignment: CrossAxisAlignment.center, //Center Row contents vertically,
                                                                                              children: [
                                                                                                Container(
                                                                                                  margin: EdgeInsets.only(left: lang == 'en' ? SizeConfig.heightMultiplier! * 2.2 : 0, right: lang == 'ar' ? SizeConfig.heightMultiplier! * 2.2 : 0),
                                                                                                  alignment: lang == "en" ? Alignment.centerLeft : Alignment.centerRight,
                                                                                                  child: Text(
                                                                                                    lang == 'en' ? myorder[i].items[j].item_name_english : myorder[i].items[j].item_name_arabic,
                                                                                                    style: TextStyle(color: Colors.black, fontSize: SizeConfig.textMultiplier! * 1.4, fontWeight: FontWeight.bold),
                                                                                                  ),
                                                                                                ),
                                                                                                Container(
                                                                                                  margin: EdgeInsets.only(left: lang == 'en' ? SizeConfig.heightMultiplier! * 2.2 : 0, right: lang == 'ar' ? SizeConfig.heightMultiplier! * 2.2 : 0),
                                                                                                  alignment: lang == "en" ? Alignment.centerLeft : Alignment.centerRight,
                                                                                                  child: Text(
                                                                                                    myorder[i].items[j].item_code,
                                                                                                    style: TextStyle(color: Colors.black, fontSize: SizeConfig.textMultiplier! * 1.4, fontWeight: FontWeight.normal),
                                                                                                  ),
                                                                                                ),
                                                                                                SizedBox(
                                                                                                  height: SizeConfig.heightMultiplier,
                                                                                                ),
                                                                                                Container(
                                                                                                  margin: EdgeInsets.only(left: lang == 'en' ? SizeConfig.heightMultiplier! * 2.2 : 0, right: lang == 'ar' ? SizeConfig.heightMultiplier! * 2.2 : 0),
                                                                                                  alignment: lang == "en" ? Alignment.centerLeft : Alignment.centerRight,
                                                                                                  child: Text(
                                                                                                    formatter.format(double.parse(myorder[i].items[j].price)) + " SDG",
                                                                                                    style: TextStyle(color: Colors.red, fontSize: SizeConfig.textMultiplier! * 1.2, fontWeight: FontWeight.bold),
                                                                                                  ),
                                                                                                ),
                                                                                                Container(
                                                                                                  margin: EdgeInsets.only(left: lang == 'en' ? SizeConfig.heightMultiplier! * 2.2 : 0, right: lang == 'ar' ? SizeConfig.heightMultiplier! * 2.2 : 0),
                                                                                                  alignment: lang == "en" ? Alignment.centerLeft : Alignment.centerRight,
                                                                                                  child: Text(
                                                                                                    lang == 'en' ? "Quantity : ${myorder[i].items[j].item_qty}" : "الكمية:${myorder[i].items[j].item_qty}",
                                                                                                    style: TextStyle(color: Colors.black, fontSize: SizeConfig.textMultiplier! * 1.3, fontWeight: FontWeight.bold),
                                                                                                  ),
                                                                                                ),
                                                                                              ]),
                                                                                        ),
                                                                                      )
                                                                                    ])))
                                                                          ]),
                                                                    ),
                                                                  );
                                                                },
                                                              ),
                                                            ),
                                                          )),*/

                                                      Divider(),
                                                      Row(children: [
                                                        Expanded(
                                                            child: InkWell(
                                                          child: Center(
                                                              child: Text(
                                                            lang == 'en'
                                                                ? "View More"
                                                                : "تفاصيل أكثر ",
                                                            style: TextStyle(
                                                                color:
                                                                    Colors.red,
                                                                fontSize: SizeConfig
                                                                        .textMultiplier! *
                                                                    2),
                                                          )),
                                                          onTap: () {
                                                            ///api/get/store_orders/11
                                                            print(
                                                                "$token  id ${myorder[i].id} i ${i}  myorder[i]order_ref ${myorder[i].order_ref}");

                                                            Navigator.of(
                                                                    context)
                                                                .pushAndRemoveUntil(
                                                                    MaterialPageRoute(
                                                                        builder: (context) =>
                                                                            ShowOneOrder(
                                                                              token: token,
                                                                              id: myorder[i].order_ref,
                                                                            )),
                                                                    (route) =>
                                                                        false);
                                                          },
                                                        ))
                                                      ])
                                                    ],
                                                  ));
                                            })));
                              })),
                        ])))));
  }
}
