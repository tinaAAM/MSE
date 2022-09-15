import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:mse/applocal.dart';
import 'package:mse/cart.dart';
import 'package:mse/classe/CatogreyListClass.dart';
import 'package:mse/classe/storItem.dart';
import 'package:mse/closedart.dart';
import 'package:mse/config.dart';
import 'package:mse/ecomerce/eCommerce/ECommerceFunction/gridview.dart';
import 'package:mse/main.dart';
import 'package:mse/E_comerce.dart';

TextEditingController searchtext = new TextEditingController();
String searchMenue = "";
String searchType = "0";

class fertriserShop extends StatefulWidget {
  const fertriserShop({Key? key}) : super(key: key);

  @override
  State<fertriserShop> createState() => _fertriserShopState();
}

class _fertriserShopState extends State<fertriserShop> {
  String? lang;
  bool down = true;
  //  final GlobalKey _mesKey = GlobalKey();
  final GlobalKey _accKey = GlobalKey();

  // TextEditingController searchtext = new TextEditingController();
  //===================
  final key = GlobalKey<ScaffoldState>();
  final TextEditingController _searchQuery = TextEditingController();
  // List<Building> _list;
  List<StoreItem> _storeSearchList = [];

  bool? _IsSearching;
  String _searchText = "";

  //=====================
  bool loaded = false;
  List<StoreItem> store = [];

  Future<List<StoreItem>> fetchItem() async {
    final response = await http.get(Uri.parse(
        'http://mse.mahgoubsons.com/store_items/fetch_by_category_url/inputs'));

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
            store.add(StoreItem.fromJson(map));

            //  print('Id-------${store.length}');
          }
        }
      }
      // print(Machineries[1]);
      return store;
    } else {
      // If the server did not return a 200 OK response,
      // then throw an exception.
      throw Exception('Failed to load ');
    }
  }

