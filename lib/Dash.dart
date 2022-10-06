import 'dart:io';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:double_back_to_close_app/double_back_to_close_app.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:mse/API/cartCounter.dart';
import 'package:mse/API/unreadInternalMsgApi.dart';
import 'package:mse/API/whatsApp.dart';
import 'package:mse/E_comerce.dart';
import 'package:mse/FAQ.dart';
import 'package:mse/OrdersFunction/showOrders.dart';

import 'package:mse/agriMenu.dart';
import 'package:mse/cart.dart';
import 'package:mse/classe/internalMsgClass.dart';
import 'package:mse/classe/ordersClasses/orders.dart';
import 'package:mse/classe/slidePromo.dart';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:mse/classe/user.dart';
import 'package:mse/config.dart';
import 'package:mse/content/aboutUs.dart';
import 'package:mse/content/refund.dart';
import 'package:mse/content/termCondition.dart';
import 'package:mse/customerCare.dart';

import 'package:mse/ecomerce/eCommerce/ECommerceFunction/Menue.dart';

import 'package:mse/ecomerce/whorkshopConsult/workshopMenu.dart';
import 'package:mse/internalMsg.dart/allMsg.dart';
import 'package:mse/locaterGoogle.dart';
import 'package:mse/login.dart';
import 'package:mse/main.dart';
import 'package:mse/notificationservice.dart';
import 'package:mse/offers/offers.dart';
import 'package:mse/userFunction/udateUser/updateUserInf.dart';
import 'dart:async';
import 'dart:math' as math;

import 'applocal.dart';

late String user;
String? lang;
String? token;
late User userLoginDash;

class Dash extends StatefulWidget {
  // String? user = "Our new client";
  Dash({Key? key}) : super(key: key);

  @override
  _DashState createState() => _DashState();
}

class _DashState extends State<Dash> {
  List<Slide_promo> slidePromo = [];
  NotificationService service = NotificationService();
  var _scaffoldKey = new GlobalKey<ScaffoldState>();

  int _index = 0;
  int _currentPage = 0;

  //late Timer _timer;
  bool login = false;
  PageController _pageController =
      PageController(initialPage: 0, viewportFraction: 0.89);
  bool? arabicLanguage;

  //===========================
  List<Slide_promo> _slide_promo = [];

  Future<List<Slide_promo>> fetchAlbum() async {
    final Map<String, String> httpHeaders = {
      HttpHeaders.contentTypeHeader: "application/json",
      "Connection": "Keep-Alive"
      // "Keep-Alive": "timeout=10, max=1000"
    };
    final response = await http.get(
        Uri.parse('http://mse.mahgoubsons.com/api/get/promo_slides'),
        headers: httpHeaders);
    // await Future<void>.delayed(Duration(seconds: 1));
    // final response1 = await http.get(
    //    Uri.parse('http://mse.mahgoubsons.com/api/get/promo_slides'),
    //   headers: header);
    if (response.statusCode == 200) {
      // If the call to the server was successful, parse the JSON
      // List<dynamic> values = <dynamic>[];
      //setState(() {});
      var values = json.decode(response.body);
      // print("am here ${values.toString()}");
      if (values.length > 0) {
        for (int i = 0; i < values.length; i++) {
          if (values[i] != null) {
            Map<String, dynamic> map = values[i];
            _slide_promo.add(Slide_promo.fromJson(map));

            //   print('Id-------${_slide_promo.lennvjhvgth}');
          }
        }
      }
      //  print(_slide_promo[1].slide_body);
      return _slide_promo;
    } else {
      // If the server did not return a 200 OK response,
      // then throw an exception.
      throw Exception('Failed to load album');
    }
  }

  /////// ====orders
  List<Order> orders = [];

  Future<List<Order>> fetchorder() async {
    ///api/get/store_orders _vTproVebd6F4qjsQfHnWcFuJqGkv7fm
    final response = await http.get(
      Uri.parse('http://mse.mahgoubsons.com/api/get/store_orders'),
      // Send authorization headers to the backend.
      headers: {
        "TRONGATETOKEN": "FjHJoDhCv8v8UaAfkjHQXvDQPJw2RjgN",
      },
    ).then((http.Response e) {
      if (e.statusCode == 200) {
        print("response.body in login ${e.body}");
      } else {
        print("falied");
      }
    });
    return orders;
  }

//==================cart count
  int cartCountValue = 0;

//=========================
  List<Widget> indicators(imagesLength, currentIndex) {
    return List<Widget>.generate(imagesLength, (index) {
      //   print("new index ${index} and _current ${_current}");
      return Container(
        margin: EdgeInsets.all(3),
        width: 10,
        height: 10,
        decoration: BoxDecoration(
            color: _current == index ? Colors.red : Colors.white,
            shape: BoxShape.circle),
      );
    });
  }

//====this counter for unread msg
  int unreadCounter = 0;

  @override
  void initState() {
    //userLoginDash =
    fetchAlbum().then((value) {
      setState(() {});
    });
    //  fetchorder();
///////////////////
    setState(() {
      lang = mySharedPreferences!.getString('lang');
      login = mySharedPreferences!.getBool('login') as bool;
      if (!login) {
        user = "Our Client";
      } else {
        user = mySharedPreferences!.getString("user") as String;
        token = mySharedPreferences!.getString('token');
        CartCounter cartCounter = new CartCounter(token: token!);

        cartCounter.fetchCart().then((value) {
          print("value ${value}");

          setState(() {
            cartCountValue = value;
            mySharedPreferences!.setInt('cartCount', cartCountValue);
          });
        });
        UnreadInternalMsg().fetchUreadMsg(token!).then((value) {
          setState(() {
            unreadCounter = value;
          });
          print("open ${value}");
        });
      }
      arabicLanguage = lang == 'ar' ? true : false;
      // print("in first step${lang}");
      service.initNotification();
    });
    retrieveData() {
      setState(() {
        user = mySharedPreferences!.getString("user") as String;
      });
    }

    //print(fetchAlbum());
    super.initState();
  }

