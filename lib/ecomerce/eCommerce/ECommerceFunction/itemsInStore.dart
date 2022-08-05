import 'package:flutter/material.dart';
import 'package:mse/API/cartCounter.dart';
import 'package:mse/E_comerce.dart';
import 'package:mse/applocal.dart';
import 'package:mse/cart.dart';
import 'package:mse/classe/storItem.dart';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:mse/closedart.dart';
import 'package:mse/config.dart';
import 'package:mse/ecomerce/eCommerce/ECommerceFunction/ECommMenue.dart';
import 'package:mse/ecomerce/eCommerce/ECommerceFunction/Menue.dart';

import 'package:mse/ecomerce/eCommerce/ECommerceFunction/gridview.dart';
import 'package:mse/main.dart';

class ItemsInStore extends StatefulWidget {
  final String url_string;
  const ItemsInStore({Key? key, required this.url_string}) : super(key: key);

  @override
  State<ItemsInStore> createState() => _ItemsInStoreState();
}

class _ItemsInStoreState extends State<ItemsInStore> {
  ///api/get/store_items/?item*!underscore!*group*!underscore!*id=104
  ///
  List<StoreItem> store = [];
  List<StoreItem> _storeSearchList = [];
  final key = GlobalKey<ScaffoldState>();
  TextEditingController searchtext = new TextEditingController();

  Future<List<StoreItem>> fetchStore() async {
    print("widget.url_string ${widget.url_string}");
    final response = await http.get(Uri.parse(
        'http://mse.mahgoubsons.com/store_items/fetch_by_category_url/${widget.url_string}'));

    if (response.statusCode == 200) {
      setState(() {});
      var values = json.decode(response.body);
      //  print("am here ${values.toString()}");
      if (values.length > 0) {
        for (int i = 0; i < values.length; i++) {
          if (values[i] != null) {
            Map<String, dynamic> map = values[i];
            store.add(StoreItem.fromJson(map));

            //   print('store-------${store.length}');
            // print('store-------${store[i].item_name_english}');
          }
        }
      }
      // print(store[1]);
      return store;
    } else {
      // If the server did not return a 200 OK response,
      // then throw an exception.
      print("token ${response.statusCode}");
      throw Exception('Failed to load ');
    }
  }

  //=======================language
  var lang;
  //==================cart count
  int cartCountValue = 0;
  //===============user token
  var token;
  //==============load page after fectch data
  bool loaded = false;
  bool noData = false;
  ////=================call back function for cart
  callback(cartotal) {
    setState(() {
      cartCountValue = cartotal;
    });
  }

