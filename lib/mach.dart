import 'dart:convert';
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_holo_date_picker/flutter_holo_date_picker.dart';
import 'package:mse/E_comerce.dart';
import 'package:mse/Machinery.dart';
import 'package:mse/applocal.dart';
import 'package:mse/cart.dart';
import 'package:mse/API/cartCounter.dart';
import 'package:mse/classe/brands.dart';
import 'package:mse/classe/CatogreyListClass.dart';
import 'package:mse/classe/storItem.dart';
import 'package:mse/classe/wareHouse.dart';
import 'package:mse/closedart.dart';
import 'package:mse/config.dart';
import 'package:mse/ecomerce/eCommerce/ECommerceFunction/gridview.dart';
import 'package:http/http.dart' as http;
import 'main.dart';

//final fieldKey = GlobalKey<FormFieldState>();
TextEditingController searchtext = new TextEditingController();
String searchMenue = "";
List<Entry> data3 = [];
//======== three search type 1=>text type ,2=>sort by,3=> wearhouse,0 nothing
String searchType = "0";

class Mach extends StatefulWidget {
  Mach({Key? key}) : super(key: key);
  final _MachState state = new _MachState();

  void update() {
    state.change("");
  }

  @override
  _MachState createState() => _MachState();
}

class _MachState extends State<Mach> {
  final GlobalKey<_MachState> cartKey = GlobalKey();
  String? lang;
  bool down = true;
  //  final GlobalKey _mesKey = GlobalKey();
  final GlobalKey _accKey = GlobalKey();

  //===================
  final key = GlobalKey<ScaffoldState>();

//  List<CatogreyList> _searchList = [];
  List<StoreItem> _storeSearchList = [];

  //=====================stor item
  //  bool loaded = false;
  List<StoreItem> store = [];