//==================mneu1
  List<Entry> data = [];
  late Entry entry;
  List<CatogreyList> Menue = [];
  Future<List<Entry>> fetchListMenue() async {
    final response = await http.get(Uri.parse(
        'http://mse.mahgoubsons.com/api/get/categories/?parent*!underscore!*category*!underscore!*id=2'));

    if (response.statusCode == 200) {
      // If the call to the server was successful, parse the JSON
      // List<dynamic> values = <dynamic>[];
      setState(() {
        var values = json.decode(response.body);
        //  print("am here ${values.toString()}");
        if (values.length > 0) {
          for (int i = 0; i < values.length; i++) {
            if (values[i] != null) {
              Map<String, dynamic> map = values[i];
              Menue.add(CatogreyList.fromJson(map));
              print("menue ----${Menue[i].category_name_arabic}");
              entry = lang == 'en'
                  ? Entry(Menue[i].category_name_english)
                  : Entry(Menue[i].category_name_arabic);

              data.add(entry);
              print('data------${data.length}');
            }
          }
        }
      });
      // print(Machineries[1]);
      return data;
    } else {
      // If the server did not return a 200 OK response,
      // then throw an exception.
      throw Exception('Failed to load ');
    }
  }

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

  @override
  void initState() {
    super.initState();
    print(fetchItem().then((value) {
      setState(() {
        loaded = true;

        _storeSearchList = store;
        fetchListMenue();
      });
    }));
    //  WidgetsBinding.instance.addPostFrameCallback((_) => fetchMachinery());
    setState(() {
      lang = mySharedPreferences!.getString('lang');
      //  arabicLanguage = lang == 'ar' ? true : false;
      // print("in first step${lang}");
      _IsSearching = false;
    });
    searchtext.addListener(() {
      setState(() {
        print("addListener");
        _storeSearchList = store
            .where((storeData) => lang == 'en'
                ? storeData.brand_name_en
                    .toLowerCase()
                    .startsWith(searchtext.text.toLowerCase())
                : storeData.brand_name_en
                    .startsWith(searchtext.text.toLowerCase()))
            .toList();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
        onWillPop: new closeDart(context).onBackPressed,
        child: Scaffold(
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
                        height: SizeConfig.heightMultiplier! * 30,
                        child: Stack(clipBehavior: Clip.none, children: [
                          Column(
                              mainAxisAlignment: MainAxisAlignment
                                  .center, //Center Column contents vertically,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: <Widget>[
                                Directionality(
                                  textDirection: TextDirection.ltr,
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment
                                        .start, //Center Column contents vertically,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Flexible(
                                        fit: FlexFit.loose,
                                        child: Container(
                                          // color: Colors.amber,
                                          width:
                                              SizeConfig.widthMultiplier! * 10,
                                          child: Align(
                                            alignment: Alignment.center,
                                            child: IconButton(
                                              padding: EdgeInsets.zero,
                                              onPressed: () {
                                                searchtext.clear();
                                                Navigator.of(context).push(
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            Ecom()));
                                              },
                                              icon: Icon(
                                                  Icons.arrow_back_ios_sharp,
                                                  color: Colors.black,
                                                  size: SizeConfig
                                                          .imageSizeMultiplier! *
                                                      5),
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
                                              "${getLang(context, "Inputs")}",
                                              style: TextStyle(
                                                  color: Colors.black,
                                                  fontSize: SizeConfig
                                                          .textMultiplier! *
                                                      2,
                                                  fontWeight: FontWeight.bold,
                                                  fontFamily: 'Arial'),
                                            ),
                                          ))),
                                      Expanded(
                                        flex: 1,
                                        child: InkWell(
                                          onTap: () {
                                            Navigator.of(context).push(
                                                MaterialPageRoute(
                                                    builder: (context) =>
                                                        Cart()));
                                          },
                                          child: Container(
                                              child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .center, //Center Column contents vertically,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: [
                                                Stack(
                                                  clipBehavior: Clip.none,
                                                  children: [
                                                    Align(
                                                      alignment:
                                                          Alignment.center,
                                                      child: Icon(
                                                        Icons
                                                            .shopping_cart_outlined,
                                                        color: Colors.grey[400],
                                                        size: SizeConfig
                                                                .imageSizeMultiplier! *
                                                            7.5,
                                                      ),
                                                    ),
                                                    Positioned(
                                                      right: 0,
                                                      top: -10,
                                                      child: Container(
                                                        width: SizeConfig
                                                                .widthMultiplier! *
                                                            2,
                                                        height: SizeConfig
                                                                .heightMultiplier! *
                                                            2,
                                                        decoration:
                                                            BoxDecoration(
                                                          shape:
                                                              BoxShape.circle,
                                                          color:
                                                              Color(0xffea2127),
                                                          border: Border.all(
                                                              color: Color(
                                                                  0xffea2127),
                                                              width: 1),
                                                        ),
                                                      ),
                                                    )
                                                  ],
                                                ),
                                              ])),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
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
                                        controller: searchtext,
                                        onChanged: (text) {
                                          if (text.isEmpty) {
                                            setState(() {
                                              _storeSearchList = store;
                                            });
                                          } else {
                                            setState(() {
                                              searchType = "1";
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
                                                          .startsWith(searchtext
                                                              .text
                                                              .toLowerCase()))
                                                  .toList();
                                            });
                                          }
                                          print('First text field: $text');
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
                                                flex: 4,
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
                                                        "${getLang(context, "Inputs")}",
                                                        style: TextStyle(
                                                            color: Colors.black,
                                                            fontSize: SizeConfig
                                                                    .textMultiplier! *
                                                                1.5,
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
                                              flex: 3,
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
                                      child: /* down
                                          ? IgnorePointer(
                                              ignoring: !down ? true : false,
                                              child: Grideview(down))
                                          :*/
                                          loaded
                                              ? Container()
                                              : Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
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
    final List<String> branch = [
      "Nyala",
      "Dongola",
      "Gedaref",
      "Atbara",
      "New Halfa",
      "Managil",
      "Damzin",
      "Al Fasher",
      "El Ginena",
      "Wad-Madni"
    ];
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
                  itemCount: branch.length,
                  itemBuilder: (BuildContext context, int index) {
                    return Center(
                        child: Container(
                            margin: EdgeInsets.all(10),
                            width: SizeConfig.widthMultiplier! * 100,
                            height: SizeConfig.heightMultiplier! * 8,
                            alignment: Alignment.center,
                            color: Colors.red,
                            child: Text(
                              branch[index],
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
              child: loaded
                  ? new Container(
                      decoration: new BoxDecoration(
                          color: Colors.white,
                          borderRadius: new BorderRadius.only(
                              topLeft: const Radius.circular(50.0),
                              topRight: const Radius.circular(50.0))),
                      child: ListView.builder(
                          itemCount: data.length,
                          itemBuilder: (BuildContext context, int index) {
                            return Center(
                              child: Container(
                                  margin: EdgeInsets.all(20),
                                  width: SizeConfig.widthMultiplier! * 100,
                                  height: SizeConfig.heightMultiplier! * 8,
                                  alignment: Alignment.center,
                                  color: Colors.red,
                                  child: EntryItem(
                                    data[index],
                                  )),
                            );
                          }),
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
  final _fertriserShopState machChange = new _fertriserShopState();

  // This function recursively creates the multi-level list rows.
  Widget _buildTiles(Entry root) {
    if (root.children.isEmpty) {
      return ListTile(
        //  contentPadding: EdgeInsets.only(left: 45),
        title: Text(
          root.title,
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        onTap: () {
          print("root.title ${root.title}");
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