  Future<void> _confirmDialog() async {
    showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text(
              lang == 'en' ? 'Sign Out' : 'الخروج من التطبيق',
              style: TextStyle(
                  color: Color(0xff707071),
                  fontSize: SizeConfig.textMultiplier! * 2),
            ),
            content: Text(
                lang == 'en'
                    ? 'Are you sure you want sign out ?'
                    : 'هل ترغب بتسجيل الخروج من التطبيق؟',
                style: TextStyle(
                    color: Color(0xff707071),
                    fontSize: SizeConfig.textMultiplier! * 1.8)),
            actions: <Widget>[
              TextButton(
                  onPressed: () {
                    Navigator.pop(context, false);
                  },
                  child: Text('No',
                      style: TextStyle(
                          color: Colors.blueGrey,
                          fontSize: SizeConfig.textMultiplier! * 2))),
              TextButton(
                onPressed: () {
                  Navigator.pop(context, true);
                },
                child: Text(getLang(context, 'Yes'),
                    style: TextStyle(
                        color: Colors.red,
                        fontSize: SizeConfig.textMultiplier! * 2)),
              )
            ],
          );
        }).then((exit) {
      if (exit == null) return;

      if (exit) {
        mySharedPreferences?.setBool('login', false).then((value) {
          if (Platform.isAndroid) {
            SystemNavigator.pop();
          } else if (Platform.isIOS) {
            exit(0);
          }
        });
        // user pressed Yes button
      } else {
        if (_scaffoldKey.currentState!.isEndDrawerOpen) {
          _scaffoldKey.currentState!.openDrawer();
        } else {
          _scaffoldKey.currentState!.openEndDrawer();
        }
        // user pressed No button
      }
    });
  }

  @override
  void dispose() {
    //  _timer.cancel();
    super.dispose();
  }

  DateTime? backButtonPressTime;

  Future<bool> _onBackPressed() async {
    DateTime now = DateTime.now();
    // final maxDuration = Duration(seconds: 2);
    bool BackFlag = backButtonPressTime == null ||
        now.difference(backButtonPressTime!) > Duration(seconds: 2);
    if (BackFlag) {
      backButtonPressTime = now;
      Fluttertoast.showToast(
          msg: lang == 'en'
              ? "Double click to exit MSE app"
              : "ضغط مرتين لتسجيل خروج",
          backgroundColor: Colors.red,
          textColor: Colors.white);

      return Future.value(false);
    }
    Fluttertoast.cancel();
    SystemNavigator.pop();
    return Future.value(true);
  }

  int _current = 0;

  @override
  Widget build(BuildContext context) {
    void onPageChange(int index, CarouselPageChangedReason changeReason) {
      // print("index ${index}");
      // print("current ${_current}");
      setState(() {
        _current = index;
        //   print("current ${_current}");
      });
    }

    DateTime timeBackPressed = DateTime.now();
    return Scaffold(
        floatingActionButton: SizedBox(
            height: 100.0,
            width: 100.0,
            child: FittedBox(
              child: FloatingActionButton.extended(
                onPressed: () {
                  WhatsApp().launchWhatsapp();
                },
                label: Text('WhatsApp Us',
                    style:
                        TextStyle(fontSize: SizeConfig.textMultiplier! * 1.5)),
                icon: Icon(
                  Icons.contact_page_rounded,
                  size: SizeConfig.imageSizeMultiplier! * 8,
                ),
                backgroundColor: Colors.green,
              ),
            )),
        bottomSheet: Wrap(children: [
          Container(
            alignment: Alignment.bottomCenter,
            margin: EdgeInsets.only(
                // top: SizeConfig.heightMultiplier! * 2,
                left: SizeConfig.widthMultiplier! * 2,
                right: SizeConfig.widthMultiplier! * 2,
                bottom: SizeConfig.widthMultiplier! * 2),
            height: SizeConfig.heightMultiplier! * 10,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(50),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.3),
                  spreadRadius: 0,
                  blurRadius: 10,
                  offset: Offset(0, 3), // changes position of shadow
                ),
              ],
            ),
            child: Row(
              children: <Widget>[
                Flexible(
                  flex: 2,
                  fit: FlexFit.loose,
                  child: Container(
                      alignment: Alignment.topCenter,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        color: Colors.white,
                      ),
                      child: InkWell(
                        child: Center(
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Align(
                                alignment: Alignment.center,
                                child: Icon(
                                  Icons.shopping_cart_outlined,
                                  size: SizeConfig.imageSizeMultiplier! * 10,
                                  color: Colors.red,
                                ),
                              ),
                              if (cartCountValue > 0)
                                Align(
                                  alignment: Alignment.topCenter,
                                  child: Container(
                                    height: SizeConfig.heightMultiplier! * 4,
                                    alignment: Alignment.center,
                                    // color: Colors.amber,
                                    child: Text(cartCountValue.toString(),
                                        style: TextStyle(
                                            color: Colors.red,
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    1.2)),
                                  ),
                                )
                            ],
                          ),
                        ),
                        onTap: () {
                          if (login) {
                            Navigator.of(context).pushAndRemoveUntil(
                                MaterialPageRoute(builder: (context) => Cart()),
                                (route) => false);
                          } else {
                            Navigator.of(context).pushAndRemoveUntil(
                                MaterialPageRoute(
                                    builder: (context) => Login()),
                                (route) => false);
                          }
                        },
                      )
                      //BoxDecoration
                      ), //Container
                ), //Flexible

                Flexible(
                  flex: 2,
                  fit: FlexFit.loose,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Colors.white,
                    ),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          InkWell(
                            child: Icon(
                              Icons.language_outlined,
                              color: Colors.blueGrey,
                            ),
                            onTap: () {
                              arabicLanguage = lang == 'ar' ? true : false;
                              //  print("language is ${arabicLanguage}");
                              _changeLanguage(arabicLanguage! ? 'ar' : 'en');
                            },
                          )
                        ],
                      ),
                    ), //BoxDecoration//B//BoxDecoration
                  ), //Container
                ),
                Flexible(
                  flex: 2,
                  fit: FlexFit.loose,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      color: Colors.white,
                    ),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          InkWell(
                            child: Icon(
                              Icons.local_offer_outlined,
                              size: SizeConfig.imageSizeMultiplier! * 10,
                              color: Color(0xff707071),
                            ),
                            onTap: () {
                              if (login) {
                                Navigator.of(context).pushAndRemoveUntil(
                                    MaterialPageRoute(
                                        builder: (context) => Offers()),
                                    (route) => false);
                              } else {
                                Navigator.of(context).pushAndRemoveUntil(
                                    MaterialPageRoute(
                                        builder: (context) => Login()),
                                    (route) => false);
                              }
                            },
                          )
                        ],
                      ),
                    ), //BoxDecoration//BoxDecoration
                  ), //Container
                ) //Flexible
              ], //<Widget>[]
              mainAxisAlignment: MainAxisAlignment.center,
            ),
          ),
        ]),
        resizeToAvoidBottomInset: true,
        key: _scaffoldKey,
        endDrawer: Padding(
            padding: EdgeInsets.only(bottom: SizeConfig.heightMultiplier!),
            child: ClipRRect(
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(lang == "en" ? 200 : 0),
                  bottomRight: Radius.circular(lang == "ar" ? 200 : 0),
                ),
                child: SizedBox(
                  width: SizeConfig.widthMultiplier! * 90,
                  child: Drawer(
                      child: ListView(
                          // Important: Remove any padding from the ListView.
                          padding: EdgeInsets.zero,
                          children: [
                        SizedBox(
                          height: SizeConfig.heightMultiplier! * 20,
                          // width: 20,
                          child: DrawerHeader(
                              margin: EdgeInsets.all(0),
                              decoration: BoxDecoration(
                                color: Colors.red,
                              ),
                              child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  //Center Row contents horizontally,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    InkWell(
                                      child: CircleAvatar(
                                        radius: 25,
                                        backgroundColor: Colors.grey,
                                        child: CircleAvatar(
                                            backgroundColor: Colors.white,
                                            radius: 20,
                                            child: Center(
                                                child: Icon(
                                                    Icons
                                                        .person_outline_outlined,
                                                    color: Colors.grey,
                                                    size: SizeConfig
                                                            .imageSizeMultiplier! *
                                                        10)) //radius is 50
                                            ),
                                      ),
                                      onTap: () {
                                        if (login) {
                                          Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                      builder: (context) =>
                                                          updateUserInf()))
                                              .whenComplete(() => user =
                                                  mySharedPreferences!
                                                          .getString("user")
                                                      as String);
                                        } else {
                                          Navigator.of(context)
                                              .pushAndRemoveUntil(
                                                  MaterialPageRoute(
                                                      builder: (context) =>
                                                          Login()),
                                                  (route) => false);
                                        }
                                      },
                                    ),
                                    SizedBox(
                                      height: SizeConfig.heightMultiplier!,
                                    ),
                                    Expanded(
                                      //flex: 5,
                                      child: InkWell(
                                        child: Container(
                                          margin: EdgeInsets.only(
                                              left: lang == "en"
                                                  ? SizeConfig
                                                          .widthMultiplier! *
                                                      15
                                                  : 0),
                                          child: RichText(
                                            text: TextSpan(
                                                text: login
                                                    ? user
                                                    : lang == 'en'
                                                        ? user
                                                        : " بك مستخدمنا",
                                                style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: SizeConfig
                                                            .textMultiplier! *
                                                        2,
                                                    fontWeight: FontWeight.bold,
                                                    fontFamily: 'Arial'),
                                                children: <TextSpan>[
                                                  TextSpan(
                                                    text: "- Edit profile",
                                                    style: TextStyle(
                                                        color: Colors.white,
                                                        fontSize: SizeConfig
                                                                .textMultiplier! *
                                                            1.3,
                                                        decoration:
                                                            TextDecoration
                                                                .underline,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontFamily: 'Arial'),
                                                  )
                                                ]),
                                          ),
                                        ),
                                        onTap: () {
                                          if (login) {
                                            Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            updateUserInf()))
                                                .whenComplete(() => user =
                                                    mySharedPreferences!
                                                            .getString("user")
                                                        as String);
                                          } else {
                                            Navigator.of(context)
                                                .pushAndRemoveUntil(
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            Login()),
                                                    (route) => false);
                                          }
                                        },
                                      ),
                                    ),
                                  ])),
                        ),
                        ListTile(
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          title: Text(getLang(context, "Order Status"),
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  fontFamily: 'Arial',
                                  fontSize: SizeConfig.widthMultiplier! * 2.5)),
                          onTap: () {
                            if (login) {
                              Navigator.of(context).pushAndRemoveUntil(
                                  MaterialPageRoute(
                                      builder: (context) => ShowOrder()),
                                  (route) => false);
                            } else {
                              Navigator.of(context).pushAndRemoveUntil(
                                  MaterialPageRoute(
                                      builder: (context) => Login()),
                                  (route) => false);
                            }
                          },
                        ),
                        Container(
                          // color: Colors.amber,
                          margin: const EdgeInsets.only(left: 15, right: 15),
                          child: Divider(
                            color: Colors.red,
                            thickness: 1,
                          ),
                        ),
                        ListTile(
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          title: Icon(Icons.contact_page_rounded,
                              color: Colors.green),
                          onTap: () {
                            WhatsApp().launchWhatsapp();
                          },
                        ),
                        Container(
                          margin: const EdgeInsets.only(left: 15, right: 15),
                          child: Divider(
                            color: Colors.red,
                            thickness: 1,
                          ),
                        ),
                        InkWell(
                            child: ListTile(
                              dense: true,
                              contentPadding: EdgeInsets.zero,
                              title: Text(getLang(context, 'About us'),
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      fontFamily: 'Arial',
                                      fontSize:
                                          SizeConfig.widthMultiplier! * 2.5)),
                              onTap: () {
                                Navigator.of(context).pushAndRemoveUntil(
                                    MaterialPageRoute(
                                        builder: (context) => AboutUs()),
                                    (route) => false);
                              },
                            ),
                            onTap: () {
                              Navigator.of(context).pushAndRemoveUntil(
                                  MaterialPageRoute(
                                      builder: (context) => AboutUs()),
                                  (route) => false);
                            }),
                        Container(
                          margin: const EdgeInsets.only(left: 15, right: 15),
                          child: Divider(
                            color: Colors.red,
                            thickness: 1,
                          ),
                        ),
                        ListTile(
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          title: InkWell(
                            child: Text(
                                getLang(
                                    context, 'Cancellation & Refund Policy'),
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    fontFamily: 'Arial',
                                    fontSize:
                                        SizeConfig.widthMultiplier! * 2.5)),
                            onTap: () {
                              Navigator.of(context).pushAndRemoveUntil(
                                  MaterialPageRoute(
                                      builder: (context) => Refund()),
                                  (route) => false);
                            },
                          ),
                          onTap: () {
                            Navigator.of(context).pushAndRemoveUntil(
                                MaterialPageRoute(
                                    builder: (context) => Refund()),
                                (route) => false);
                          },
                        ),
                        Container(
                          margin: const EdgeInsets.only(left: 15, right: 15),
                          child: Divider(
                            color: Colors.red,
                            thickness: 1,
                          ),
                        ),
                        ListTile(
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          title: Text(getLang(context, "Terms & Conditions"),
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  fontFamily: 'Arial',
                                  fontSize: SizeConfig.widthMultiplier! * 2.5)),
                          onTap: () {
                            Navigator.of(context).pushAndRemoveUntil(
                                MaterialPageRoute(
                                    builder: (context) => TermCondition(
                                          afterregister: false,
                                        )),
                                (route) => false);
                          },
                        ),
                        //=======
                        Container(
                          margin: const EdgeInsets.only(left: 15, right: 15),
                          child: Divider(
                            color: Colors.red,
                            thickness: 1,
                          ),
                        ),
                        ListTile(
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          title: Text(getLang(context, 'Locator'),
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  fontFamily: 'Arial',
                                  fontSize: SizeConfig.widthMultiplier! * 2.5)),
                          onTap: () {
                            Navigator.of(context).pushAndRemoveUntil(
                                MaterialPageRoute(
                                    builder: (context) => LocaterGoogle()),
                                (route) => false);
                          },
                        ),
                        //=========
                        Container(
                          padding: EdgeInsets.zero,
                          margin: const EdgeInsets.only(left: 15, right: 15),
                          child: Divider(
                            color: Colors.red,
                            thickness: 1,
                          ),
                        ),
                        //=====
                        InkWell(
                          child: Container(
                              //  color: Colors.amber,
                              margin: EdgeInsets.only(
                                  left: lang == 'en' ? 45 : 2, top: 20),
                              child: Icon(login ? Icons.logout : Icons.login,
                                  color: Colors.red)),
                          onTap: () {
                            if (login) {
                              _confirmDialog();
                            } else {
                              Navigator.of(context)
                                  .push(MaterialPageRoute(
                                      builder: (context) => Login()))
                                  .then((value) => Navigator.pop(context));
                            }
                          },
                        )
                      ])),
                ))),
        body: WillPopScope(
          onWillPop: () async {
            bool answer = false;
            showDialog(
              context: context,
              builder: (context) {
                return AlertDialog(
                  title: Text(lang == 'en' ? 'Exit ' : "إغلاق التطبيق",
                      style: TextStyle(
                          color: Color(0xff707071),
                          fontSize: SizeConfig.textMultiplier! * 2)),
                  content: Text(
                      lang == 'en'
                          ? 'Do you want to exit the App'
                          : "هل تريد الخروج من التطبيق؟",
                      style: TextStyle(
                          color: Color(0xff707071),
                          fontSize: SizeConfig.textMultiplier! * 2)),
                  actions: <Widget>[
                    FlatButton(
                      child: Text(lang == 'en' ? 'No' : "لا"),
                      onPressed: () {
                        Navigator.pop(context);
                        //Will not exit the App
                      },
                    ),
                    FlatButton(
                      child: Text(
                        lang == 'en' ? 'Yes' : 'نعم',
                        style: TextStyle(color: Colors.red),
                      ),
                      onPressed: () {
                        setState(() {
                          answer = true;
                        });
                        Navigator.of(context).pop(true);
                        //Will exit the App
                        Fluttertoast.cancel();
                        SystemNavigator.pop();
                      },
                    )
                  ],
                );
              },
            );

            return answer;
          },
          child: SingleChildScrollView(
            physics: AlwaysScrollableScrollPhysics(),
            child: Center(
              child: Container(
                margin: EdgeInsets.only(
                    top: SizeConfig.heightMultiplier!,
                    bottom: SizeConfig.heightMultiplier! * 1.5),
                //left: SizeConfig.heightMultiplier! * 4,
                // right: SizeConfig.heightMultiplier! * 4),
                width: SizeConfig.widthMultiplier! * 100,
                height: SizeConfig.heightMultiplier! * 86,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    Flexible(
                      flex: 2,
                      fit: FlexFit.loose,
                      child: Container(
                          padding: EdgeInsets.zero,
                          //   color: Colors.red,
                          margin: EdgeInsets.only(
                              top: SizeConfig.heightMultiplier! * 3,
                              left: SizeConfig.heightMultiplier! * 3,
                              right: SizeConfig.heightMultiplier! * 3),
                          height: SizeConfig.heightMultiplier! * 15,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment
                                .start, //Center Row contents horizontally,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              InkWell(
                                child: CircleAvatar(
                                  radius: 30,
                                  backgroundColor: Color(0xff707071),
                                  child: CircleAvatar(
                                      backgroundColor: Colors.white,
                                      radius: 15,
                                      child: Center(
                                          child: Icon(
                                        Icons.person_outline_outlined,
                                        color: Color(0xff707071),
                                      )) //radius is 50
                                      ),
                                ),
                                onTap: () {
                                  if (login) {
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                updateUserInf())).whenComplete(
                                        () => user = mySharedPreferences!
                                            .getString("user") as String);
                                  } else {
                                    Navigator.of(context).pushAndRemoveUntil(
                                        MaterialPageRoute(
                                            builder: (context) => Login()),
                                        (route) => false);
                                  }
                                },
                              ),
                              Expanded(
                                flex: 5,
                                child: Align(
                                    alignment: lang == 'ar'
                                        ? Alignment.centerRight
                                        : Alignment.centerLeft,
                                    child: RichText(
                                      text: TextSpan(
                                        text: "${getLang(context, "Welcome")} ",
                                        style: TextStyle(
                                            color: Color(0xff21142C),
                                            fontSize:
                                                SizeConfig.textMultiplier! * 2,
                                            fontWeight: FontWeight.bold,
                                            fontFamily: "Arial"),
                                        children: <TextSpan>[
                                          if (!login)
                                            TextSpan(
                                              text: lang == 'en'
                                                  ? user
                                                  : " بك مستخدمنا",
                                              style: TextStyle(
                                                  color: Color(0xffEA2127),
                                                  fontSize: SizeConfig
                                                          .textMultiplier! *
                                                      1.5,
                                                  fontWeight: FontWeight.bold,
                                                  fontFamily: "Arial"),
                                            ),
                                          if (login)
                                            TextSpan(
                                              text: user,
                                              style: TextStyle(
                                                  color: Color(0xffEA2127),
                                                  fontSize: SizeConfig
                                                          .textMultiplier! *
                                                      1.5,
                                                  fontWeight: FontWeight.bold,
                                                  fontFamily: "Arial"),
                                            ),
                                        ],
                                      ),
                                    )),
                              ),
                              Expanded(
                                  flex: 1,
                                  child: InkWell(
                                      child: Container(
                                        //  color: Colors.blue,

                                        // right: SizeConfig.heightMultiplier! * 4),
                                        //height: SizeConfig.heightMultiplier! * 20,
                                        //  color: Colors.white,
                                        //  width: 10,
                                        //height: 40,
                                        child: Stack(
                                          clipBehavior: Clip.none,
                                          children: [
                                            Align(
                                              alignment: Alignment.center,
                                              child: Icon(
                                                Icons.notifications,
                                                color: Colors.grey[400],
                                                size: SizeConfig
                                                        .imageSizeMultiplier! *
                                                    8,
                                              ),
                                            ),
                                            if (unreadCounter > 0)
                                              Align(
                                                alignment: Alignment.topRight,
                                                child: Icon(
                                                  Icons.circle,
                                                  color: Colors.red,
                                                  size: SizeConfig
                                                          .imageSizeMultiplier! *
                                                      3,
                                                ),
                                              ),
                                          ],
                                        ),
                                      ),
                                      onTap: () async {
                                        if (!login) {
                                          Navigator.of(context)
                                              .pushAndRemoveUntil(
                                                  MaterialPageRoute(
                                                      builder: (context) =>
                                                          Login()),
                                                  (route) => false);
                                        } else {
                                          Navigator.of(context)
                                              .pushAndRemoveUntil(
                                                  MaterialPageRoute(
                                                      builder: (context) =>
                                                          AllInternalMsg(
                                                            token: token!,
                                                          )),
                                                  (route) => false);
                                        }
                                      })),
                              Expanded(
                                  flex: 1,
                                  child: InkWell(
                                    child: Container(
                                        //  color: Colors.blue,

                                        // right: SizeConfig.heightMultiplier! * 4),
                                        //height: SizeConfig.heightMultiplier! * 20,
                                        //  color: Colors.white,
                                        //  width: 10,
                                        //height: 40,
                                        child: Center(
                                      child: Icon(Icons.menu,
                                          color: Color(0xff707071)),
                                    )),
                                    onTap: () {
                                      if (_scaffoldKey
                                          .currentState!.isEndDrawerOpen) {
                                        _scaffoldKey.currentState!.openDrawer();
                                      } else {
                                        _scaffoldKey.currentState!
                                            .openEndDrawer();
                                      }
                                    },
                                  ))
                            ],
                          )),
                    ),

                    Flexible(
                      flex: 7,
                      fit: FlexFit.loose,
                      child: Container(
                        margin: EdgeInsets.only(
                          top: SizeConfig.heightMultiplier! * 2.0,
                          bottom: SizeConfig.heightMultiplier! * 2.0,
                        ),
                        //width: SizeConfig.widthMultiplier! * 130,
                        // height: SizeConfig.heightMultiplier! * 50,
                        decoration: BoxDecoration(
                            //   color: Colors.red,
                            ),
                        child: Stack(
                          children: <Widget>[
                            Center(
                                child: Container(
                              //   color: Colors.red,
                              // height: SizeConfig.heightMultiplier! * 50,
                              width: SizeConfig.widthMultiplier! * 105,
                              child: CarouselSlider(
                                  items: _slide_promo.map((imgUrl) {
                                    return Builder(
                                        builder: (BuildContext context) {
                                      return Container(
                                        width:
                                            SizeConfig.widthMultiplier! * 100,
                                        height:
                                            SizeConfig.heightMultiplier! * 30,
                                        margin: EdgeInsets.symmetric(
                                            horizontal: 0.0),
                                        decoration: BoxDecoration(
                                            // color: Colors.green,

                                            ),
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(20.0)),
                                          child: ShaderMask(
                                            shaderCallback: (Rect bounds) {
                                              return LinearGradient(
                                                  begin: Alignment.topLeft,
                                                  end: Alignment.topRight,
                                                  colors: [
                                                    Colors.transparent,
                                                    Colors.black45
                                                  ]).createShader(bounds);
                                            },
                                            blendMode: BlendMode.darken,
                                            child: Container(
                                                width: SizeConfig
                                                        .widthMultiplier! *
                                                    10,
                                                decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  borderRadius:
                                                      BorderRadius.circular(20),
                                                  image: DecorationImage(
                                                    fit: BoxFit.fill,
                                                    image: Image.network(
                                                      imgUrl.picture_path,
                                                      loadingBuilder: (context,
                                                              child,
                                                              loadingProgress) =>
                                                          (loadingProgress ==
                                                                  null)
                                                              ? child
                                                              : CircularProgressIndicator(),
                                                      errorBuilder: (context,
                                                              error,
                                                              stackTrace) =>
                                                          new Icon(
                                                        Icons
                                                            .image_not_supported_outlined,
                                                        color:
                                                            Color(0xff707071),
                                                      ),
                                                    ).image,
                                                  ),
                                                ),
                                                child: Stack(
                                                    children: (<Widget>[
                                                  Positioned(
                                                    left: lang == 'en'
                                                        ? SizeConfig
                                                                .widthMultiplier! *
                                                            2.5
                                                        : 0,
                                                    right: lang == 'ar'
                                                        ? SizeConfig
                                                                .widthMultiplier! *
                                                            2.5
                                                        : 0,
                                                    bottom: SizeConfig
                                                            .heightMultiplier! *
                                                        7.5,
                                                    child: Text(
                                                      imgUrl.slide_headline,
                                                      style: TextStyle(
                                                          shadows: [
                                                            Shadow(
                                                              offset:
                                                                  Offset(0, 1),
                                                              blurRadius: 3.0,
                                                              color: Color
                                                                  .fromARGB(255,
                                                                      0, 0, 0),
                                                            ),
                                                          ],
                                                          color: Colors.red,
                                                          fontSize: SizeConfig
                                                                  .textMultiplier! *
                                                              1.8,
                                                          fontWeight:
                                                              FontWeight.bold),
                                                    ),
                                                  ),
                                                  Positioned(
                                                    left: lang == 'en'
                                                        ? SizeConfig
                                                                .widthMultiplier! *
                                                            2.5
                                                        : 0,
                                                    right: lang == 'ar'
                                                        ? SizeConfig
                                                                .widthMultiplier! *
                                                            2.5
                                                        : 0,
                                                    bottom: SizeConfig
                                                            .heightMultiplier! *
                                                        4,
                                                    child: Text(
                                                      imgUrl.slide_body,
                                                      style: TextStyle(
                                                          shadows: [
                                                            Shadow(
                                                              offset:
                                                                  Offset(0, 1),
                                                              blurRadius: 3.0,
                                                              color: Color
                                                                  .fromARGB(255,
                                                                      0, 0, 0),
                                                            ),
                                                          ],
                                                          color: Colors.white,
                                                          fontSize: SizeConfig
                                                                  .textMultiplier! *
                                                              1.2,
                                                          fontWeight:
                                                              FontWeight.bold),
                                                    ),
                                                  ),
                                                ]))),
                                          ),
                                        ),
                                      );
                                    });
                                  }).toList(),
                                  options: CarouselOptions(
                                      height: SizeConfig.heightMultiplier! * 30,
                                      initialPage: 0,
                                      enlargeCenterPage: true,
                                      autoPlay: _slide_promo.length > 1
                                          ? true
                                          : false,
                                      reverse: false,
                                      enableInfiniteScroll: true,
                                      autoPlayInterval: Duration(seconds: 2),
                                      autoPlayAnimationDuration:
                                          Duration(milliseconds: 2000),
                                      pauseAutoPlayOnTouch: true,
                                      scrollDirection: Axis.horizontal,
                                      onPageChanged: onPageChange)),
                            )),
                          ],
                        ),
                      ),
                    ),
                    Container(
                      width: SizeConfig.widthMultiplier! * 100,
                      height: SizeConfig.heightMultiplier! * 8,
                      color: Color(0Xffebebeb),
                      child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children:
                              indicators(_slide_promo.length, this._current)),
                    ),
                    SizedBox(
                      height: SizeConfig.heightMultiplier!,
                    ), //SizedBox
                    Flexible(
                      flex: 5,
                      fit: FlexFit.loose,
                      child: Row(
                        children: <Widget>[
                          Flexible(
                            flex: 2,
                            fit: FlexFit.loose,
                            child: InkWell(
                              child: Container(
                                margin: EdgeInsets.only(
                                    top: SizeConfig.heightMultiplier!,
                                    left: SizeConfig.widthMultiplier! * 4,
                                    right: SizeConfig.widthMultiplier! * 2,
                                    bottom: SizeConfig.heightMultiplier! * 2),
                                width: SizeConfig.widthMultiplier! * 50,
                                height: SizeConfig.heightMultiplier! * 35,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: Colors.white,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.2),
                                      spreadRadius: 3,
                                      blurRadius: 10,
                                      offset: Offset(
                                          0, 3), // changes position of shadow
                                    ),
                                  ],
                                ),
                                child: Stack(
                                  clipBehavior: Clip.none,
                                  children: [
                                    Center(
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            Icons.shopping_cart,
                                            size: SizeConfig
                                                    .imageSizeMultiplier! *
                                                12,
                                            color: Colors.red,
                                          ),
                                          SizedBox(
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    1.5,
                                          ), //SizedBox
                                          Text(
                                            "${getLang(context, "E-Commerce")}",
                                            style: TextStyle(
                                                color: Colors.black,
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        1.5,
                                                fontWeight: FontWeight.normal),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Positioned(
                                      bottom: -10,
                                      right: lang == 'en'
                                          ? SizeConfig.heightMultiplier! * -12
                                          : 0,
                                      left: lang == 'ar'
                                          ? SizeConfig.heightMultiplier! * -12
                                          : 0,
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: Color(0xff606061),
                                          shape: BoxShape.circle,
                                          boxShadow: [
                                            BoxShadow(
                                              color:
                                                  Colors.grey.withOpacity(0.2),
                                              spreadRadius: 5,
                                              blurRadius: 7,
                                              offset: Offset(0,
                                                  3), // changes position of shadow
                                            ),
                                          ],
                                        ),
                                        alignment: Alignment.center,
                                        height:
                                            SizeConfig.heightMultiplier! * 4,
                                        width: SizeConfig.widthMultiplier! * 4,
                                        child: IconButton(
                                          icon: Icon(
                                              Icons.arrow_forward_ios_rounded,
                                              color: Colors.white,
                                              size: SizeConfig
                                                      .imageSizeMultiplier! *
                                                  3),
                                          onPressed: () {
                                            if (!login) {
                                              Navigator.of(context)
                                                  .pushAndRemoveUntil(
                                                      MaterialPageRoute(
                                                          builder: (context) =>
                                                              Login()),
                                                      (route) => false);
                                            } else {
                                              Navigator.of(context)
                                                  .pushAndRemoveUntil(
                                                      MaterialPageRoute(
                                                          builder: (context) =>
                                                              MenueOfEcommarce()),
                                                      (route) => false);
                                            }
                                          },
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                //BoxDecoration
                              ),
                              onTap: () {
                                if (!login) {
                                  Navigator.of(context).push(MaterialPageRoute(
                                      builder: (context) => const Login()));
                                } else {
                                  Navigator.of(context).push(MaterialPageRoute(
                                      builder: (context) =>
                                          MenueOfEcommarce()));
                                }
                              }, //Container
                            ),
                          ), //Flexible
                          SizedBox(
                            width: 5,
                          ), //SizedBox
                          Flexible(
                              flex: 2,
                              fit: FlexFit.tight,
                              child: InkWell(
                                child: Container(
                                  margin: EdgeInsets.only(
                                      top: SizeConfig.heightMultiplier!,
                                      left: SizeConfig.widthMultiplier! * 2,
                                      right: SizeConfig.widthMultiplier! * 4,
                                      bottom: SizeConfig.heightMultiplier! * 2),
                                  width: SizeConfig.widthMultiplier! * 50,
                                  height: SizeConfig.heightMultiplier! * 35,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    color: Colors.white,
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.grey.withOpacity(0.2),
                                        spreadRadius: 3,
                                        blurRadius: 10,
                                        offset: Offset(
                                            0, 3), // changes position of shadow
                                      ),
                                    ],
                                  ),

                                  child: Stack(
                                    clipBehavior: Clip.none,
                                    children: [
                                      Center(
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Transform(
                                              transform:
                                                  Matrix4.rotationY(math.pi),
                                              alignment: Alignment.center,
                                              child: Icon(
                                                Icons.build_rounded,
                                                size: SizeConfig
                                                        .imageSizeMultiplier! *
                                                    12,
                                                color: Colors.deepPurple[300],
                                              ),
                                            ),
                                            SizedBox(
                                              height:
                                                  SizeConfig.heightMultiplier! *
                                                      1.5,
                                            ), //SizedBox
                                            Text(
                                              "${getLang(context, "Workshop")}",
                                              style: TextStyle(
                                                  color: Colors.black,
                                                  fontSize: SizeConfig
                                                          .textMultiplier! *
                                                      1.5,
                                                  fontWeight:
                                                      FontWeight.normal),
                                            ),
                                            Text(
                                              "${getLang(context, "Consult")}",
                                              style: TextStyle(
                                                  color: Colors.black,
                                                  fontSize: SizeConfig
                                                          .textMultiplier! *
                                                      1.5,
                                                  fontWeight:
                                                      FontWeight.normal),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Positioned(
                                        bottom: -10,
                                        right: lang == 'en'
                                            ? SizeConfig.heightMultiplier! * -12
                                            : 0,
                                        left: lang == 'ar'
                                            ? SizeConfig.heightMultiplier! * -12
                                            : 0,
                                        child: Container(
                                          decoration: BoxDecoration(
                                            color: Color(0xff606061),
                                            shape: BoxShape.circle,
                                          ),
                                          alignment: Alignment.center,
                                          height:
                                              SizeConfig.heightMultiplier! * 4,
                                          width:
                                              SizeConfig.widthMultiplier! * 4,
                                          child: IconButton(
                                            icon: Icon(
                                                Icons.arrow_forward_ios_rounded,
                                                color: Colors.white,
                                                size: SizeConfig
                                                        .imageSizeMultiplier! *
                                                    3),
                                            onPressed: () {
                                              //   print("");
                                            },
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  //BoxDecoration
                                ),
                                onTap: () {
                                  if (!login) {
                                    Navigator.of(context).push(
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                const Login()));
                                  } else {
                                    Navigator.of(context).push(
                                        MaterialPageRoute(
                                            builder: (context) => WorkShop()));
                                  }
                                },
                              ) //Container
                              ) //Flexible
                        ], //<Widget>[]
                        mainAxisAlignment: MainAxisAlignment.center,
                      ), //Row
                    ),
                    SizedBox(
                      height: 5,
                    ), //SizedBox
                    Flexible(
                      flex: 5,
                      fit: FlexFit.loose,
                      child: Row(
                        children: <Widget>[
                          Flexible(
                            flex: 2,
                            fit: FlexFit.loose,
                            child: InkWell(
                              child: Container(
                                margin: EdgeInsets.only(
                                    top: SizeConfig.heightMultiplier!,
                                    left: SizeConfig.widthMultiplier! * 4,
                                    right: SizeConfig.widthMultiplier! * 2,
                                    bottom: SizeConfig.heightMultiplier! * 2),
                                width: SizeConfig.widthMultiplier! * 50,
                                height: SizeConfig.heightMultiplier! * 35,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: Colors.white,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.2),
                                      spreadRadius: 3,
                                      blurRadius: 10,
                                      offset: Offset(
                                          0, 3), // changes position of shadow
                                    ),
                                  ],
                                ),
                                child: Stack(
                                  clipBehavior: Clip.none,
                                  children: [
                                    Center(
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Image.asset('assets/agriConsult.png',
                                              height:
                                                  SizeConfig.heightMultiplier! *
                                                      6,
                                              width:
                                                  SizeConfig.widthMultiplier! *
                                                      12,
                                              fit: BoxFit.fitWidth),
                                          SizedBox(
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    1.5,
                                          ), //SizedBox
                                          Text(
                                            "${getLang(context, "Agri")} ",
                                            style: TextStyle(
                                                color: Colors.black,
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        1.5,
                                                fontWeight: FontWeight.normal),
                                          ),
                                          Text(
                                            "${getLang(context, "Consultation")}",
                                            style: TextStyle(
                                                color: Colors.black,
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        1.5,
                                                fontWeight: FontWeight.normal),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Positioned(
                                      bottom: -10,
                                      right: lang == 'en'
                                          ? SizeConfig.heightMultiplier! * -12
                                          : 0,
                                      left: lang == 'ar'
                                          ? SizeConfig.heightMultiplier! * -12
                                          : 0,
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: Color(0xff606061),
                                          shape: BoxShape.circle,
                                          boxShadow: [
                                            BoxShadow(
                                              color:
                                                  Colors.grey.withOpacity(0.2),
                                              spreadRadius: 5,
                                              blurRadius: 7,
                                              offset: Offset(0,
                                                  3), // changes position of shadow
                                            ),
                                          ],
                                        ),
                                        alignment: Alignment.center,
                                        height:
                                            SizeConfig.heightMultiplier! * 4,
                                        width: SizeConfig.widthMultiplier! * 4,
                                        child: IconButton(
                                          icon: Icon(
                                              Icons.arrow_forward_ios_rounded,
                                              color: Colors.white,
                                              size: SizeConfig
                                                      .imageSizeMultiplier! *
                                                  3),
                                          onPressed: () {
                                            if (!login) {
                                              Navigator.of(context).push(
                                                  MaterialPageRoute(
                                                      builder: (context) =>
                                                          const Login()));
                                            } else {
                                              Navigator.of(context).push(
                                                  MaterialPageRoute(
                                                      builder: (context) =>
                                                          AgriMenue()));
                                            }
                                          },
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                //BoxDecoration
                              ),
                              onTap: () {
                                if (!login) {
                                  Navigator.of(context).push(MaterialPageRoute(
                                      builder: (context) => const Login()));
                                } else {
                                  Navigator.of(context).push(MaterialPageRoute(
                                      builder: (context) => AgriMenue()));
                                }
                              }, //Container//Container
                            ),
                          ), //Flexible
                          SizedBox(
                            width: 5,
                          ), //SizedBox
                          Flexible(
                            flex: 2,
                            fit: FlexFit.tight,
                            child: InkWell(
                              child: Container(
                                margin: EdgeInsets.only(
                                    top: SizeConfig.heightMultiplier!,
                                    left: SizeConfig.widthMultiplier! * 2,
                                    right: SizeConfig.widthMultiplier! * 4,
                                    bottom: SizeConfig.heightMultiplier! * 2),
                                width: SizeConfig.widthMultiplier! * 50,
                                height: SizeConfig.heightMultiplier! * 35,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: Colors.white,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.2),
                                      spreadRadius: 3,
                                      blurRadius: 10,
                                      offset: Offset(
                                          0, 3), // changes position of shadow
                                    ),
                                  ],
                                ),

                                child: Stack(
                                  clipBehavior: Clip.none,
                                  children: [
                                    Center(
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            Icons.headset_mic_rounded,
                                            size: SizeConfig
                                                    .imageSizeMultiplier! *
                                                12,
                                            color: Colors.black,
                                          ),
                                          SizedBox(
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    1.5,
                                          ), //SizedBox
                                          Text(
                                            "${getLang(context, "Customer Care")}",
                                            style: TextStyle(
                                                color: Colors.black,
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        1.5,
                                                fontWeight: FontWeight.normal),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Positioned(
                                      bottom: -10,
                                      right: lang == 'en'
                                          ? SizeConfig.heightMultiplier! * -12
                                          : 0,
                                      left: lang == 'ar'
                                          ? SizeConfig.heightMultiplier! * -12
                                          : 0,
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: Color(0xff606061),
                                          shape: BoxShape.circle,
                                        ),
                                        alignment: Alignment.center,
                                        height:
                                            SizeConfig.heightMultiplier! * 4,
                                        width: SizeConfig.widthMultiplier! * 4,
                                        child: IconButton(
                                          icon: Icon(
                                              Icons.arrow_forward_ios_rounded,
                                              color: Colors.white,
                                              size: SizeConfig
                                                      .imageSizeMultiplier! *
                                                  3),
                                          onPressed: () {
                                            if (!login) {
                                              Navigator.of(context).push(
                                                  MaterialPageRoute(
                                                      builder: (context) =>
                                                          const Login()));
                                            } else {
                                              Navigator.of(context).push(
                                                  MaterialPageRoute(
                                                      builder: (context) =>
                                                          CustomerCare()));
                                            }
                                            //Container
                                          },
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                //BoxDecoration
                              ),
                              onTap: () {
                                if (!login) {
                                  Navigator.of(context).push(MaterialPageRoute(
                                      builder: (context) => const Login()));
                                } else {
                                  Navigator.of(context).push(MaterialPageRoute(
                                      builder: (context) => CustomerCare()));
                                }
                              }, //Container
                            ), //Container
                          ) //Flexible
                        ], //<Widget>[]
                        mainAxisAlignment: MainAxisAlignment.center,
                      ), //Row
                    ),
                  ],
                ),
              ),
            ),
          ),
        ));
  }

  void _changeLanguage(String language) {
    compute(sleep, Duration(microseconds: 0)).then((_) {
      setState(() {
        if (arabicLanguage!) {
          language = 'en';
        } else {
          language = 'ar';
        }

        Locale _locale = Locale(language);
        MyApp.setLocale(context, _locale);

        // appLocale = AppLocale(Locale(language));
        mySharedPreferences?.setString('lang', arabicLanguage! ? 'ar' : 'en');
        lang = mySharedPreferences?.getString('lang');
        //  print(lang);
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => Dash()),
          (Route<dynamic> route) => false,
        );
      });
    });
  }
}
