import 'package:flutter/material.dart';
import 'package:mse/Dash.dart';
import 'package:mse/applocal.dart';
import 'package:mse/classe/paymentMethodClass.dart';
import 'package:mse/main.dart';
import 'package:mse/OrdersFunction/orderSum.dart';
import 'package:mse/OrdersFunction/placeOrder.dart';
import 'package:intl/intl.dart' as intl;
import 'config.dart';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

class PaymentMethod extends StatefulWidget {
  final double total;
  double shipping;
  final int deliveryOrPickup;
  PaymentMethod(
      {Key? key,
      required this.total,
      required this.shipping,
      required this.deliveryOrPickup})
      : super(key: key);

  @override
  _PaymentMethodState createState() => _PaymentMethodState();
}

class _PaymentMethodState extends State<PaymentMethod> {
  final formatter = intl.NumberFormat.decimalPattern();
  int _value = 1;
  double transactionFees = 0;
  //List<Radio> selectedPayment = [];
  String selectedPayment = '';
  List<PaymentMethodClass> payment = [];
  Future<List<PaymentMethodClass>> fetchPayment() async {
    final response = await http
        .get(Uri.parse('http://mse.mahgoubsons.com/api/get/payment_methods'));

    if (response.statusCode == 200) {
      setState(() {});
      var values = json.decode(response.body);
      //  print("am here ${values.toString()}");
      if (values.length > 0) {
        for (int i = 0; i < values.length; i++) {
          if (values[i] != null) {
            Map<String, dynamic> map = values[i];
            if (map['id'] == '3') {
              String chequeOption = mySharedPreferences!.getString('cheque_option')!;
              //old condition
              //if (userLoginDash.cheque_option == '1')
              if (chequeOption == '1') {
                payment.add(PaymentMethodClass.fromJson(map));
              }
            } else {
              payment.add(PaymentMethodClass.fromJson(map));
            }

            // selectedPayment.add(payment[i].id);
            //   print('store-------${store.length}');
            // print('store-------${store[i].item_name_english}');
          }
        }
      }
      // print(store[1]);
      return payment;
    } else {
      // If the server did not return a 200 OK response,
      // then throw an exception.
      print("token ${response.statusCode}");
      throw Exception('Failed to load ');
    }
  }