  @override
  void initState() {
    setState(() {
      lang = mySharedPreferences!.getString('lang');
    });
    fetchStore().then((value) {
      token = mySharedPreferences!.getString('token');
      CartCounter cartCounter = new CartCounter(token: token);

      cartCounter.fetchCart().then((value) {
        print("value ${value}");

        setState(() {
          cartCountValue = value;
          _storeSearchList = store;
        });
      });
      if (value.length > 0) loaded = true;
      if (value.length == 0) noData = true;
    });
    super.initState();
  }

  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: new closeDart(context).onBackPressed,
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          //  toolbarHeight: 20,
          backgroundColor: Colors.white,
          automaticallyImplyLeading: false,
          title: Directionality(
              textDirection: TextDirection.ltr,
              child: Container(
                margin: EdgeInsets.only(
                    top: SizeConfig.heightMultiplier!,
                    bottom: SizeConfig.heightMultiplier!),
                width: SizeConfig.widthMultiplier! * 100,
                height: SizeConfig.heightMultiplier! * 8,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment
                      .start, //Center Column contents vertically,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Flexible(
                      flex: 1,
                      fit: FlexFit.loose,
                      child: Container(
                        // color: Colors.amber,
                        width: SizeConfig.widthMultiplier! * 10,
                        child: Align(
                          alignment: Alignment.center,
                          child: IconButton(
                            padding: EdgeInsets.zero,
                            onPressed: () {
                              //    searchtext.clear();
                              //  data3.clear();
                              Navigator.of(context).push(MaterialPageRoute(
                                  builder: (context) => MenueOfEcommarce()));
                            },
                            icon: Icon(Icons.arrow_back_ios_sharp,
                                color: Colors.black,
                                size: SizeConfig.imageSizeMultiplier! * 5),
                          ),
                        ),
                      ),
                    ),
                    if (loaded)
                      Expanded(
                          flex: 7,
                          child: Container(
                              // color: Colors.amber,
                              // padding: EdgeInsets.only(
                              //   top: SizeConfig.heightMultiplier!),
                              child: Align(
                            alignment: Alignment.center,
                            child: Text(
                              noData
                                  ? (lang == 'en' ? "No Item" : "لا يوجد")
                                  : lang == 'en'
                                      ? "${store.first.category_name_english} (${_storeSearchList.length})"
                                      : "${store.first.category_name_arabic} (${_storeSearchList.length})",
                              style: TextStyle(
                                  color: Colors.black,
                                  fontSize: SizeConfig.textMultiplier! * 2,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'Arial'),
                            ),
                          ))),
                    if (!loaded)
                      Expanded(
                          flex: 7,
                          child: Container(
                              // color: Colors.amber,
                              // padding: EdgeInsets.only(
                              //   top: SizeConfig.heightMultiplier!),
                              child: Align(
                            alignment: Alignment.center,
                            child: Text(
                              "      ",
                              style: TextStyle(
                                  color: Colors.black,
                                  fontSize: SizeConfig.textMultiplier! * 2,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'Arial'),
                            ),
                          ))),
                    Expanded(
                      flex: 1,
                      child: InkWell(
                        onTap: () {
                          if (cartCountValue > 0) {
                            Navigator.of(context).push(MaterialPageRoute(
                                builder: (context) => Cart()));
                          }
                        },
                        child: Container(
                            // color: Colors.blue,
                            child: Row(
                                mainAxisAlignment: MainAxisAlignment
                                    .center, //Center Column contents vertically,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                              Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  Align(
                                      alignment: Alignment.center,
                                      child: Container(
                                        width: SizeConfig.widthMultiplier! * 10,
                                        height:
                                            SizeConfig.heightMultiplier! * 8.2,
                                        alignment: Alignment.center,
                                        // color: Colors.amber,
                                        child: Icon(
                                          Icons.shopping_cart_outlined,
                                          color: cartCountValue <= 0
                                              ? Colors.grey[400]
                                              : Colors.red,
                                          size:
                                              SizeConfig.imageSizeMultiplier! *
                                                  7.5,
                                        ),
                                      )),
                                  if (cartCountValue > 0)
                                    Align(
                                      alignment: Alignment.topCenter,
                                      child: Container(
                                        width: SizeConfig.widthMultiplier! * 10,
                                        height:
                                            SizeConfig.heightMultiplier! * 4,
                                        alignment: Alignment.center,
                                        //  color: Colors.blue,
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
                            ])),
                      ),
                    ),
                  ],
                ),
              )),
        ),
        key: key,
        resizeToAvoidBottomInset: false,
        body: Container(
          //color: Colors.blue,
          height: SizeConfig.heightMultiplier! * 100,
          width: SizeConfig.widthMultiplier! * 100,
          margin: EdgeInsets.only(
            left: SizeConfig.widthMultiplier! * 2,
            right: SizeConfig.widthMultiplier! * 2,
            bottom: SizeConfig.heightMultiplier!,
          ),
          child: Column(
            mainAxisAlignment:
                MainAxisAlignment.center, //Center Column contents vertically,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                  // color: Colors.green,
                  height: SizeConfig.heightMultiplier! * 15,
                  child: Column(
                      mainAxisAlignment: MainAxisAlignment
                          .center, //Center Column contents vertically,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: <Widget>[
                        Flexible(
                          flex: 1,
                          fit: FlexFit.loose,
                          child: InkWell(
                            child: Container(
                              margin: EdgeInsets.only(
                                //top: SizeConfig.heightMultiplier! * 1.5,
                                left: SizeConfig.widthMultiplier! * 2,
                                right: SizeConfig.widthMultiplier! * 2,
                              ),
                              padding: EdgeInsets.only(
                                //top: SizeConfig.heightMultiplier! * 1.5,
                                left: SizeConfig.widthMultiplier! * 4,
                                right: SizeConfig.widthMultiplier! * 4,
                              ),
                              width: SizeConfig.widthMultiplier! * 100,
                              height: SizeConfig.heightMultiplier! * 7,
                              decoration: BoxDecoration(
                                color: Color(0xffDFDFDF),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: TextFormField(
                                //  key: fieldKey,
                                controller: searchtext,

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
                                                  .startsWith(searchtext.text
                                                      .toLowerCase())
                                              : storeData.item_name_arabic
                                                  .toLowerCase()
                                                  .startsWith(searchtext.text
                                                      .toLowerCase()))
                                          .toList();
                                    });
                                  }
                                  //    print('First text field: $text');
                                },
                                onTap: () {},
                                textAlignVertical: TextAlignVertical.center,
                                textAlign: lang == 'ar'
                                    ? TextAlign.right
                                    : TextAlign.left,
                                style: TextStyle(
                                    color: Color(0xffBFBFC0),
                                    fontSize: SizeConfig.textMultiplier! * 2),
                                decoration: InputDecoration(
                                  contentPadding: const EdgeInsets.all(0.0),
                                  suffixIcon: IconButton(
                                    //  padding: const EdgeInsets.only(bottom: 30),
                                    icon: Icon(Icons.clear,
                                        color: const Color(0xff868686),
                                        size: SizeConfig.imageSizeMultiplier! *
                                            8),
                                    onPressed: () {
                                      setState(() {
                                        searchtext.clear();

                                        setState(() {
                                          _storeSearchList = store;
                                        });
                                      });
                                    },
                                  ),
                                  prefixIcon: IconButton(
                                    //  padding: const EdgeInsets.only(bottom: 30),
                                    icon: Icon(Icons.search,
                                        color: const Color(0xff868686),
                                        size: SizeConfig.imageSizeMultiplier! *
                                            8),
                                    onPressed: () {},
                                  ),
                                  hintStyle: TextStyle(
                                      color: Color(0xffC1C1C1),
                                      fontSize:
                                          SizeConfig.textMultiplier! * 2.5,
                                      fontFamily: "Arial"),
                                  hintText: "${getLang(context, "Search")}",
                                  border: InputBorder.none,
                                ),
                              ),
                            ),
                            onTap: () {},
                          ),
                        ),
                      ])),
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
                          child: Column(children: [
                            loaded
                                ? noData
                                    ? Column(
                                        mainAxisAlignment: MainAxisAlignment
                                            .center, //Center Column contents vertically,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                            Center(
                                              child: Text((lang == 'en'
                                                  ? "No Item"
                                                  : "لا يوجد")),
                                            )
                                          ])
                                    : Grideview(
                                        item: _storeSearchList,
                                        callbackFunction: callback,
                                        totalCart: cartCountValue.toString(),
                                      )
                                : Column(
                                    mainAxisAlignment: MainAxisAlignment
                                        .center, //Center Column contents vertically,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                        Center(
                                            child: Container(
                                          width:
                                              SizeConfig.widthMultiplier! * 100,
                                          height:
                                              SizeConfig.heightMultiplier! * 50,
                                          //  color: Colors.red,
                                          alignment: Alignment.center,
                                          child: Container(
                                              child: CircularProgressIndicator(
                                            valueColor: new AlwaysStoppedAnimation<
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
            ],
          ),
        ),
      ),
    );
  }
}
