import 'package:flutter/material.dart';
import 'package:mse/API/cartCounter.dart';
import 'package:mse/Dash.dart';
import 'package:mse/E_comerce.dart';
import 'package:mse/OrdersFunction/orderSum.dart';
import 'package:mse/applocal.dart';
import 'package:mse/classe/cartItemClass.dart';
import 'package:mse/closedart.dart';
import 'package:mse/config.dart';
import 'package:mse/ecomerce/eCommerce/ECommerceFunction/ECommMenue.dart';
import 'package:mse/ecomerce/eCommerce/ECommerceFunction/Menue.dart';

import 'package:mse/itemCart.dart';
import 'package:mse/mach.dart';
import 'package:mse/main.dart';
import 'package:mse/OrdersFunction/orderSum.dart';
import 'package:mse/E_comerce.dart';
import 'package:intl/intl.dart' as intl;

class Cart extends StatefulWidget {
  const Cart({Key? key}) : super(key: key);

  @override
  _CartState createState() => _CartState();
}

class _CartState extends State<Cart> {
  final formatter = intl.NumberFormat.decimalPattern();

  int cartItems = 0;
  double total = 0;
  callback(cartotal, cartItem) {
    setState(() {
      total = cartotal;
      cartItems = cartItem;
    });
  }

  var lang;
  var token;
  bool loaded = false;
  @override
  void initState() {
    setState(() {
      lang = mySharedPreferences!.getString('lang');
      token = mySharedPreferences!.getString('token');
      CartCounter cartItemCounterAPI = new CartCounter(token: token);
      cartItemCounterAPI.fetchCart().then((value) {
        setState(() {
          cartItems = value;
          loaded = true;
        });
      });
    });
    super.initState();
  }

  Widget build(BuildContext context) {
    return loaded
        ? Scaffold(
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
                                "${getLang(context, "Cart")} (${cartItems})",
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
              padding: EdgeInsets.only(
                  top: SizeConfig.heightMultiplier! * 2.5,
                  left: SizeConfig.widthMultiplier!,
                  right: SizeConfig.widthMultiplier!),
              // color: Colors.green,
              height: SizeConfig.heightMultiplier! * 25,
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
                    Container(
                        //color: Colors.red,
                        height: SizeConfig.heightMultiplier! * 5,
                        margin: EdgeInsets.all(5),
                        padding: EdgeInsets.only(
                            left: lang == 'en'
                                ? SizeConfig.widthMultiplier! * 5
                                : 0,
                            right: lang == 'ar'
                                ? SizeConfig.widthMultiplier! * 5
                                : 0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment
                              .center, //Center Row contents horizontally,
                          crossAxisAlignment: CrossAxisAlignment
                              .center, //Center Row contents vertically,
                          children: [
                            Container(
                              child: Text(
                                getLang(context, "Total Payment"),
                                style: TextStyle(
                                    color: Colors.black,
                                    fontSize: SizeConfig.textMultiplier! * 2,
                                    fontWeight: FontWeight.bold,
                                    fontFamily: 'Arial'),
                              ),
                            ),
                            Spacer(),
                            Expanded(
                                child: Container(
                              child: new Text(
                                "${formatter.format(total)} SDG",
                                style: TextStyle(
                                    color: Colors.black,
                                    fontSize: SizeConfig.textMultiplier! * 1.5,
                                    fontWeight: FontWeight.bold,
                                    fontFamily: 'Arial'),
                              ),
                            ))
                          ],
                        )),
                    Container(
                        // color: Colors.red,
                        height: SizeConfig.heightMultiplier! * 10,
                        child: Row(
                            mainAxisAlignment: MainAxisAlignment
                                .start, //Center Row contents horizontally,
                            crossAxisAlignment: CrossAxisAlignment
                                .center, //Center Row contents vertically,
                            children: [
                              InkWell(
                                onTap: () {
                                  if (cartItems > 0) {
                                    Navigator.of(context).push(
                                        MaterialPageRoute(
                                            builder: (context) => OrderSum()));
                                  }
                                },
                                child: Container(
                                  //   color: Colors.red,
                                  height: SizeConfig.heightMultiplier! * 12,
                                  width: SizeConfig.widthMultiplier! * 50,
                                  child: Center(
                                    child: Container(
                                      height: SizeConfig.heightMultiplier! * 7,
                                      width: SizeConfig.widthMultiplier! * 90,
                                      //   margin:
                                      //  const EdgeInsets.symmetric(horizontal: 50),
                                      decoration: BoxDecoration(
                                        color: Color(0xffEA2127),
                                        borderRadius: BorderRadius.circular(40),
                                      ),
                                      child: Center(
                                        child: Text(
                                          "${getLang(context, "Goto Check Out")}",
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
                              ),
                              InkWell(
                                onTap: () {
                                  Navigator.of(context).pushAndRemoveUntil(
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              MenueOfEcommarce()),
                                      (route) => false);
                                },
                                child: Container(
                                  //color: Colors.amber,
                                  margin: EdgeInsets.only(left: 5, right: 5),
                                  height: SizeConfig.heightMultiplier! * 12,
                                  width: SizeConfig.widthMultiplier! * 44,
                                  child: Center(
                                    child: Container(
                                      height: SizeConfig.heightMultiplier! * 7,
                                      width: SizeConfig.widthMultiplier! * 40,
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
                                          "${getLang(context, "Continue Shopping")}",
                                          style: TextStyle(
                                              color: Colors.red,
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
                              )
                            ]))
                  ]),
            ),
            resizeToAvoidBottomInset: false,
            body: WillPopScope(
                onWillPop: new closeDart(context).onBackPressed,
                child: Container(
                    //  color: Colors.blue,
                    padding: EdgeInsets.only(
                      top: SizeConfig.heightMultiplier! * 2,
                    ),
                    height: SizeConfig.heightMultiplier! * 100,
                    width: SizeConfig.widthMultiplier! * 100,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment
                          .start, //Center Column contents vertically,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                            //   color: Colors.yellow,
                            height: SizeConfig.heightMultiplier! * 65,
                            child: LayoutBuilder(
                              builder: (BuildContext context,
                                  BoxConstraints viewportConstraints) {
                                return SingleChildScrollView(
                                  child: ConstrainedBox(
                                    constraints: BoxConstraints(
                                        minHeight:
                                            viewportConstraints.maxHeight * 5),
                                    child: Column(children: [
                                      ItemCart(
                                        callbackFunction: callback,
                                        total: total,
                                      ),
                                    ]),
                                  ),
                                );
                              },
                            )),
                      ],
                    ))))
        : Scaffold(
            body: Center(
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
          )));
  }
}