  Future<List<StoreItem>> fetchStore() async {
    final response = await http.get(Uri.parse(
        'http://mse.mahgoubsons.com/store_items/fetch_by_category_url/machinery'));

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

  //=========================
  bool loaded = false;

  //=========================menue
  List<Entry> data = [];
  late Entry entry;
  List<CatogreyList> Menue = [];
  //-------------------------menue wearhouse
  List<Entry> data2 = [];
  late Entry entry2;
  List<WareHouse> Menue2 = [];

  Future<List<Entry>> fetchMachineryMenue() async {
    final response = await http.get(Uri.parse(
        'http://mse.mahgoubsons.com/api/get/categories/?parent*!underscore!*category*!underscore!*id=5'));

    if (response.statusCode == 200) {
      // If the call to the server was successful, parse the JSON
      // List<dynamic> values = <dynamic>[];
      setState(() {});
      var values = json.decode(response.body);
      //  print("am here ${values.toString()}");
      if (values.length > 0) {
        for (int i = 0; i < values.length; i++) {
          if (values[i] != null) {
            Map<String, dynamic> map = values[i];
            Menue.add(CatogreyList.fromJson(map));
            if (Menue[i].url_string == 'tractors') {
              print('data3 length ${data3.length}');
              entry = lang == 'en'
                  ? Entry(Menue[i].category_name_english, data3)
                  : Entry(Menue[i].category_name_arabic, data3);
            } else {
              entry = lang == 'en'
                  ? Entry(Menue[i].category_name_english)
                  : Entry(Menue[i].category_name_arabic);
            }
            data.add(entry);
            //  print('Id-------${Menue.length}');
          }
        }
      }
      // print(Machineries[1]);
      return data;
    } else {
      // If the server did not return a 200 OK response,
      // then throw an exception.
      throw Exception('Failed to load ');
    }
  }

  //================brands

  late Entry entry3;
  List<Brands> Brand = [];

  Future<List<Entry>> fetchBrandMenue() async {
    final response =
        await http.post(Uri.parse('http://mse.mahgoubsons.com/api/get/brands'),
            body: json.encode(
              {
                "brandcode !=": "-1",
              },
            ));

    if (response.statusCode == 200) {
      // If the call to the server was successful, parse the JSON
      // List<dynamic> values = <dynamic>[];
      setState(() {});
      var values = json.decode(response.body);
      // print("am here ${values.toString()}");
      if (values.length > 0) {
        for (int i = 0; i < values.length; i++) {
          if (values[i] != null) {
            Map<String, dynamic> map = values[i];
            Brand.add(Brands.fromJson(map));

            entry3 = Entry(Brand[i].brandname);
            //     : Entry(Menue[i].category_title_ar);
            data3.add(entry3);
            print('brand length ${Brand.length}');
            print('brand name ${Brand[i].brandname}');
          }
        }
      }
      // print(Machineries[1]);
      return data3;
    } else {
      // If the server did not return a 200 OK response,
      // then throw an exception.
      throw Exception('Failed to load ');
    }
  }

  //============
  Future<List<WareHouse>> fetchWareHouseMenue() async {
    final response = await http
        .get(Uri.parse('http://mse.mahgoubsons.com/api/get/warehouses'));

    if (response.statusCode == 200) {
      // If the call to the server was successful, parse the JSON
      // List<dynamic> values = <dynamic>[];
      setState(() {});
      var values = json.decode(response.body);
      // print("am here ${values.toString()}");
      if (values.length > 0) {
        for (int i = 0; i < values.length; i++) {
          if (values[i] != null) {
            Map<String, dynamic> map = values[i];
            Menue2.add(WareHouse.fromJson(map));

            //   entry = lang == 'en'
            //    ? Entry(Menue[i].category_title)
            //  : Entry(Menue[i].category_title_ar);
            // data2.add(entry);
            //   print('Id-------${Menue.length}');
          }
        }
      }
      // print(Machineries[1]);
      return Menue2;
    } else {
      // If the server did not return a 200 OK response,
      // then throw an exception.
      throw Exception('Failed to load ');
    }
  }

//==================cart count
  int cartCountValue = 0;
  //=============================
  void change(String search) {
    if (search.length > 1) {
      WidgetsBinding.instance!.addPostFrameCallback((_) {
        //   print(this._IsSearching);
        searchtext.text = search;
        //  print(searchtext.text);
      });
    }
    //  print(searchtext.text);
  }

  var token;
  @override
  void initState() {
    super.initState();
    setState(() {
      lang = mySharedPreferences!.getString('lang');
    });
    print(fetchStore().then((value) {
      setState(() {
        //  print("stor ${fetchStore()}");
        fetchBrandMenue().then((value) {
          fetchMachineryMenue();
          fetchWareHouseMenue();

          ///api/get/store_basket
          token = mySharedPreferences!.getString('token');
          CartCounter cartCounter = new CartCounter(token: token);

          cartCounter.fetchCart().then((value) {
            print("value ${value}");

            setState(() {
              cartCountValue = value;
            });
          });
          loaded = true;
          _storeSearchList = store;
        });

        // print(fetchBrandMenue());
      });
    }));
    //  WidgetsBinding.instance.addPostFrameCallback((_) => fetchMachinery());

    searchtext.addListener(() {
      print("add inside listener  ${searchType}");
      setState(() {
        //"category_url_string":"tractors"
        String searchString = "";
        print(
            "menue search ${Menue[Menue.indexWhere((element) => element.category_name_english.toLowerCase().startsWith(searchtext.text.toLowerCase()))].url_string}");
        setState(() {
          searchString = Menue[Menue.indexWhere((element) => element
                  .category_name_english
                  .toLowerCase()
                  .startsWith(searchtext.text.toLowerCase()))]
              .url_string;
        });
        if (searchType == "2") {
          print("add inside  ==2  ${searchType}");
          if (Brand.where((element) => element.brandname
              .toLowerCase()
              .startsWith(searchtext.text.toLowerCase())).toList().isEmpty) {
            var itemCode = Menue.where((element) => element
                .category_name_english
                .toLowerCase()
                .startsWith(searchtext.text.toLowerCase())).toList();
            print("am here in search 2 ${itemCode.toString()}");
            if (itemCode.isNotEmpty) {
              _storeSearchList = store
                  .where((storeData) =>
                      storeData.item_group_id.startsWith(itemCode.first.id))
                  .toList();
            } else {
              _storeSearchList = store;
            }
          } else {
            _storeSearchList = store
                .where((storeData) => storeData.brand_name_en
                    .toLowerCase()
                    .startsWith(searchtext.text.toLowerCase()))
                .toList();
          }
        }
      });
    });
  }

  @override
  void dispose() {
    super.dispose();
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
                  // color: Colors.white,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment
                        .start, //Center Column contents vertically,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Flexible(
                        fit: FlexFit.loose,
                        child: Container(
                          // color: Colors.amber,
                          width: SizeConfig.widthMultiplier! * 10,
                          child: Align(
                            alignment: Alignment.center,
                            child: IconButton(
                              padding: EdgeInsets.zero,
                              onPressed: () {
                                searchtext.clear();
                                data3.clear();
                                Navigator.of(context).push(MaterialPageRoute(
                                    builder: (context) => Ecom()));
                              },
                              icon: Icon(Icons.arrow_back_ios_sharp,
                                  color: Colors.black,
                                  size: SizeConfig.imageSizeMultiplier! * 5),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                          flex: 7,
                          child: Container(
                              // color: Colors.amber,
                              // padding: EdgeInsets.only(
                              //   top: SizeConfig.heightMultiplier!),
                              child: Align(
                            alignment: Alignment.center,
                            child: Text(
                              "${getLang(context, "Machinery")}",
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
                                          width:
                                              SizeConfig.widthMultiplier! * 10,
                                          height: SizeConfig.heightMultiplier! *
                                              8.2,
                                          alignment: Alignment.center,
                                          // color: Colors.amber,
                                          child: Icon(
                                            Icons.shopping_cart_outlined,
                                            color: Colors.grey[400],
                                            size: SizeConfig
                                                    .imageSizeMultiplier! *
                                                7.5,
                                          ),
                                        )),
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
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment
                      .center, //Center Column contents vertically,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                        //  color: Colors.green,
                        height: SizeConfig.heightMultiplier! * 20,
                        child: Stack(clipBehavior: Clip.none, children: [
                          Column(
                              mainAxisAlignment: MainAxisAlignment
                                  .center, //Center Column contents vertically,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: <Widget>[
                                Flexible(
                                  flex: 2,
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
                                              searchType = "1";
                                              print(
                                                  "search type ${searchType.toString()}");
                                              _storeSearchList = store
                                                  .where((storeData) => lang ==
                                                          'en'
                                                      ? storeData
                                                          .item_name_english
                                                          .toLowerCase()
                                                          .startsWith(searchtext
                                                              .text
                                                              .toLowerCase())
                                                      : storeData
                                                          .item_name_arabic
                                                          .toLowerCase()
                                                          .startsWith(searchtext
                                                              .text
                                                              .toLowerCase()))
                                                  .toList();
                                            });
                                          }
                                          //    print('First text field: $text');
                                        },
                                        onTap: () {
                                          if (!down) {
                                            setState(() {
                                              down = true;
                                            });
                                          }
                                        },
                                        textAlignVertical:
                                            TextAlignVertical.center,
                                        textAlign: lang == 'ar'
                                            ? TextAlign.right
                                            : TextAlign.left,
                                        style: TextStyle(
                                            color: Color(0xffBFBFC0),
                                            fontSize:
                                                SizeConfig.textMultiplier! * 2),
                                        decoration: InputDecoration(
                                          contentPadding:
                                              const EdgeInsets.all(0.0),
                                          suffixIcon: IconButton(
                                            //  padding: const EdgeInsets.only(bottom: 30),
                                            icon: Icon(Icons.clear,
                                                color: const Color(0xff868686),
                                                size: SizeConfig
                                                        .imageSizeMultiplier! *
                                                    8),
                                            onPressed: () {
                                              setState(() {
                                                searchtext.clear();
                                                searchType == "0";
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
                                                size: SizeConfig
                                                        .imageSizeMultiplier! *
                                                    8),
                                            onPressed: () {},
                                          ),
                                          hintStyle: TextStyle(
                                              color: Color(0xffC1C1C1),
                                              fontSize:
                                                  SizeConfig.textMultiplier! *
                                                      2.5,
                                              fontFamily: "Arial"),
                                          hintText:
                                              "${getLang(context, "Search")}",
                                          border: InputBorder.none,
                                        ),
                                      ),
                                    ),
                                    onTap: () {
                                      if (!down) {
                                        setState(() {
                                          down = true;
                                        });
                                      }
                                    },
                                  ),
                                ),
                                Flexible(
                                    flex: 2,
                                    fit: FlexFit.loose,
                                    child: Container(
                                        //   color: Colors.red,
                                        margin: EdgeInsets.only(
                                          top: SizeConfig.heightMultiplier! * 2,
                                          left: SizeConfig.widthMultiplier! * 2,
                                          right:
                                              SizeConfig.widthMultiplier! * 2,
                                        ),
                                        width:
                                            SizeConfig.widthMultiplier! * 100,
                                        height:
                                            SizeConfig.heightMultiplier! * 6,
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment
                                              .start, //Center Column contents vertically,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Flexible(
                                                flex: 3,
                                                child: Container(
                                                  //  color: Colors.white,
                                                  child: Row(
                                                    children: [
                                                      Text(
                                                        loaded
                                                            ? _storeSearchList
                                                                .length
                                                                .toString()
                                                            : " ",
                                                        style: TextStyle(
                                                            color: Colors.black,
                                                            fontSize: SizeConfig
                                                                    .textMultiplier! *
                                                                2,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            fontFamily:
                                                                'Arial'),
                                                      ),
                                                      SizedBox(
                                                        width: SizeConfig
                                                                .widthMultiplier! *
                                                            2,
                                                      ),
                                                      Text(
                                                        "${getLang(context, "Machinery")}",
                                                        style: TextStyle(
                                                            color: Colors.black,
                                                            fontSize: SizeConfig
                                                                    .textMultiplier! *
                                                                2,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            fontFamily:
                                                                'Arial'),
                                                      ),
                                                    ],
                                                  ),
                                                )),
                                            Spacer(flex: 1),
                                            Flexible(
                                                flex: 2,
                                                fit: FlexFit.loose,
                                                child: InkWell(
                                                  child: Container(
                                                      alignment:
                                                          Alignment.center,
                                                      width: SizeConfig
                                                              .widthMultiplier! *
                                                          23,
                                                      decoration: BoxDecoration(
                                                        color:
                                                            Color(0xffDFDFDF),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(10),
                                                      ),
                                                      child: Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center, //Center Column contents vertically,
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .center,
                                                          children: [
                                                            Container(
                                                              // color: Colors.green,
                                                              child: Align(
                                                                alignment:
                                                                    Alignment
                                                                        .center,
                                                                child: Text(
                                                                  getLang(
                                                                      context,
                                                                      "Branch"),
                                                                  style: TextStyle(
                                                                      color: Colors
                                                                          .black,
                                                                      fontSize:
                                                                          SizeConfig.textMultiplier! *
                                                                              1.5,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .bold,
                                                                      fontFamily:
                                                                          'Arial'),
                                                                ),
                                                              ),
                                                            ),
                                                            IconButton(
                                                              padding:
                                                                  EdgeInsets
                                                                      .zero,
                                                              constraints:
                                                                  BoxConstraints(),
                                                              icon: Icon(
                                                                  Icons
                                                                      .location_on,
                                                                  size: SizeConfig
                                                                          .imageSizeMultiplier! *
                                                                      5),
                                                              onPressed: () {
                                                                menue2(context);
                                                              },
                                                            ),
                                                          ])),
                                                  onTap: () {
                                                    menue2(context);
                                                  },
                                                )),
                                            SizedBox(
                                              width:
                                                  SizeConfig.widthMultiplier!,
                                            ),
                                            Flexible(
                                              flex: 2,
                                              fit: FlexFit.loose,
                                              child: Stack(
                                                clipBehavior: Clip.none,
                                                children: [
                                                  InkWell(
                                                      child: Container(
                                                          width: SizeConfig
                                                                  .widthMultiplier! *
                                                              23,
                                                          decoration:
                                                              BoxDecoration(
                                                            color: Color(
                                                                0xffDFDFDF),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        10),
                                                          ),
                                                          child: Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .center, //Center Column contents vertically,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .center,
                                                              children: [
                                                                Container(
                                                                  // color:
                                                                  //  Colors.green,

                                                                  alignment:
                                                                      Alignment
                                                                          .center,
                                                                  child: Text(
                                                                    "${getLang(context, "Sort By")}",
                                                                    style: TextStyle(
                                                                        color: Colors
                                                                            .black,
                                                                        fontSize:
                                                                            SizeConfig.textMultiplier! *
                                                                                1.5,
                                                                        fontWeight:
                                                                            FontWeight
                                                                                .bold,
                                                                        fontFamily:
                                                                            'Arial'),
                                                                  ),
                                                                ),
                                                                IconButton(
                                                                  padding:
                                                                      EdgeInsets
                                                                          .zero,
                                                                  constraints:
                                                                      BoxConstraints(),
                                                                  key: _accKey,
                                                                  icon: Icon(
                                                                      down
                                                                          ? Icons
                                                                              .arrow_drop_down_outlined
                                                                          : Icons
                                                                              .arrow_drop_up_outlined,
                                                                      size: SizeConfig
                                                                              .imageSizeMultiplier! *
                                                                          5),
                                                                  onPressed:
                                                                      () {
                                                                    if (loaded) {
                                                                      if (data.length >
                                                                          0)
                                                                        menue(
                                                                            context);
                                                                    }

                                                                    /// setState(() {
                                                                    //down = down
                                                                    //    ? false
                                                                    //     : true;
                                                                    //  print(down);
                                                                    //  showPopUpMenuAtPosition(
                                                                    //   context);
                                                                    //   });
                                                                  },
                                                                ),
                                                              ])),
                                                      onTap: () {
                                                        menue(context);
                                                      }),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ))),
                              ]),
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
                                  Opacity(
                                      opacity: down ? 1.0 : 0.2,
                                      child: loaded
                                          ? Container()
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
                                                    alignment: Alignment.center,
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
                                                ]))
                                  // remaining stuffs
                                ]),
                              ),
                            );
                          },
                        ))
                  ],
                ),
              ],
            ),
          ),
        ));
  }

  Future<dynamic> menue2(BuildContext context) {
    final List<String> branch = [];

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
                  itemCount: Menue2.length,
                  itemBuilder: (BuildContext context, int index) {
                    return Center(
                        child: Container(
                            margin: EdgeInsets.all(10),
                            width: SizeConfig.widthMultiplier! * 100,
                            height: SizeConfig.heightMultiplier! * 8,
                            alignment: Alignment.center,
                            color: Colors.red,
                            child: Text(
                              Menue2[index].warehousename,
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold),
                            )));
                  }),
            ),
          );
        });
  }

  Future<dynamic> menue(BuildContext context) {
    //final List<String> branch=["Nyala","Dongola","Gedaref","Atbara","New Halfa","Managil","Damzin","Al Fasher","El Ginena","Wad-Madni"];

    //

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
                  //  color: Colors.red,
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(50.0),
                      topRight: Radius.circular(50.0))),
              height: SizeConfig.heightMultiplier! * 100,
              //could change this to Color(0xFF737373),
              //so you don't have to change MaterialApp canvasColor
              child: loaded
                  ? new Container(
                      padding: EdgeInsets.all(20),
                      decoration: new BoxDecoration(
                          color: Colors.white,
                          borderRadius: new BorderRadius.only(
                              topLeft: const Radius.circular(50.0),
                              topRight: const Radius.circular(50.0))),
                      child: ListView.builder(
                        itemCount: data.length,
                        itemBuilder: (BuildContext context, int index) =>
                            EntryItem(
                          data[index],
                        ),
                      ),
                    )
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
                    )));
        });
  }
}

class Entry {
  final String title;
  final List<Entry>
      children; // Since this is an expansion list ...children can be another list of entries

  Entry(this.title, [this.children = const <Entry>[]]);
}

class EntryItem extends StatefulWidget {
  EntryItem(this.entry);
  final Entry entry;

  @override
  State<EntryItem> createState() => _EntryItemState();
}

class _EntryItemState extends State<EntryItem> {
  final _MachState machChange = new _MachState();

  // This function recursively creates the multi-level list rows.
  Widget _buildTiles(Entry root) {
    if (root.children.isEmpty) {
      return ListTile(
        //  contentPadding: EdgeInsets.only(left: 45),
        title: Text(
          root.title,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        onTap: () {
          //   print(root.title);
          setState(() {
            searchMenue = root.title;
            searchtext.text = searchMenue;
            searchType = "2";
          });
          Navigator.pop(context);
        },
      );
    }
    return ExpansionTile(
      textColor: Colors.red,
      iconColor: Colors.red,
      key: PageStorageKey<Entry>(root),
      title: Text(
        root.title,
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      children: root.children.map<Widget>(_buildTiles).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return _buildTiles(widget.entry);
  }
}
