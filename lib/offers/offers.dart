import 'package:flutter/material.dart';
import 'package:mse/API/cartCounter.dart';
import 'package:mse/API/offers.dart';
import 'package:mse/Dash.dart';
import 'package:mse/applocal.dart';
import 'package:mse/cart.dart';
import 'package:mse/classe/storItem.dart';
import 'package:mse/closedart.dart';
import 'package:mse/config.dart';
import 'package:mse/main.dart';
import 'package:mse/offers/offersGrid.dart';
import 'dart:convert';

TextEditingController searchtext = new TextEditingController();

extension Iterables<E> on Iterable<E> {
  Map<K, List<E>> groupBy<K>(K Function(E) keyFunction) => fold(
      <K, List<E>>{},
      (Map<K, List<E>> map, E element) =>
          map..putIfAbsent(keyFunction(element), () => <E>[]).add(element));
}

class Offers extends StatefulWidget {
  const Offers({Key? key}) : super(key: key);

  @override
  State<Offers> createState() => _OffersState();
}

class _OffersState extends State<Offers> {
  List<StoreItem> store = [];
  List<StoreItem> _storeSearchList = [];
  List<String> offerMenue = [];
  bool loaded = false;
  bool noData = false;
  //===============token
  var token;
  var lang;
  //==================cart count
  int cartCountValue = 0;
  ////=================call back function for cart
  callback(cartotal) {
    setState(() {
      cartCountValue = cartotal;
    });
  }

  @override
  void initState() {
    super.initState();
    setState(() {
      OffersClass(context).fetchStore().then((value) {
        for (int i = 0; i < value.length; i++) {
          if (value[i] != null) {
            setState(() {
              store.add(value[i]);
            });
          }
        }
        setState(() {
          loaded = true;
          token = mySharedPreferences!.getString('token');
          lang = mySharedPreferences!.getString('lang');
          _storeSearchList = store;
          //offerMenue = store;
          //final releaseDateMap = listOfMaps.groupBy((m) => m['release_date'])
          if (lang == 'en') {
            store
                .groupBy((column) => column.brand_name_en)
                .forEach((brandName, stoe) {
              offerMenue.add(brandName);
              print(brandName);
            });
          } else {
            store
                .groupBy((column) => column.brand_name_ar)
                .forEach((brandName, stoe) {
              offerMenue.add(brandName);
              print(brandName);
            });
          }

          CartCounter(token: token).fetchCart().then((value) {
            setState(() {
              setState(() {
                cartCountValue = value;
              });
            });
          });
        });
      });
    });
    searchtext.addListener(() {
      setState(() {
        print("addListener");
        _storeSearchList = store
            .where((storeData) => lang == 'en'
                ? storeData.brand_name_en
                    .toLowerCase()
                    .startsWith(searchtext.text.toLowerCase())
                : storeData.brand_name_ar.startsWith(searchtext.text))
            .toList();
      });
    });
  }

