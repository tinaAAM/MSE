import 'dart:async';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart' as intl;
import 'package:flutter/material.dart';
import 'package:mse/API/cartItemApi.dart';
import 'package:mse/API/fetchAddress.dart';
import 'package:mse/API/fetchPayment.dart';
import 'package:mse/Dash.dart';
import 'package:mse/OrdersFunction/ConfirmationOrderMsg.dart';
import 'package:mse/applocal.dart';
import 'package:mse/classe/cartItemClass.dart';
import 'package:mse/classe/delivery_address.dart';
import 'package:mse/classe/ordersClasses/orders.dart';
import 'package:mse/classe/paymentMethodClass.dart';
import 'package:mse/closedart.dart';
import 'package:mse/config.dart';
import 'package:mse/main.dart';
import 'package:mse/paymentMethod.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:io';

class PlaceOrder extends StatefulWidget {
  final double total;
  final double shipping;
  final int deliveryOrPickup;
  PlaceOrder(
      {Key? key,
      required this.total,
      required this.shipping,
      required this.deliveryOrPickup})
      : super(key: key);

  @override
  _PlaceOrderState createState() => _PlaceOrderState();
}

class _PlaceOrderState extends State<PlaceOrder> {
  double transactionFees = 0;
  bool _absorbing = false;

  var token;
  List<DeliveryAddress> addresses = [];
  List<PaymentMethodClass> payment = [];
  List<CartItemClass> MyCart = [];
  int _index = 0;
  int _index1 = 0;
  int _index2 = 0;
  double total = 0;
  final formatter = intl.NumberFormat.decimalPattern();