  @override
  void initState() {
    // TODO: implement initState

    fetchPayment().then((value) {
      setState(() {
        selectedPayment = value.first.id;
        if (widget.deliveryOrPickup == 2) {
          setState(() {
            widget.shipping = 0;
          });
        }
      });
      print("widget.deliveryOrPickup  ${widget.deliveryOrPickup}");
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
                                    builder: (context) => OrderSum()));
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
                              getLang(context, "Payment Method"),
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: SizeConfig.textMultiplier! * 2.5,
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
              height: SizeConfig.heightMultiplier! * 110,
              //   color: Colors.amber,
              child: Column(
                mainAxisAlignment: MainAxisAlignment
                    .center, //Center Column contents vertically,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                      child: Container(
                    // color: Colors.red,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment
                          .start, //Center Column contents vertically,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        GridView.builder(
                            scrollDirection: Axis.vertical,
                            shrinkWrap: true,
                            physics: ScrollPhysics(),
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 1,
                              mainAxisExtent: SizeConfig.heightMultiplier! * 15,
                            ),
                            itemCount: payment.length,
                            itemBuilder: (BuildContext ctx, index) {
                              return InkWell(
                                child: Container(
                                    margin: EdgeInsets.only(
                                        top: SizeConfig.heightMultiplier! * 2,
                                        left: SizeConfig.widthMultiplier! * 2.5,
                                        right:
                                            SizeConfig.widthMultiplier! * 2.5),
                                    //  color: Colors.blue,
                                    height: SizeConfig.heightMultiplier! * 15,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(20),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.grey.withOpacity(0.1),
                                          spreadRadius: 5,
                                          blurRadius: 7,
                                          offset: Offset(0,
                                              2), // changes position of shadow
                                        ),
                                      ],
                                    ),
                                    child: Row(
                                        mainAxisAlignment: MainAxisAlignment
                                            .center, //Center Column contents vertically,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Container(
                                              //  color: Colors.red,
                                              child: Center(
                                                  child: Transform.scale(
                                                      scale: 1.5,
                                                      child: Radio(
                                                        value: index + 1,
                                                        groupValue: _value,
                                                        activeColor:
                                                            Color(0xFF707070),
                                                        onChanged: (value) {
                                                          setState(() {
                                                            _value = index + 1;
                                                            transactionFees = double
                                                                .parse(payment[
                                                                        index]
                                                                    .transaction_fee);
                                                            selectedPayment =
                                                                payment[index]
                                                                    .id;
                                                            print(
                                                                "_value ${_value} transaction ${transactionFees}");
                                                          });
                                                        },
                                                      )))),
                                          Expanded(
                                              child: Container(
                                                  //  color: Colors.blue,
                                                  padding: EdgeInsets.all(10),
                                                  child: Column(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center, //Center Column contents vertically,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .center,
                                                    children: [
                                                      Align(
                                                        alignment: lang == 'en'
                                                            ? Alignment
                                                                .centerLeft
                                                            : Alignment
                                                                .centerRight,
                                                        child: Text(
                                                          "${payment[index].transaction_title}",
                                                          style: TextStyle(
                                                              color:
                                                                  Colors.black,
                                                              fontSize: SizeConfig
                                                                      .textMultiplier! *
                                                                  1.6,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                              fontFamily:
                                                                  'Arial'),
                                                        ),
                                                      ),
                                                      Align(
                                                        alignment: lang == 'en'
                                                            ? Alignment
                                                                .centerLeft
                                                            : Alignment
                                                                .centerRight,
                                                        child: Text(
                                                          "transaction fees :${payment[index].transaction_fee}",
                                                          style: TextStyle(
                                                              color: Color(
                                                                  0xff707071),
                                                              fontSize: SizeConfig
                                                                      .textMultiplier! *
                                                                  1.6,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                              fontFamily:
                                                                  'Arial'),
                                                        ),
                                                      ),
                                                    ],
                                                  ))),
                                        ])),
                                onTap: () {
                                  print(payment[index].transaction_title);
                                },
                              );
                            }),
                        SizedBox(
                          height: SizeConfig.heightMultiplier! * 2,
                        ),
                        Container(
                            padding: EdgeInsets.only(
                                top: SizeConfig.heightMultiplier! * 2.5,
                                left: SizeConfig.widthMultiplier!,
                                right: SizeConfig.widthMultiplier!),
                            // color: Colors.green,
                            height: SizeConfig.heightMultiplier! * 53,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: Color(0xfff1f1f1),
                              ),
                            ),
                            child: Column(
                                mainAxisAlignment: MainAxisAlignment
                                    .start, //Center Column contents vertically,
                                crossAxisAlignment: CrossAxisAlignment
                                    .center, //Center Column contents horizontally,
                                children: [
                                  Container(
                                      // color: Colors.red,
                                      height: SizeConfig.heightMultiplier! * 5,
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment
                                            .start, //Center Row contents horizontally,
                                        crossAxisAlignment: CrossAxisAlignment
                                            .center, //Center Row contents vertically,
                                        children: [
                                          Expanded(
                                            child: Container(
                                              alignment: lang == 'en'
                                                  ? Alignment.centerLeft
                                                  : Alignment.centerRight,
                                              width:
                                                  SizeConfig.widthMultiplier! *
                                                      30,
                                              margin: EdgeInsets.only(
                                                  left: lang == 'en'
                                                      ? SizeConfig
                                                              .heightMultiplier! *
                                                          2.2
                                                      : 0,
                                                  right: lang == 'ar'
                                                      ? SizeConfig
                                                              .heightMultiplier! *
                                                          2.2
                                                      : 0),
                                              child: Text(
                                                getLang(context,
                                                        "Order Summary") +
                                                    "(SDG unit)",
                                                style: TextStyle(
                                                    color: Colors.black,
                                                    fontSize: SizeConfig
                                                            .textMultiplier! *
                                                        2,
                                                    fontWeight: FontWeight.bold,
                                                    fontFamily: 'Arial'),
                                              ),
                                            ),
                                          )
                                        ],
                                      )),
                                  SizedBox(
                                    height: SizeConfig.heightMultiplier! * 2,
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment
                                        .start, //Center Row contents horizontally,
                                    crossAxisAlignment: CrossAxisAlignment
                                        .center, //Center Row contents vertically,
                                    children: [
                                      Container(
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
                                          getLang(context, "Items:"),
                                          style: TextStyle(
                                              color: Colors.black,
                                              fontSize:
                                                  SizeConfig.textMultiplier! *
                                                      2,
                                              fontWeight: FontWeight.normal,
                                              fontFamily: 'Arial'),
                                        ),
                                      ),
                                      Spacer(),
                                      Expanded(
                                          child: Container(
                                        //  color: Colors.amber,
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
                                          "${formatter.format(widget.total)}",
                                          style: TextStyle(
                                              color: Colors.black,
                                              fontSize:
                                                  SizeConfig.textMultiplier! *
                                                      2,
                                              fontWeight: FontWeight.normal,
                                              fontFamily: 'Arial'),
                                        ),
                                      ))
                                    ],
                                  ),
                                  SizedBox(
                                    height: SizeConfig.heightMultiplier! * 2,
                                  ),
                                  if (widget.deliveryOrPickup == 1)
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment
                                          .start, //Center Row contents horizontally,
                                      crossAxisAlignment: CrossAxisAlignment
                                          .center, //Center Row contents vertically,
                                      children: [
                                        Container(
                                          alignment: lang == 'en'
                                              ? Alignment.centerLeft
                                              : Alignment.centerRight,
                                          width:
                                              SizeConfig.widthMultiplier! * 30,
                                          margin: EdgeInsets.only(
                                              left: lang == 'en'
                                                  ? SizeConfig
                                                          .heightMultiplier! *
                                                      2.2
                                                  : 0,
                                              right: lang == 'ar'
                                                  ? SizeConfig
                                                          .heightMultiplier! *
                                                      2.2
                                                  : 0),
                                          child: Text(
                                            getLang(context, "Shipping:"),
                                            style: TextStyle(
                                                color: Colors.black,
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        2,
                                                fontWeight: FontWeight.normal,
                                                fontFamily: 'Arial'),
                                          ),
                                        ),
                                        Spacer(),
                                        Expanded(
                                            child: Container(
                                          //   color: Colors.amber,
                                          alignment: lang == 'en'
                                              ? Alignment.centerLeft
                                              : Alignment.centerRight,
                                          width:
                                              SizeConfig.widthMultiplier! * 30,
                                          margin: EdgeInsets.only(
                                              left: lang == 'en'
                                                  ? SizeConfig
                                                          .heightMultiplier! *
                                                      2.2
                                                  : 0,
                                              right: lang == 'ar'
                                                  ? SizeConfig
                                                          .heightMultiplier! *
                                                      2.2
                                                  : 0),
                                          child: Text(
                                            "${formatter.format(widget.shipping)}",
                                            style: TextStyle(
                                                color: Colors.black,
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        2,
                                                fontWeight: FontWeight.normal,
                                                fontFamily: 'Arial'),
                                          ),
                                        ))
                                      ],
                                    ),
                                  SizedBox(
                                    height: SizeConfig.heightMultiplier! * 2,
                                  ),
                                  if (_value == 2)
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment
                                          .start, //Center Row contents horizontally,
                                      crossAxisAlignment: CrossAxisAlignment
                                          .center, //Center Row contents vertically,
                                      children: [
                                        Container(
                                          alignment: lang == 'en'
                                              ? Alignment.centerLeft
                                              : Alignment.centerRight,
                                          width:
                                              SizeConfig.widthMultiplier! * 30,
                                          margin: EdgeInsets.only(
                                              left: lang == 'en'
                                                  ? SizeConfig
                                                          .heightMultiplier! *
                                                      2.2
                                                  : 0,
                                              right: lang == 'ar'
                                                  ? SizeConfig
                                                          .heightMultiplier! *
                                                      2.2
                                                  : 0),
                                          child: Text(
                                            getLang(context,
                                                "Bank Transfer Processing Fee:"),
                                            style: TextStyle(
                                                color: Colors.black,
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        2,
                                                fontWeight: FontWeight.normal,
                                                fontFamily: 'Arial'),
                                          ),
                                        ),
                                        Spacer(),
                                        Expanded(
                                            child: Container(
                                          //   color: Colors.amber,
                                          alignment: lang == 'en'
                                              ? Alignment.centerLeft
                                              : Alignment.centerRight,
                                          width:
                                              SizeConfig.widthMultiplier! * 30,
                                          margin: EdgeInsets.only(
                                              left: lang == 'en'
                                                  ? SizeConfig
                                                          .heightMultiplier! *
                                                      2.2
                                                  : 0,
                                              right: lang == 'ar'
                                                  ? SizeConfig
                                                          .heightMultiplier! *
                                                      2.2
                                                  : 0),
                                          child: Text(
                                            "${formatter.format(transactionFees)}",
                                            style: TextStyle(
                                                color: Color(0xff04ba27),
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        2,
                                                fontWeight: FontWeight.normal,
                                                fontFamily: 'Arial'),
                                          ),
                                        ))
                                      ],
                                    ),
                                  SizedBox(
                                    height: SizeConfig.heightMultiplier! * 2,
                                  ),
                                  Divider(color: Colors.blueGrey),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment
                                        .start, //Center Row contents horizontally,
                                    crossAxisAlignment: CrossAxisAlignment
                                        .center, //Center Row contents vertically,
                                    children: [
                                      Expanded(
                                        flex: 2,
                                        child: Container(
                                          alignment: lang == 'en'
                                              ? Alignment.centerLeft
                                              : Alignment.centerRight,
                                          width:
                                              SizeConfig.widthMultiplier! * 30,
                                          margin: EdgeInsets.only(
                                              left: lang == 'en'
                                                  ? SizeConfig
                                                          .heightMultiplier! *
                                                      2.2
                                                  : 0,
                                              right: lang == 'ar'
                                                  ? SizeConfig
                                                          .heightMultiplier! *
                                                      2.2
                                                  : 0),
                                          child: Text(
                                            getLang(context, "Order Total"),
                                            style: TextStyle(
                                                color: Colors.red,
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        2,
                                                fontWeight: FontWeight.bold,
                                                fontFamily: 'Arial'),
                                          ),
                                        ),
                                      ),
                                      Spacer(),
                                      Expanded(
                                          flex: 3,
                                          child: Container(
                                            alignment: Alignment.centerRight,
                                            // color: Colors.amber,
                                            width: SizeConfig.widthMultiplier! *
                                                20,
                                            margin: EdgeInsets.only(
                                                right: SizeConfig
                                                        .widthMultiplier! *
                                                    5),
                                            child: Text(
                                              _value == 2
                                                  ? "${formatter.format(widget.total + transactionFees + widget.shipping)}"
                                                  : "${formatter.format(widget.total + widget.shipping)}",
                                              style: TextStyle(
                                                  color: Colors.red,
                                                  fontSize: SizeConfig
                                                          .textMultiplier! *
                                                      2,
                                                  fontWeight: FontWeight.bold,
                                                  fontFamily: 'Arial'),
                                            ),
                                          ))
                                    ],
                                  ),
                                  SizedBox(
                                    height: SizeConfig.heightMultiplier! * 5,
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment
                                        .center, //Center Row contents horizontally,
                                    crossAxisAlignment: CrossAxisAlignment
                                        .center, //Center Row contents vertically,
                                    children: [
                                      InkWell(
                                        onTap: () {
                                          mySharedPreferences!
                                              .setString("payment_method",
                                                  selectedPayment)
                                              .then((value) => Navigator.of(
                                                      context)
                                                  .push(MaterialPageRoute(
                                                      builder: (context) =>
                                                          PlaceOrder(
                                                            total: widget.total,
                                                            shipping:
                                                                widget.shipping,
                                                            deliveryOrPickup: widget
                                                                .deliveryOrPickup,
                                                          ))));
                                        },
                                        child: Container(
                                          //   color: Colors.red,
                                          height:
                                              SizeConfig.heightMultiplier! * 12,
                                          child: Center(
                                            child: Container(
                                              height:
                                                  SizeConfig.heightMultiplier! *
                                                      7,
                                              width:
                                                  SizeConfig.widthMultiplier! *
                                                      50,
                                              //   margin:
                                              //  const EdgeInsets.symmetric(horizontal: 50),
                                              decoration: BoxDecoration(
                                                color: Color(0xffEA2127),
                                                borderRadius:
                                                    BorderRadius.circular(40),
                                              ),
                                              child: Center(
                                                child: Text(
                                                  getLang(
                                                      context, "Place Order"),
                                                  style: TextStyle(
                                                      color: Colors.white,
                                                      fontSize: SizeConfig
                                                              .textMultiplier! *
                                                          2,
                                                      fontWeight:
                                                          FontWeight.normal,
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
                                          height:
                                              SizeConfig.heightMultiplier! * 7,
                                          width:
                                              SizeConfig.widthMultiplier! * 30,
                                          //   margin:
                                          //  const EdgeInsets.symmetric(horizontal: 50),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius:
                                                BorderRadius.circular(40),
                                            border: Border.all(
                                              color: Color(0xffEA2127),
                                            ),
                                          ),
                                          child: Center(
                                            child: Text(
                                              "${getLang(context, "Home")}",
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
                                        onTap: () {
                                          Navigator.of(context)
                                              .pushAndRemoveUntil(
                                                  MaterialPageRoute(
                                                      builder: (context) =>
                                                          Dash()),
                                                  (route) => false);
                                        },
                                      ),
                                    ],
                                  ),
                                ]))
                      ],
                    ),
                  )),
                ],
              ),
            )));
  }
}