  Widget build(BuildContext context) {
    return WillPopScope(
        onWillPop: new closeDart(context).onBackPressed,
        child: Scaffold(
            resizeToAvoidBottomInset: false,
            body: Container(
              //   color: Colors.blue,
              height: SizeConfig.heightMultiplier! * 100,
              width: SizeConfig.widthMultiplier! * 100,
              margin: EdgeInsets.only(
                left: SizeConfig.widthMultiplier! * 2,
                right: SizeConfig.widthMultiplier! * 2,
                bottom: SizeConfig.heightMultiplier!,
                top: SizeConfig.heightMultiplier!,
              ),
              child: loaded
                  ? Column(children: <Widget>[
                      Directionality(
                        //textDirection: TextDirection.LTR,
                        textDirection: TextDirection.ltr,
                        child: Container(
                            margin: EdgeInsets.only(
                                top: SizeConfig.heightMultiplier! * 4,
                                left: SizeConfig.widthMultiplier!,
                                right: SizeConfig.widthMultiplier!,
                                bottom: SizeConfig.heightMultiplier! * 2),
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
                                      Navigator.of(context).push(
                                          MaterialPageRoute(
                                              builder: (context) => Dash()));
                                    },
                                    icon: Icon(Icons.arrow_back_ios_sharp,
                                        color: Colors.white,
                                        size: SizeConfig.imageSizeMultiplier! *
                                            5),
                                  ),
                                ),
                                Expanded(
                                    flex: 3,
                                    child: Container(
                                        // color: Colors.amber,
                                        child: Align(
                                      alignment: Alignment.center,
                                      child: Text(
                                        "${getLang(context, "Our offers")}",
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    2.5,
                                            fontWeight: FontWeight.bold,
                                            fontFamily: 'Arial'),
                                      ),
                                    ))),
                                Expanded(
                                  flex: 1,
                                  child: InkWell(
                                    onTap: () {
                                      if (cartCountValue > 0) {
                                        Navigator.of(context)
                                            .pushAndRemoveUntil(
                                                MaterialPageRoute(
                                                    builder: (context) =>
                                                        Cart()),
                                                (route) => false);
                                      }
                                    },
                                    child: Container(
                                        // color: Colors.blue,
                                        child: Row(
                                            mainAxisAlignment: MainAxisAlignment
                                                .center, //Center Column contents vertically,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                          Stack(
                                            clipBehavior: Clip.none,
                                            children: [
                                              Align(
                                                  alignment: Alignment.center,
                                                  child: Container(
                                                    width: SizeConfig
                                                            .widthMultiplier! *
                                                        10,
                                                    height: SizeConfig
                                                            .heightMultiplier! *
                                                        8.2,
                                                    alignment: Alignment.center,
                                                    // color: Colors.amber,
                                                    child: Icon(
                                                      Icons
                                                          .shopping_cart_outlined,
                                                      color: Colors.white,
                                                      size: SizeConfig
                                                              .imageSizeMultiplier! *
                                                          7.5,
                                                    ),
                                                  )),
                                              if (cartCountValue > 0)
                                                Align(
                                                  alignment:
                                                      Alignment.topCenter,
                                                  child: Container(
                                                    width: SizeConfig
                                                            .widthMultiplier! *
                                                        10,
                                                    height: SizeConfig
                                                            .heightMultiplier! *
                                                        4,
                                                    alignment: Alignment.center,
                                                    //  color: Colors.blue,
                                                    child: Text(
                                                        cartCountValue
                                                            .toString(),
                                                        style: TextStyle(
                                                            color: Colors.white,
                                                            fontSize: SizeConfig
                                                                    .textMultiplier! *
                                                                1.2)),
                                                  ),
                                                )
                                            ],
                                          ),
                                        ])),
                                  ),
                                ),
                              ],
                            )),
                      ),
                      Flexible(
                        flex: 1,
                        fit: FlexFit.loose,
                        child: Container(
                            margin: EdgeInsets.only(
                                top: SizeConfig.heightMultiplier!,
                                left: SizeConfig.widthMultiplier!,
                                right: SizeConfig.widthMultiplier!,
                                bottom: SizeConfig.heightMultiplier!),
                            width: SizeConfig.widthMultiplier! * 100,
                            height: SizeConfig.heightMultiplier! * 8,
                            decoration: BoxDecoration(
                              //  color: Colors.red,
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(
                                  color: Color(0xff707071), width: 1),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment
                                  .start, //Center Row contents horizontally,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: TextFormField(
                                    controller: searchtext,
                                    style: new TextStyle(color: Colors.grey),
                                    decoration: InputDecoration(
                                      contentPadding:
                                          const EdgeInsets.only(top: 8),
                                      prefixIcon: Icon(
                                        Icons.search,
                                        color: Colors.grey,
                                        size:
                                            SizeConfig.imageSizeMultiplier! * 5,
                                      ),
                                      suffixIcon: InkWell(
                                        child: Icon(
                                          Icons.clear,
                                          color: Colors.grey,
                                          size:
                                              SizeConfig.imageSizeMultiplier! *
                                                  5,
                                        ),
                                        onTap: () {
                                          setState(() {
                                            searchtext.clear();

                                            _storeSearchList = store;
                                          });
                                        },
                                      ),
                                      hintStyle: TextStyle(
                                          color: Colors.grey,
                                          fontSize:
                                              SizeConfig.textMultiplier! * 2),
                                      hintText: getLang(context, 'Search'),
                                      border: InputBorder.none,
                                    ),
                                    onChanged: (text) {
                                      //  print("am here $text");
                                      if (text.isEmpty) {
                                        setState(() {
                                          _storeSearchList = store;
                                        });
                                      } else {
                                        setState(() {
                                          _storeSearchList = store
                                              .where((storeData) => lang == 'en'
                                                  ? storeData.item_name_english
                                                      .toLowerCase()
                                                      .startsWith(searchtext
                                                          .text
                                                          .toLowerCase())
                                                  : storeData.item_name_arabic
                                                      .toLowerCase()
                                                      .startsWith(searchtext
                                                          .text
                                                          .toLowerCase()))
                                              .toList();
                                        });
                                      }
                                      //    print('First text field: $text');
                                    },
                                  ),
                                ),
                                Container(
                                    decoration: BoxDecoration(
                                      border: lang == 'en'
                                          ? Border(
                                              left: BorderSide(
                                                  color: Color(0xff707071)),
                                            )
                                          : Border(
                                              right: BorderSide(
                                                  color: Color(0xff707071)),
                                            ),
                                    ),
                                    child: IconButton(
                                      icon: Icon(Icons.list_alt,
                                          color: Colors.blueGrey),
                                      onPressed: () {
                                        menue(context);
                                      },
                                    )),
                              ],
                            )),
                      ),
                      Flexible(
                          flex: 1,
                          fit: FlexFit.loose,
                          child: Container(
                              //   color: Colors.red,
                              margin: EdgeInsets.only(
                                top: SizeConfig.heightMultiplier! * 2,
                                left: SizeConfig.widthMultiplier! * 2,
                                right: SizeConfig.widthMultiplier! * 2,
                              ),
                              width: SizeConfig.widthMultiplier! * 100,
                              height: SizeConfig.heightMultiplier! * 6,
                              child: Row(
                                  mainAxisAlignment: MainAxisAlignment
                                      .start, //Center Column contents vertically,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Flexible(
                                        flex: 3,
                                        child: Container(
                                          //  color: Colors.white,
                                          child: Row(
                                            children: [
                                              Text(
                                                _storeSearchList.length
                                                    .toString(),
                                                style: TextStyle(
                                                    color: Colors.black,
                                                    fontSize: SizeConfig
                                                            .textMultiplier! *
                                                        2,
                                                    fontWeight: FontWeight.bold,
                                                    fontFamily: 'Arial'),
                                              ),
                                              SizedBox(
                                                width: SizeConfig
                                                        .widthMultiplier! *
                                                    2,
                                              ),
                                              Text(
                                                _storeSearchList.length == 1
                                                    ? "${getLang(context, "Offer")}"
                                                    : "${getLang(context, "Offers")}",
                                                style: TextStyle(
                                                    color: Colors.black,
                                                    fontSize: SizeConfig
                                                            .textMultiplier! *
                                                        2,
                                                    fontWeight: FontWeight.bold,
                                                    fontFamily: 'Arial'),
                                              ),
                                            ],
                                          ),
                                        )),
                                  ]))),
                      Container(
                          //  color: Colors.red,
                          height: SizeConfig.heightMultiplier! * 65,
                          child: LayoutBuilder(
                            builder: (BuildContext context,
                                BoxConstraints viewportConstraints) {
                              return SingleChildScrollView(
                                child: ConstrainedBox(
                                  constraints: BoxConstraints(
                                      minHeight: viewportConstraints.maxHeight),
                                  child: Column(
                                      mainAxisAlignment: MainAxisAlignment
                                          .center, //Center Column contents vertically,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        loaded
                                            ? noData
                                                ? Column(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center, //Center Column contents vertically,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .center,
                                                    children: [
                                                        Center(
                                                          child: Text(
                                                              (lang == 'en'
                                                                  ? "No Offers"
                                                                  : "لا عروض")),
                                                        )
                                                      ])
                                                : OfferGrid(
                                                    item: _storeSearchList,
                                                    callbackFunction: callback,
                                                    totalCart: cartCountValue
                                                        .toString(),
                                                  )
                                            : Column(
                                                mainAxisAlignment: MainAxisAlignment
                                                    .center, //Center Column contents vertically,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                children: [
                                                    Center(
                                                        child: Container(
                                                      width: SizeConfig
                                                              .widthMultiplier! *
                                                          100,
                                                      height: SizeConfig
                                                              .heightMultiplier! *
                                                          50,
                                                      //  color: Colors.red,
                                                      alignment:
                                                          Alignment.center,
                                                      child: Container(
                                                          child:
                                                              CircularProgressIndicator(
                                                        valueColor:
                                                            new AlwaysStoppedAnimation<
                                                                    Color>(
                                                                Colors
                                                                    .red), //choose your own color
                                                      )),
                                                    ))
                                                  ])

                                        // remaining stuffs
                                      ]),
                                ),
                              );
                            },
                          ))
                    ])
                  : Center(
                      child: CircularProgressIndicator(
                      valueColor: new AlwaysStoppedAnimation<Color>(
                          Colors.red), //choose your own color
                    )),
            )));
  }

  Future<dynamic> menue(BuildContext context) {
    return showModalBottomSheet(
        context: context,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(20),
          ),
        ),
        builder: (context) {
          return Container(
            decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(50.0),
                    topRight: Radius.circular(50.0))),
            height: SizeConfig.heightMultiplier! * 100,
            //could change this to Color(0xFF737373),
            //so you don't have to change MaterialApp canvasColor
            child: new Container(
              decoration: new BoxDecoration(
                  color: Colors.white,
                  borderRadius: new BorderRadius.only(
                      topLeft: const Radius.circular(50.0),
                      topRight: const Radius.circular(50.0))),
              child: ListView.builder(
                  itemCount: offerMenue.length,
                  itemBuilder: (BuildContext context, int index) {
                    return Center(
                        child: InkWell(
                      child: Container(
                          margin: EdgeInsets.all(10),
                          width: SizeConfig.widthMultiplier! * 100,
                          height: SizeConfig.heightMultiplier! * 8,
                          alignment: Alignment.center,
                          color: Colors.red,
                          child: Text(
                            offerMenue[index],
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold),
                          )),
                      onTap: () {
                        print(" offerMenue[index] ${offerMenue[index]}");
                        setState(() {
                          searchtext.text = offerMenue[index];
                          //  Navigator.pop(context);
                        });
                        Navigator.pop(context);
                      },
                    ));
                  }),
            ),
          );
        });
  }
}