  late String selectedAddressId;
  late String addressCode;
  String selectedPayment = '';
  var _valueddress = 0;
  var _paymentValue = 0;
  bool loaded = false;
  var lang;
  @override
  initState() {
    token = mySharedPreferences!.getString("token");
    print("widget total ${widget.total}");
    if (token.toString().length != 0) {
      print("token  ${token}");
      AddressAPI().fetchAddressList(token).then((value) {
        for (int i = 0; i < value.length; i++) {
          addresses.add(value[i]);
        }
        setState(() {
          lang = mySharedPreferences!.getString('lang');
          selectedAddressId = mySharedPreferences!.getString("address_id")!;
          addressCode = mySharedPreferences!.getString('address_code')!;
          _index = addresses
              .indexWhere((element) => element.id == selectedAddressId);

          _valueddress = _index;
        });
      });
      FetchPaymentMethodApi().fetchPayment().then((value) {
        setState(() {
          for (int i = 0; i < value.length; i++) {
            print("value ${value[i].id}");
            payment.add(value[i]);
          }
          selectedPayment = mySharedPreferences!.getString("payment_method")!;
          _index1 =
              payment.indexWhere((element) => element.id == selectedPayment);
          _paymentValue = _index1;
          transactionFees = double.parse(payment[_index1].transaction_fee);
          print(" _index1 ${_index1}selectedPayment ${selectedPayment}");
        });
      });
      CartItemAPI(token: token).fetchCart().then((value) {
        setState(() {
          for (int i = 0; i < value.length; i++) {
            MyCart.add(value[i]);

            double tax = double.parse(value[i].price) * (double.parse(value[i].tax_persengae) / 100)  * double.parse(value[i].item_qty);

            total = total + tax +
                ((double.parse(MyCart[i].price) *
                        double.parse(MyCart[i].item_qty)) -
                    ((double.parse(MyCart[i].price) *
                            double.parse(MyCart[i].item_qty) *
                            double.parse(MyCart[i].percentage)) /
                        100));
            ;
          }
          setState(() {
            loaded = true;
          });
        });
      });
    }
    super.initState();
    // print(" address code ${addressCode}  payment id ${selectedPayment}");
    //  new Timer(const Duration(seconds: 5), onClose);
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
                                    Navigator.of(context)
                                        .push(MaterialPageRoute(
                                            builder: (context) => PaymentMethod(
                                                  total: widget.total,
                                                  shipping: widget.shipping,
                                                  deliveryOrPickup:
                                                      widget.deliveryOrPickup,
                                                )));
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
                                  getLang(context, "Place Order1"),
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
            body: AbsorbPointer(
                absorbing: _absorbing,
                child: SingleChildScrollView(
                    physics: AlwaysScrollableScrollPhysics(),
                    child: Container(
                        padding: EdgeInsets.only(
                          top: SizeConfig.heightMultiplier! * 2,
                        ),
                        width: SizeConfig.widthMultiplier! * 100,
                        height: SizeConfig.heightMultiplier! * 140,
                        //   color: Colors.amber,
                        child: loaded
                            ? Column(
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
                                                child:
                                                    widget.deliveryOrPickup == 1
                                                        ? Text(
                                                            getLang(context,
                                                                "Delivery Address"),
                                                            style: TextStyle(
                                                                color: Colors
                                                                    .white),
                                                          )
                                                        : Text(
                                                            getLang(context,
                                                                "Pick up from"),
                                                            style: TextStyle(
                                                                color: Colors
                                                                    .white),
                                                          ))),
                                      ],
                                    ),
                                    SizedBox(
                                      height:
                                          SizeConfig.heightMultiplier! * 1.5,
                                    ),
                                    widget.deliveryOrPickup == 1
                                        ? Container(
                                            //     color: Colors.red,
                                            height: SizeConfig.heightMultiplier! *
                                                20,
                                            width: SizeConfig.widthMultiplier! *
                                                100,
                                            child: Container(
                                                margin: EdgeInsets.only(
                                                    top: SizeConfig
                                                        .heightMultiplier!,
                                                    bottom: SizeConfig
                                                        .heightMultiplier!,
                                                    left: SizeConfig.widthMultiplier! *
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
                                                  borderRadius:
                                                      BorderRadius.circular(20),
                                                  border: Border.all(
                                                    color: Color(0xffe2e2e2),
                                                  ),
                                                ),
                                                child: InkWell(
                                                  child: Row(children: [
                                                    Container(
                                                      //color: Colors.red,
                                                      width: SizeConfig
                                                              .widthMultiplier! *
                                                          10,
                                                      height: SizeConfig
                                                              .heightMultiplier! *
                                                          15,
                                                      alignment:
                                                          Alignment.center,
                                                      child: Icon(Icons.check,
                                                          color: Colors.red),
                                                    ),
                                                    Expanded(
                                                      child: Container(
                                                          // alignment: Alignment.center,

                                                          width: SizeConfig
                                                                  .widthMultiplier! *
                                                              55,
                                                          child: Container(
                                                              padding:
                                                                  EdgeInsets.only(
                                                                      left: 10),
                                                              width: SizeConfig
                                                                      .widthMultiplier! *
                                                                  35,
                                                              height: SizeConfig
                                                                      .heightMultiplier! *
                                                                  20,
                                                              alignment: Alignment
                                                                  .center,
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
                                                                border:
                                                                    Border.all(
                                                                  color: Color
                                                                      .fromARGB(
                                                                          255,
                                                                          185,
                                                                          185,
                                                                          185),
                                                                ),
                                                              ),
                                                              child:
                                                                  TextFormField(
                                                                      readOnly:
                                                                          true,
                                                                      //  controller: TextController,
                                                                      style: TextStyle(
                                                                          color: Color(
                                                                              0xff707070),
                                                                          fontSize: SizeConfig.textMultiplier! *
                                                                              1.5,
                                                                          fontWeight: FontWeight
                                                                              .normal),
                                                                      decoration:
                                                                          new InputDecoration(
                                                                        counterStyle: TextStyle(
                                                                            color: Color(
                                                                                0xff707070),
                                                                            fontSize: SizeConfig.textMultiplier! *
                                                                                1.5,
                                                                            fontWeight:
                                                                                FontWeight.normal),
                                                                        counterText:
                                                                            '',
                                                                        border:
                                                                            InputBorder.none,
                                                                        hintText:
                                                                            addresses[_valueddress].delivery_address,
                                                                        hintStyle: TextStyle(
                                                                            color: Color(
                                                                                0xff707070),
                                                                            fontSize: SizeConfig.textMultiplier! *
                                                                                1.5,
                                                                            fontWeight:
                                                                                FontWeight.normal),
                                                                      ),
                                                                      keyboardType:
                                                                          TextInputType
                                                                              .multiline,
                                                                      maxLines:
                                                                          15)
                                                              // borderRadius: BorderRadius.circular(15),
                                                              )),
                                                    ),
                                                  ]),
                                                )))
                                        : Container(
                                            child: Center(
                                                child: Text(mySharedPreferences!
                                                    .getString("address_code")!))),
                                    //===================payment
                                    Row(
                                      children: [
                                        Expanded(
                                            child: Container(
                                                color: Colors.red,
                                                margin: EdgeInsets.all(10),
                                                alignment: Alignment.center,
                                                child: Text(
                                                  getLang(context,
                                                      "Payment Method"),
                                                  style: TextStyle(
                                                      color: Colors.white),
                                                ))),
                                      ],
                                    ),
                                    SizedBox(
                                      height:
                                          SizeConfig.heightMultiplier! * 1.5,
                                    ),
                                    Container(
                                      //     color: Colors.red,
                                      height: SizeConfig.heightMultiplier! * 20,
                                      width: SizeConfig.widthMultiplier! * 100,
                                      child: Container(
                                        margin: EdgeInsets.only(
                                            top: SizeConfig.heightMultiplier!,
                                            bottom:
                                                SizeConfig.heightMultiplier!,
                                            left:
                                                SizeConfig.widthMultiplier! * 2,
                                            right: SizeConfig.widthMultiplier! *
                                                2),
                                        //color: Colors.blue,
                                        height:
                                            SizeConfig.heightMultiplier! * 15,
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius:
                                              BorderRadius.circular(20),
                                          border: Border.all(
                                            color: Color(0xffe2e2e2),
                                          ),
                                        ),
                                        child: InkWell(
                                          child: Row(children: [
                                            Container(
                                              //color: Colors.red,
                                              width:
                                                  SizeConfig.widthMultiplier! *
                                                      10,
                                              height:
                                                  SizeConfig.heightMultiplier! *
                                                      15,
                                              alignment: Alignment.center,
                                              child: Icon(Icons.check,
                                                  color: Colors.red),
                                            ),
                                            Expanded(
                                                child: Container(
                                                    //  color: Colors.blue,
                                                    decoration: BoxDecoration(
                                                      // color: Colors.amber,
                                                      borderRadius: BorderRadius.only(
                                                          topRight: lang == 'en'
                                                              ? Radius.circular(
                                                                  20)
                                                              : Radius.circular(
                                                                  0),
                                                          topLeft: lang == 'ar'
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
                                                        color: Color.fromARGB(
                                                            255, 185, 185, 185),
                                                      ),
                                                    ),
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
                                                          alignment: lang ==
                                                                  'en'
                                                              ? Alignment
                                                                  .centerLeft
                                                              : Alignment
                                                                  .centerRight,
                                                          child: Text(
                                                            "${payment[_paymentValue].transaction_title}",
                                                            style: TextStyle(
                                                                color: Colors
                                                                    .black,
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
                                                          alignment: lang ==
                                                                  'en'
                                                              ? Alignment
                                                                  .centerLeft
                                                              : Alignment
                                                                  .centerRight,
                                                          child: Text(
                                                            "transaction fees :${payment[_paymentValue].transaction_fee}",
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
                                          ]),
                                        ),
                                      ),
                                    ),

                                    ///====================item
                                    Row(
                                      children: [
                                        Expanded(
                                            child: Container(
                                                color: Colors.red,
                                                margin: EdgeInsets.all(10),
                                                alignment: Alignment.center,
                                                child: Text(
                                                  getLang(context,
                                                      "Review Your Order"),
                                                  style: TextStyle(
                                                      color: Colors.white),
                                                ))),
                                      ],
                                    ),
                                    SizedBox(
                                      height:
                                          SizeConfig.heightMultiplier! * 1.5,
                                    ),
                                    Container(
                                        //     color: Colors.red,
                                        height:
                                            SizeConfig.heightMultiplier! * 25,
                                        width:
                                            SizeConfig.widthMultiplier! * 100,
                                        child: PageView.builder(
                                            padEnds: false,
                                            scrollDirection: Axis.horizontal,
                                            // pageSnapping: false,
                                            controller: PageController(
                                              viewportFraction: 0.8,
                                              initialPage: _index2,
                                              // keepPage: false,
                                            ),
                                            onPageChanged: (int index) =>
                                                setState(() {
                                                  _index2 = index;
                                                }),
                                            itemCount: MyCart.length,
                                            itemBuilder: (context, i) {
                                              double tax = double.parse(MyCart[i].price) * (double.parse(MyCart[i].tax_persengae) / 100) * double.parse(MyCart[i].item_qty);

                                              return Transform.scale(
                                                scale: i == _index2 ? 1 : 0.95,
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
                                                  height: SizeConfig
                                                          .heightMultiplier! *
                                                      15,
                                                  decoration: BoxDecoration(
                                                    color: Colors.white,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            20),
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
                                                        alignment:
                                                            Alignment.center,
                                                        child: Text(
                                                          "${i + 1}",
                                                          style: TextStyle(
                                                              color:
                                                                  Colors.black,
                                                              fontSize: SizeConfig
                                                                      .textMultiplier! *
                                                                  2.5,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold),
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
                                                                border:
                                                                    Border.all(
                                                                  color: Color
                                                                      .fromARGB(
                                                                          255,
                                                                          185,
                                                                          185,
                                                                          185),
                                                                ),
                                                              ),
                                                              child: Row(
                                                                  children: [
                                                                    Expanded(
                                                                      child:
                                                                          Container(
                                                                        margin:
                                                                            EdgeInsets.all(5),
                                                                        //   color: Colors.white,
                                                                        alignment:
                                                                            Alignment.center,
                                                                        child: Column(
                                                                            mainAxisAlignment: MainAxisAlignment.center, //Center Row contents horizontally,
                                                                            crossAxisAlignment: CrossAxisAlignment.center, //Center Row contents vertically,
                                                                            children: [
                                                                              Align(
                                                                                alignment: lang == "en" ? Alignment.centerLeft : Alignment.centerRight,
                                                                                child: Text(
                                                                                  MyCart[i].item_name_english,
                                                                                  style: TextStyle(color: Colors.black, fontSize: SizeConfig.textMultiplier! * 1.4, fontWeight: FontWeight.bold),
                                                                                ),
                                                                              ),
                                                                              Align(
                                                                                alignment: lang == "en" ? Alignment.centerLeft : Alignment.centerRight,
                                                                                child: Text(
                                                                                  MyCart[i].item_code,
                                                                                  style: TextStyle(color: Colors.black, fontSize: SizeConfig.textMultiplier! * 1.4, fontWeight: FontWeight.normal),
                                                                                ),
                                                                              ),
                                                                              SizedBox(
                                                                                height: SizeConfig.heightMultiplier,
                                                                              ),
                                                                              Align(
                                                                                alignment: lang == "en" ? Alignment.centerLeft : Alignment.centerRight,
                                                                                child: Text(
                                                                                    lang == 'ar'?
                                                                                  "السعر : "+formatter.format(double.parse(MyCart[i].price)) + " SDG":
                                                                                  "Price : "+formatter.format(double.parse(MyCart[i].price)) + " SDG"
                                                                                  ,
                                                                                  style: TextStyle(color: MyCart[i].promo_code_id != null ? Colors.red : Colors.black, fontSize: SizeConfig.textMultiplier! * 1.4, fontWeight: FontWeight.bold, decoration: MyCart[i].promo_code_id != null ? TextDecoration.lineThrough : TextDecoration.none),
                                                                                ),
                                                                              ),
                                                                              Align(
                                                                                alignment: lang == "en" ? Alignment.centerLeft : Alignment.centerRight,
                                                                                child: Text(
                                                                                  "Quantity ${MyCart[i].item_qty}",
                                                                                  style: TextStyle(color: Colors.red, fontSize: SizeConfig.textMultiplier! * 1.5, fontWeight: FontWeight.bold),
                                                                                ),
                                                                              ),

                                                                              Align(
                                                                                alignment: lang == "en" ? Alignment.centerLeft : Alignment.centerRight,
                                                                                child: Text(
                                                                                    lang == 'ar'?
                                                                                  "الضريبة : " + formatter.format(tax) + " SDG":
                                                                                  "Tax : " + formatter.format(tax) + " SDG"
                                                                                  ,
                                                                                  //"Tax : " + formatter.format(double.parse(MyCart[i].price) * (double.parse(MyCart[i].tax_persengae) / 100) * double.parse(MyCart[i].item_qty)) + " SDG",
                                                                                  style: TextStyle(color: MyCart[i].promo_code_id != null ? Colors.red : Colors.black, fontSize: SizeConfig.textMultiplier! * 1.5, fontWeight: FontWeight.bold, decoration: MyCart[i].promo_code_id != null ? TextDecoration.lineThrough : TextDecoration.none),
                                                                                ),
                                                                              ),

                                                                              Divider(height: 8,thickness: 1,),
                                                                              Align(
                                                                                alignment: lang == "en" ? Alignment.centerLeft : Alignment.centerRight,
                                                                                child: Text(
                                                                                    lang == 'ar' ?
                                                                                  "المجموع : " + formatter.format(total) + " SDG":
                                                                                  "Total : " + formatter.format(total) + " SDG"
                                                                                  ,
                                                                                  //"Total : " + formatter.format(double.parse(MyCart[i].price) * double.parse(MyCart[i].item_qty)) + " SDG",
                                                                                  style: TextStyle(color: MyCart[i].promo_code_id != null ? Colors.red : Colors.black, fontSize: SizeConfig.textMultiplier! * 1.5, fontWeight: FontWeight.bold, decoration: MyCart[i].promo_code_id != null ? TextDecoration.lineThrough : TextDecoration.none),
                                                                                ),
                                                                              ),

                                                                              SizedBox(height: SizeConfig.heightMultiplier! * 2),
                                                                              if (MyCart[i].promo_code_id != null)
                                                                                Align(
                                                                                  alignment: lang == 'en' ? Alignment.centerLeft : Alignment.centerRight,
                                                                                  //  alignment: Alignment.center,
                                                                                  child: Text(
                                                                                    "${formatter.format((double.parse(MyCart[i].price) * double.parse(MyCart[i].item_qty)) - ((double.parse(MyCart[i].price) * double.parse(MyCart[i].item_qty) * double.parse(MyCart[i].percentage)) / 100))} SDG",
                                                                                    style: TextStyle(
                                                                                      color: Colors.green,
                                                                                      fontSize: SizeConfig.textMultiplier! * 1.8,
                                                                                      fontWeight: FontWeight.bold,
                                                                                    ),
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
                                      children: [
                                        Expanded(
                                            child: Container(
                                                color: Colors.red,
                                                margin: EdgeInsets.all(10),
                                                alignment: Alignment.center,
                                                child: Text(
                                                  getLang(
                                                      context, "Order Summary"),
                                                  style: TextStyle(
                                                      color: Colors.white),
                                                ))),
                                      ],
                                    ),
                                    SizedBox(
                                      height:
                                          SizeConfig.heightMultiplier! * 1.5,
                                    ),

                                    Row(
                                      mainAxisAlignment: MainAxisAlignment
                                          .start, //Center Row contents horizontally,
                                      crossAxisAlignment: CrossAxisAlignment
                                          .center, //Center Row contents vertically,
                                      children: [
                                        Container(
                                          // color: Colors.red,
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
                                            "${formatter.format(total)}",
                                            style: TextStyle(
                                                color: Colors.black,
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        2,
                                                fontWeight: FontWeight.normal,
                                                fontFamily: 'Arial'),
                                          ),
                                        )),
                                      ],
                                    ),
                                    SizedBox(
                                      height: SizeConfig.heightMultiplier! * 2,
                                    ),
                                    if (widget.deliveryOrPickup == 1)
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment
                                            .center, //Center Row contents horizontally,
                                        crossAxisAlignment: CrossAxisAlignment
                                            .center, //Center Row contents vertically,
                                        children: [
                                          Container(
                                            //  color: Colors.red,
                                            alignment: lang == 'en'
                                                ? Alignment.centerLeft
                                                : Alignment.centerRight,
                                            width: SizeConfig.widthMultiplier! *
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
                                              getLang(context, "Shipping:"),
                                              style: TextStyle(
                                                  color: Colors.black,
                                                  fontSize: SizeConfig
                                                          .textMultiplier! *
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
                                            width: SizeConfig.widthMultiplier! *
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
                                              "${formatter.format(widget.shipping)}",
                                              style: TextStyle(
                                                  color: Colors.black,
                                                  fontSize: SizeConfig
                                                          .textMultiplier! *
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
                                    if (selectedPayment == '2')
                                      Row(
                                          mainAxisAlignment: MainAxisAlignment
                                              .start, //Center Row contents horizontally,
                                          crossAxisAlignment: CrossAxisAlignment
                                              .center, //Center Row contents vertically,
                                          children: [
                                            Container(
                                              //  color: Colors.red,
                                              alignment: lang == 'en'
                                                  ? Alignment.centerLeft
                                                  : Alignment.centerRight,
                                              width:
                                                  SizeConfig.widthMultiplier! *
                                                      45,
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
                                                    fontSize: SizeConfig
                                                            .textMultiplier! *
                                                        1.4,
                                                    fontWeight:
                                                        FontWeight.normal,
                                                    fontFamily: 'Arial'),
                                              ),
                                            ),
                                            Spacer(),
                                            Expanded(
                                                flex: 2,
                                                child: Container(
                                                  //   color: Colors.amber,
                                                  alignment: lang == 'en'
                                                      ? Alignment.centerLeft
                                                      : Alignment.centerRight,
                                                  width: SizeConfig
                                                          .widthMultiplier! *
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
                                                    formatter.format(
                                                        transactionFees),
                                                    style: TextStyle(
                                                        color:
                                                            Color(0xff04ba27),
                                                        fontSize: SizeConfig
                                                                .textMultiplier! *
                                                            2,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        fontFamily: 'Arial'),
                                                  ),
                                                ))
                                          ]),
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
                                          width:
                                              SizeConfig.widthMultiplier! * 26,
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
                                            "${formatter.format(total + transactionFees + widget.shipping)}",
                                            style: TextStyle(
                                                color: Colors.red,
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        2,
                                                fontWeight: FontWeight.bold,
                                                fontFamily: 'Arial'),
                                          ),
                                        ))
                                      ],
                                    ),
                                    Spacer(),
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
                                                  padding: const EdgeInsets
                                                      .symmetric(vertical: 20),
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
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
                                        final response = await http
                                            .post(
                                                Uri.parse(
                                                    'http://mse.mahgoubsons.com/api/create/store_orders'),
                                                // Send authorization headers to the backend.
                                                headers: {
                                                  "TRONGATETOKEN": token,
                                                },
                                                body: json.encode({
                                                  "selected_payment_method_id":
                                                      selectedPayment,
                                                  "sale_type":
                                                      widget.deliveryOrPickup,
                                                  "selected_delivery_address":
                                                      widget.deliveryOrPickup ==
                                                              1
                                                          ? addressCode
                                                          : mySharedPreferences!
                                                              .getString(
                                                                  "address_id"),
                                                }))
                                            .then((http.Response e) async {
                                          if (e.statusCode == 200) {
                                            late Order orderRecord;
                                            print(
                                                "response create order ${e.body}");

                                            var values = json.decode(e.body);
                                            print(
                                                "response create order ${json.decode(e.body)}");

                                            Map<String, dynamic> map = values;
                                            await Future.delayed(
                                                    const Duration(seconds: 3))
                                                .then((value) => Navigator.of(
                                                        context)
                                                    .pushAndRemoveUntil(
                                                        MaterialPageRoute(
                                                            builder: (context) =>
                                                                ConfermationOrderMsg(
                                                                  refranceOrderNumber:
                                                                      map['id'],
                                                                )),
                                                        (route) => false));
                                          } else {
                                            print(
                                                "response create order ${e.body} + ${e.statusCode}");
                                            await Future.delayed(
                                                    const Duration(seconds: 3))
                                                .then((value) {
                                              setState(() {
                                                _absorbing = true;
                                              });
                                              Fluttertoast.showToast(
                                                      msg: lang == 'en'
                                                          ? "Action not completed"
                                                          : "لم يكتمل الإجراء",
                                                      toastLength:
                                                          Toast.LENGTH_SHORT,
                                                      gravity:
                                                          ToastGravity.CENTER,
                                                      timeInSecForIosWeb: 1,
                                                      backgroundColor:
                                                          Colors.red,
                                                      textColor: Colors.white,
                                                      fontSize: 16.0)
                                                  .whenComplete(() {
                                                setState(() {
                                                  _absorbing = false;
                                                });
                                              });
                                            });
                                          }
                                        });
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
                                            width: SizeConfig.widthMultiplier! *
                                                90,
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
                                                    context, "Place Order1"),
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
                                  ])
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
                              )))))));
  }
}
