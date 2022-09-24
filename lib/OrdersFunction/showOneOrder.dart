import 'package:flutter/material.dart';
import 'package:mse/API/fetchOneOrderApi.dart';
import 'package:mse/Dash.dart';
import 'package:mse/OrdersFunction/showOrders.dart';
import 'package:mse/applocal.dart';
import 'package:mse/classe/ordersClasses/orders.dart';
import 'package:mse/closedart.dart';
import 'package:mse/config.dart';
import 'package:mse/main.dart';
import 'package:intl/intl.dart' as intl;

class ShowOneOrder extends StatefulWidget {
  final String token;
  final String id;
  ShowOneOrder({Key? key, required this.token, required this.id})
      : super(key: key);

  @override
  State<ShowOneOrder> createState() => _ShowOneOrderState();
}

class _ShowOneOrderState extends State<ShowOneOrder> {
  List<Order> myOrder = [];
  bool loaded = false;
  var lang;
  int _index = 0;
  final formatter = intl.NumberFormat.decimalPattern();
  @override
  void initState() {
    FetchOneOrderApi().fetchOrder(widget.token, widget.id).then((value) {
      setState(() {
        print("value ${value.first.id}");
        //print("value ${Order.fromJson(value.first.)}");
        myOrder.add(value.first);
        loaded = true;
        lang = mySharedPreferences!.getString('lang');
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
                                            builder: (context) => ShowOrder()),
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
                                  getLang(context, "My order detials"),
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
                              Row(
                                children: [
                                  Expanded(
                                      child: Container(
                                          color: Colors.red,
                                          margin: EdgeInsets.all(10),
                                          alignment: Alignment.center,
                                          child: Text(
                                            lang == 'en'
                                                ? "Date: ${myOrder.first.date_created_description}"
                                                : "التاريخ: ${myOrder.first.date_created_description}",
                                            style: TextStyle(
                                                color: Colors.white,
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        1.8),
                                          ))),
                                ],
                              ),
                              Row(
                                children: [
                                  Expanded(
                                      child: Container(
                                          color: Colors.red,
                                          margin: EdgeInsets.all(10),
                                          alignment: Alignment.center,
                                          child: Text(
                                            lang == 'en'
                                                ? "Total: ${formatter.format(double.parse(myOrder.first.mc_gross))}"
                                                : " المبلغ الاجمالي :${formatter.format(double.parse(myOrder.first.mc_gross))}",
                                            style: TextStyle(
                                                color: Colors.white,
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        1.8),
                                          ))),
                                ],
                              ),
                              Row(
                                children: [
                                  Expanded(
                                      child: Container(
                                          color: Colors.white,
                                          margin: EdgeInsets.all(5),
                                          alignment: Alignment.center,
                                          child: Text(
                                            "${myOrder.first.paid == '0' ? lang == 'en' ? "Unpaid" : "غير مدفوع" : lang == 'en' ? "Paid" : "مدفوع"}",
                                            style: TextStyle(
                                                color: myOrder.first.paid == '0'
                                                    ? Colors.red
                                                    : Colors.green,
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        1.8),
                                          ))),
                                ],
                              ),
                              Row(
                                children: [
                                  Expanded(
                                      child: Container(
                                          color: Colors.red,
                                          margin: EdgeInsets.all(10),
                                          alignment: Alignment.center,
                                          child: Text(
                                            lang == "en"
                                                ? "Delivery Address"
                                                : "العنوان",
                                            style: TextStyle(
                                                color: Colors.white,
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        1.8),
                                          ))),
                                ],
                              ),
                              Row(
                                children: [
                                  Expanded(
                                      child: Container(
                                          color: Colors.white,
                                          margin: EdgeInsets.all(10),
                                          alignment: Alignment.center,
                                          child: Text(
                                            "${myOrder.first.delivery_address}",
                                            style: TextStyle(
                                                color: Color(0xff707071),
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        1.8),
                                          ))),
                                ],
                              ),
                              double.parse(myOrder.first.mc_shipping) > 0 ?
                              Row(
                                children: [
                                  Expanded(
                                      child: Container(
                                          color: Colors.white,
                                          margin: EdgeInsets.all(10),
                                          alignment: Alignment.center,
                                          child: Text(
                                            lang == 'ar' ?
                                            "الشحن : "+" ${myOrder.first.mc_shipping} SDG":
                                            "Shipping : "+" ${myOrder.first.mc_shipping} SDG"
                                            ,
                                            style: TextStyle(
                                                color: Color(0xff707071),
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        1.8),
                                          ))),
                                ],
                              ):Container(),
                              Row(
                                children: [
                                  Expanded(
                                      child: Container(
                                          color: Colors.red,
                                          margin: EdgeInsets.all(10),
                                          alignment: Alignment.center,
                                          child: Text(
                                            getLang(context, "Payment Method"),
                                            style: TextStyle(
                                                color: Colors.white,
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        1.8),
                                          ))),
                                ],
                              ),
                              Row(
                                children: [
                                  Expanded(
                                      child: Container(
                                          color: Colors.white,
                                          margin: EdgeInsets.all(10),
                                          alignment: Alignment.center,
                                          child: Text(
                                            "${myOrder.first.transaction_type_english}",
                                            style: TextStyle(
                                                color: Color(0xff707071),
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        1.8),
                                          ))),
                                ],
                              ),
                              Row(
                                children: [
                                  Expanded(
                                      child: Container(
                                          color: Colors.red,
                                          margin: EdgeInsets.all(10),
                                          alignment: Alignment.center,
                                          child: Text(
                                            getLang(
                                                context, "Review Your Order"),
                                            style: TextStyle(
                                                color: Colors.white,
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        1.8),
                                          ))),
                                ],
                              ),
                              SizedBox(
                                height: SizeConfig.heightMultiplier! * 1.5,
                              ),
                              Container(
                                  //  color: Colors.red,
                                  height: SizeConfig.heightMultiplier! * 25,
                                  width: SizeConfig.widthMultiplier! * 100,
                                  child: PageView.builder(
                                      padEnds: false,
                                      scrollDirection: Axis.horizontal,
                                      // pageSnapping: false,
                                      controller: PageController(
                                        viewportFraction: 0.8,
                                        initialPage: _index,
                                        // keepPage: false,
                                      ),
                                      onPageChanged: (int index) =>
                                          setState(() {
                                            _index = index;
                                          }),
                                      itemCount: myOrder.first.items.length,
                                      itemBuilder: (context, i) {
                                        return Transform.scale(
                                          scale: i == _index ? 1 : 0.95,
                                          child: Container(
                                            margin: EdgeInsets.only(
                                                top: SizeConfig
                                                    .heightMultiplier!,
                                                bottom: SizeConfig
                                                    .heightMultiplier!,
                                                left: SizeConfig
                                                        .widthMultiplier! *
                                                    2,
                                                right: SizeConfig
                                                        .widthMultiplier! *
                                                    2),
                                            //color: Colors.blue,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    15,
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.only(
                                                  topRight: lang == 'en'
                                                      ? Radius.circular(20)
                                                      : Radius.circular(0),
                                                  topLeft: lang == 'ar'
                                                      ? Radius.circular(20)
                                                      : Radius.circular(0),
                                                  bottomRight: lang == 'en'
                                                      ? Radius.circular(20)
                                                      : Radius.circular(0),
                                                  bottomLeft: lang == 'ar'
                                                      ? Radius.circular(20)
                                                      : Radius.circular(0)),
                                              border: Border.all(
                                                color: Color(0xffe2e2e2),
                                              ),
                                            ),
                                            child: InkWell(
                                              child: Row(children: [
                                                Container(
                                                  // color: Colors.red,
                                                  width: SizeConfig
                                                          .widthMultiplier! *
                                                      10,
                                                  height: SizeConfig
                                                          .heightMultiplier! *
                                                      15,
                                                  alignment: Alignment.center,
                                                  child: Text(
                                                    "${i + 1}",
                                                    style: TextStyle(
                                                        color: Colors.black,
                                                        fontSize: SizeConfig
                                                                .textMultiplier! *
                                                            2.5,
                                                        fontWeight:
                                                            FontWeight.bold),
                                                  ),
                                                ),
                                                Expanded(
                                                    child: Container(
                                                        width: SizeConfig
                                                                .widthMultiplier! *
                                                            20,
                                                        decoration:
                                                            BoxDecoration(
                                                          // color: Colors.amber,
                                                          borderRadius: BorderRadius.only(
                                                              topRight: lang ==
                                                                      'en'
                                                                  ? Radius.circular(
                                                                      20)
                                                                  : Radius.circular(
                                                                      0),
                                                              topLeft: lang ==
                                                                      'ar'
                                                                  ? Radius.circular(
                                                                      20)
                                                                  : Radius.circular(
                                                                      0),
                                                              bottomRight: lang ==
                                                                      'en'
                                                                  ? Radius.circular(
                                                                      20)
                                                                  : Radius.circular(
                                                                      0),
                                                              bottomLeft: lang ==
                                                                      'ar'
                                                                  ? Radius.circular(
                                                                      20)
                                                                  : Radius.circular(
                                                                      0)),
                                                          border: Border.all(
                                                            color:
                                                                Color.fromARGB(
                                                                    255,
                                                                    185,
                                                                    185,
                                                                    185),
                                                          ),
                                                        ),
                                                        child: Row(children: [
                                                          Expanded(
                                                            child: Container(
                                                              margin: EdgeInsets
                                                                  .all(5),
                                                              //   color: Colors.white,
                                                              alignment:
                                                                  Alignment
                                                                      .center,
                                                              child: Column(
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .center, //Center Row contents horizontally,
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .center, //Center Row contents vertically,
                                                                  children: [
                                                                    Container(
                                                                      alignment: lang ==
                                                                              'en'
                                                                          ? Alignment
                                                                              .centerLeft
                                                                          : Alignment
                                                                              .centerRight,
                                                                      margin: EdgeInsets.only(
                                                                          left: lang == 'en'
                                                                              ? SizeConfig.heightMultiplier! *
                                                                                  2.2
                                                                              : 0,
                                                                          right: lang == 'ar'
                                                                              ? SizeConfig.heightMultiplier! * 2.2
                                                                              : 0),
                                                                      child:
                                                                          Text(
                                                                        lang == 'en'
                                                                            ? myOrder.first.items[i].item_name_english
                                                                            : myOrder.first.items[i].item_name_arabic,
                                                                        style: TextStyle(
                                                                            color: Colors
                                                                                .black,
                                                                            fontSize: SizeConfig.textMultiplier! *
                                                                                1.4,
                                                                            fontWeight:
                                                                                FontWeight.bold),
                                                                      ),
                                                                    ),
                                                                    Container(
                                                                      alignment: lang ==
                                                                              'en'
                                                                          ? Alignment
                                                                              .centerLeft
                                                                          : Alignment
                                                                              .centerRight,
                                                                      margin: EdgeInsets.only(
                                                                          left: lang == 'en'
                                                                              ? SizeConfig.heightMultiplier! *
                                                                                  2.2
                                                                              : 0,
                                                                          right: lang == 'ar'
                                                                              ? SizeConfig.heightMultiplier! * 2.2
                                                                              : 0),
                                                                      child:
                                                                          Text(
                                                                        myOrder
                                                                            .first
                                                                            .items[i]
                                                                            .item_code,
                                                                        style: TextStyle(
                                                                            color: Colors
                                                                                .black,
                                                                            fontSize: SizeConfig.textMultiplier! *
                                                                                1.4,
                                                                            fontWeight:
                                                                                FontWeight.normal),
                                                                      ),
                                                                    ),
                                                                    Container(
                                                                      alignment: lang ==
                                                                          'en'
                                                                          ? Alignment
                                                                          .centerLeft
                                                                          : Alignment
                                                                          .centerRight,
                                                                      margin: EdgeInsets.only(
                                                                          left: lang == 'en'
                                                                              ? SizeConfig.heightMultiplier! *
                                                                              2.2
                                                                              : 0,
                                                                          right: lang == 'ar'
                                                                              ? SizeConfig.heightMultiplier! * 2.2
                                                                              : 0),
                                                                      child:
                                                                      Text(
                                                                        lang == 'en'
                                                                            ? "Quantity ${myOrder.first.items[i].item_qty}"
                                                                            : "الكمية ${myOrder.first.items[i].item_qty}",
                                                                        style: TextStyle(
                                                                            color: Colors
                                                                                .red,
                                                                            fontSize: SizeConfig.textMultiplier! *
                                                                                1.5,
                                                                            fontWeight:
                                                                            FontWeight.bold),
                                                                      ),
                                                                    ),
                                                                    SizedBox(
                                                                      height: SizeConfig
                                                                          .heightMultiplier,
                                                                    ),
                                                                    Container(
                                                                      alignment: lang ==
                                                                              'en'
                                                                          ? Alignment
                                                                              .centerLeft
                                                                          : Alignment
                                                                              .centerRight,
                                                                      margin: EdgeInsets.only(
                                                                          left: lang == 'en'
                                                                              ? SizeConfig.heightMultiplier! *
                                                                                  2.2
                                                                              : 0,
                                                                          right: lang == 'ar'
                                                                              ? SizeConfig.heightMultiplier! * 2.2
                                                                              : 0),
                                                                      child:
                                                                          Text(
                                                                              lang == 'ar' ?
                                                                            "السعر : " + formatter.format(double.parse(myOrder.first.items[i].price) * int.parse(myOrder.first.items[i].item_qty)) + " SDG" :
                                                                            "Price : " + formatter.format(double.parse(myOrder.first.items[i].price) * int.parse(myOrder.first.items[i].item_qty)) + " SDG",
                                                                        style: TextStyle(
                                                                            color: Colors
                                                                                .black,
                                                                            fontSize: SizeConfig.textMultiplier! *
                                                                                1.4,
                                                                            fontWeight:
                                                                                FontWeight.bold),
                                                                      ),
                                                                    ),
                                                                    Container(
                                                                      alignment: lang ==
                                                                              'en'
                                                                          ? Alignment
                                                                              .centerLeft
                                                                          : Alignment
                                                                              .centerRight,
                                                                      margin: EdgeInsets.only(
                                                                          left: lang == 'en'
                                                                              ? SizeConfig.heightMultiplier! *
                                                                                  2.2
                                                                              : 0,
                                                                          right: lang == 'ar'
                                                                              ? SizeConfig.heightMultiplier! * 2.2
                                                                              : 0),
                                                                      child:
                                                                          Text(
                                                                              lang == 'ar'?
                                                                        "الضريبة : "+formatter.format(double.parse(myOrder.first.items[i].tax_price) * int.parse(myOrder.first.items[i].item_qty)) + " SDG":
                                                                        "Tax : "+formatter.format(double.parse(myOrder.first.items[i].tax_price) * int.parse(myOrder.first.items[i].item_qty)) + " SDG",
                                                                        style: TextStyle(
                                                                            color: Colors
                                                                                .black,
                                                                            fontSize: SizeConfig.textMultiplier! *
                                                                                1.4,
                                                                            fontWeight:
                                                                                FontWeight.bold),
                                                                      ),
                                                                    ),
                                                                    Divider(thickness: 1),
                                                                    Container(
                                                                      alignment: lang ==
                                                                              'en'
                                                                          ? Alignment
                                                                              .centerLeft
                                                                          : Alignment
                                                                              .centerRight,
                                                                      margin: EdgeInsets.only(
                                                                          left: lang == 'en'
                                                                              ? SizeConfig.heightMultiplier! *
                                                                                  2.2
                                                                              : 0,
                                                                          right: lang == 'ar'
                                                                              ? SizeConfig.heightMultiplier! * 2.2
                                                                              : 0),
                                                                      child:
                                                                          Text(
                                                                              lang == 'ar' ?
                                                                        "الاجمالي : "+formatter.format((double.parse(myOrder.first.items[i].tax_price) + double.parse(myOrder.first.items[i].price)) * int.parse(myOrder.first.items[i].item_qty)) + " SDG":
                                                                        "Total : "+formatter.format((double.parse(myOrder.first.items[i].tax_price) + double.parse(myOrder.first.items[i].price)) * int.parse(myOrder.first.items[i].item_qty)) + " SDG"
                                                                            ,
                                                                        style: TextStyle(
                                                                            color: Colors
                                                                                .black,
                                                                            fontSize: SizeConfig.textMultiplier! *
                                                                                1.4,
                                                                            fontWeight:
                                                                                FontWeight.bold),
                                                                      ),
                                                                    ),

                                                                  ]),
                                                            ),
                                                          )
                                                        ])))
                                              ]),
                                            ),
                                          ),
                                        );
                                      })),
                              Row(
                                mainAxisAlignment: MainAxisAlignment
                                    .center, //Center Row contents horizontally,
                                crossAxisAlignment: CrossAxisAlignment
                                    .center, //Center Row contents vertically,
                                children: [
                                  Container(
                                    //   color: Colors.red,
                                    height: SizeConfig.heightMultiplier! * 12,
                                    child: Center(
                                      child: Container(
                                        height:
                                            SizeConfig.heightMultiplier! * 6,
                                        width: SizeConfig.widthMultiplier! * 30,
                                        //   margin:
                                        //  const EdgeInsets.symmetric(horizontal: 50),
                                        decoration: BoxDecoration(
                                          color: Color(0xffEA2127),
                                          borderRadius:
                                              BorderRadius.circular(40),
                                        ),
                                        child: Center(
                                          child: Text(
                                            getLang(context, "History"),
                                            style: TextStyle(
                                                color: Colors.white,
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        2,
                                                fontWeight: FontWeight.normal,
                                                fontFamily: 'Arial'),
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
                                      //   color: Colors.red,
                                      height: SizeConfig.heightMultiplier! * 12,
                                      child: Center(
                                        child: Container(
                                          height:
                                              SizeConfig.heightMultiplier! * 6,
                                          width:
                                              SizeConfig.widthMultiplier! * 40,
                                          //   margin:
                                          //  const EdgeInsets.symmetric(horizontal: 50),
                                          decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius:
                                                  BorderRadius.circular(40),
                                              border: Border.all(
                                                  color: Colors.red)),
                                          child: Center(
                                            child: Text(
                                              getLang(context, "Home"),
                                              style: TextStyle(
                                                  color: Colors.red,
                                                  fontSize: SizeConfig
                                                          .textMultiplier! *
                                                      2,
                                                  fontWeight: FontWeight.normal,
                                                  fontFamily: 'Arial'),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    onTap: () {
                                      Navigator.of(context).pushAndRemoveUntil(
                                          MaterialPageRoute(
                                              builder: (context) => Dash()),
                                          (route) => false);
                                    },
                                  )
                                ],
                              ),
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
                      )))));
    //   color: Colors.amber,
  }
}
