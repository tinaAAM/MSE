import 'dart:convert';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mse/API/searchCartWithId.dart';
import 'package:mse/MSG/errorMsg.dart';
import 'package:mse/Machinery.dart';
import 'package:mse/cart.dart';
import 'package:mse/classe/CatogreyListClass.dart';
import 'package:mse/classe/storItem.dart';
import 'package:intl/intl.dart' as intl;
import 'package:mse/itemDetails.dart';
import 'package:mse/mach.dart';
import 'package:mse/main.dart';
import 'dart:typed_data';
import '../../../applocal.dart';
import '../../../config.dart';
import 'package:flutter/services.dart' as rootBundle;
import 'package:cached_network_image/cached_network_image.dart';

/*Future<List<MachineryClass>?> ReadJsonData() async {
  //read json file
  final jsondata =
      await rootBundle.rootBundle.loadString('assets/data/mach.json');
  //decode json data as list
  final list = json.decode(jsondata) as List<dynamic>;
  print(list[0]);
  for (var mach in list) (print(mach));
  //map json and initialize using DataModel
  return list.map((e) => MachineryClass.fromJson(e)).toList();
}*/

class Grideview extends StatefulWidget {
  bool? down = true;
  List<StoreItem> item;
  Function callbackFunction;
  String totalCart;
  // List<MachineryList> Machineries = <MachineryList>[];

  Grideview(
      {this.down,
      required this.item,
      Key? key,
      required this.callbackFunction,
      required this.totalCart})
      : super(key: key);

  @override
  _GrideviewState createState() => _GrideviewState();
}

class _GrideviewState extends State<Grideview> with TickerProviderStateMixin {
  //============error msg
  bool _absorbing = false;

  final formatter = intl.NumberFormat.decimalPattern();

  bool loaded = false;
  int counter = -1;

  var token;
  String? lang;
  //==================cart count
  int cartCountValue = 0;
//=============loading indicater
  void _fetchData(BuildContext context, StoreItem item) async {
    // show the loading dialog
    showDialog(
        // The user CANNOT close this dialog  by pressing outsite it
        barrierDismissible: false,
        context: context,
        builder: (_) {
          return Dialog(
            // The background color
            backgroundColor: Colors.white,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  // The loading indicator
                  CircularProgressIndicator(color: Colors.red),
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

    var valueResut = await SearchCart(token)
        .fetchItemCartAndStore(item.id, item.available_qty);
    print("prent value after return ${valueResut}");
    setState(() {
      _absorbing = true;
    });
    if (valueResut == '1') {
      final response = await http
          .post(Uri.parse('http://mse.mahgoubsons.com/api/create/store_basket'),
              // Send authorization headers to the backend.
              headers: {
                "TRONGATETOKEN": token,
              },
              body: json.encode(
                {
                  "item_code": item.item_code,
                  "item_qty": "1",
                },
              ))
          .then((http.Response e) {
        if (e.statusCode == 200) {
          print("response.body in login ${e.body}");
          setState(() {
            mySharedPreferences!.setInt('cartCount', cartCountValue + 1);
            cartCountValue = cartCountValue + 1;
            widget.totalCart = (int.parse(widget.totalCart) + 1).toString();
            widget.callbackFunction(int.parse(widget.totalCart));
            _absorbing = false;
          });

          /*   Navigator.of(context)
                                                        .pushAndRemoveUntil(
                                                            MaterialPageRoute(
                                                                builder:
                                                                    (context) =>
                                                                        Cart()),
                                                            (route) => false);*/
        } else {
          setState(() {
            valueResut = '4';
          });
        }
      });
    } else {
      if (valueResut == '2') {
        setState(() {
          _absorbing = false;
        });
      }
    }
    await Future.delayed(const Duration(seconds: 1)).then((value) {
      if (valueResut == '1' || valueResut == '2') {
        setState(() {
          _absorbing = true;
        });
        Fluttertoast.showToast(
                msg: "+ 1 added",
                toastLength: Toast.LENGTH_SHORT,
                gravity: ToastGravity.CENTER,
                timeInSecForIosWeb: 1,
                backgroundColor: Colors.red,
                textColor: Colors.white,
                fontSize: 16.0)
            .whenComplete(() {
          setState(() {
            _absorbing = false;
          });
        });
      }
      if (valueResut == '3' || valueResut == '4') {
        setState(() {
          _absorbing = true;
        });
        Fluttertoast.showToast(
                msg: lang == 'en'
                    ? "not completed successfully"
                    : "لم تتم العملية بنجاح",
                toastLength: Toast.LENGTH_SHORT,
                gravity: ToastGravity.CENTER,
                timeInSecForIosWeb: 1,
                backgroundColor: Colors.red,
                textColor: Colors.white,
                fontSize: 16.0)
            .whenComplete(() {
          setState(() {
            _absorbing = false;
          });
        });
      }
    });

    // Close the dialog programmatically
    Navigator.of(context).pop();
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    token = mySharedPreferences!.getString('token');
    cartCountValue = mySharedPreferences!.getInt('cartCount')!;

    setState(() {
      lang = mySharedPreferences!.getString('lang');

      loaded = true;
    });
  }

  Widget build(BuildContext context) {
    return SingleChildScrollView(
        child: AbsorbPointer(
            absorbing: _absorbing,
            child: Column(children: [
              loaded
                  ? GridView.builder(
                      scrollDirection: Axis.vertical,
                      shrinkWrap: true,
                      physics: ScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisExtent: SizeConfig.heightMultiplier! * 52,
                      ),
                      itemCount: widget.item.length,
                      itemBuilder: (BuildContext ctx, index) {
                        return InkWell(
                          child: Container(
                              margin: EdgeInsets.only(
                                  top: SizeConfig.heightMultiplier!,
                                  left: SizeConfig.widthMultiplier! * 2,
                                  right: SizeConfig.widthMultiplier! * 2,
                                  bottom: SizeConfig.heightMultiplier! * 2),
                              width: SizeConfig.widthMultiplier! * 45,
                              height: SizeConfig.heightMultiplier! * 45,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                color: Color(0xffEBEBEB),
                              ),
                              child: Stack(clipBehavior: Clip.none, children: [
                                Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Container(
                                        margin: EdgeInsets.only(
                                            top: SizeConfig.heightMultiplier! -
                                                2.5,
                                            left: SizeConfig.widthMultiplier!,
                                            right: SizeConfig.widthMultiplier!,
                                            bottom:
                                                SizeConfig.heightMultiplier! *
                                                    2),
                                        width: SizeConfig.widthMultiplier! * 44,
                                        height:
                                            SizeConfig.heightMultiplier! * 22,
                                        child: Stack(
                                            clipBehavior: Clip.none,
                                            children: [
                                              Center(
                                                child: Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    Container(
                                                        padding: EdgeInsets.only(
                                                            top: SizeConfig
                                                                .heightMultiplier!,
                                                            left: SizeConfig.widthMultiplier! *
                                                                2,
                                                            right: SizeConfig.widthMultiplier! *
                                                                2,
                                                            bottom: SizeConfig
                                                                    .heightMultiplier! *
                                                                2),
                                                        decoration:
                                                            BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(15),
                                                          color: Colors.white,
                                                        ),
                                                        width: SizeConfig
                                                                .widthMultiplier! *
                                                            42,
                                                        height: SizeConfig
                                                                .heightMultiplier! *
                                                            22,
                                                        alignment:
                                                            Alignment.center,
                                                        //  color: Colors.white,
                                                        child: widget
                                                                    .item[index]
                                                                    .picture_path
                                                                    .isEmpty ||
                                                                !(widget
                                                                    .item[index]
                                                                    .picture_path
                                                                    .contains(widget.item[index].picture_file_name))
                                                            ? new Icon(
                                                                Icons
                                                                    .image_not_supported_outlined,
                                                                color: Color(
                                                                    0xff707071),
                                                              )
                                                            : Image.network(
                                                                widget
                                                                    .item[index]
                                                                    .picture_path,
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
                                                                  color: Color(
                                                                      0xff707071),
                                                                ),
                                                              ))
                                                  ],
                                                ),
                                              ),
                                              if (widget.item[index]
                                                      .available_qty ==
                                                  0)
                                                Positioned(
                                                  top: 5,
                                                  right: lang == 'en' ? 5 : 105,
                                                  child: Container(
                                                      alignment:
                                                          Alignment.center,
                                                      height: SizeConfig
                                                              .heightMultiplier! *
                                                          4,
                                                      width: SizeConfig
                                                              .widthMultiplier! *
                                                          6,
                                                      child: Text(lang == 'en'
                                                          ? "Sold Out"
                                                          : "غير متوفر")),
                                                ),
                                            ]),
                                      ),
                                      Container(
                                        alignment: lang == 'en'
                                            ? Alignment.centerLeft
                                            : Alignment.centerRight,
                                        margin: EdgeInsets.only(
                                          left: lang == 'en'
                                              ? SizeConfig.widthMultiplier! * 2
                                              : 0,
                                          right: lang == 'ar'
                                              ? SizeConfig.widthMultiplier! * 2
                                              : 0,
                                        ),
                                        child: //SizedBox
                                            Text(
                                          lang == 'en'
                                              ? widget
                                                  .item[index].item_name_english
                                              : widget
                                                  .item[index].item_name_arabic,
                                          style: TextStyle(
                                              color: Colors.black,
                                              fontSize:
                                                  SizeConfig.textMultiplier! *
                                                      1.5,
                                              fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                      SizedBox(
                                        height: SizeConfig.heightMultiplier!,
                                      ),
                                      Container(
                                        alignment: lang == 'en'
                                            ? Alignment.centerLeft
                                            : Alignment.centerRight,
                                        margin: EdgeInsets.only(
                                          left: lang == 'en'
                                              ? SizeConfig.widthMultiplier! * 2
                                              : 0,
                                          right: lang == 'ar'
                                              ? SizeConfig.widthMultiplier! * 2
                                              : 0,
                                        ),
                                        child: //SizedBox
                                            Text(
                                          lang == 'en'
                                              ? widget.item[index]
                                                  .category_name_english
                                              : (widget
                                                          .item[index]
                                                          .category_name_arabic
                                                          .length >
                                                      1
                                                  ? widget.item[index]
                                                      .category_name_arabic
                                                  : "No Arbic name"),
                                          style: TextStyle(
                                              color: Colors.black,
                                              fontSize:
                                                  SizeConfig.textMultiplier! *
                                                      1.5,
                                              fontWeight: FontWeight.normal),
                                        ),
                                      ),
                                      SizedBox(
                                        height: SizeConfig.heightMultiplier!,
                                      ),
                                      if (widget.item[index].brand_code != "-1")
                                        Container(
                                          alignment: lang == 'en'
                                              ? Alignment.centerLeft
                                              : Alignment.centerRight,
                                          margin: EdgeInsets.only(
                                            left: lang == 'en'
                                                ? SizeConfig.widthMultiplier! *
                                                    2
                                                : 0,
                                            right: lang == 'ar'
                                                ? SizeConfig.widthMultiplier! *
                                                    2
                                                : 0,
                                          ),
                                          child: //SizedBox
                                              Text(
                                            lang == 'en'
                                                ? widget
                                                    .item[index].brand_name_en
                                                : widget
                                                    .item[index].brand_name_ar,
                                            style: TextStyle(
                                                color: Colors.red,
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        1.5,
                                                fontWeight: FontWeight.normal),
                                          ),
                                        ),
                                      SizedBox(
                                        height: SizeConfig.heightMultiplier!,
                                      ),
                                      Align(
                                          alignment: lang == 'en'
                                              ? Alignment.centerLeft
                                              : Alignment.centerRight,
                                          child: Container(
                                            width: SizeConfig.widthMultiplier! *
                                                30,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    5,
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius:
                                                  BorderRadius.circular(15),
                                            ),
                                            alignment: Alignment.center,
                                            margin: EdgeInsets.only(
                                              left: lang == 'en'
                                                  ? SizeConfig
                                                          .widthMultiplier! *
                                                      2
                                                  : 0,
                                              right: lang == 'ar'
                                                  ? SizeConfig
                                                          .widthMultiplier! *
                                                      2
                                                  : 0,
                                            ),
                                            child: Text(
                                              //SizedBox
                                              formatter.format(double.parse(
                                                  widget.item[index].price)),
                                              style: TextStyle(
                                                  color: Colors.black,
                                                  fontSize: SizeConfig
                                                          .textMultiplier! *
                                                      2,
                                                  fontWeight: FontWeight.bold),
                                            ),
                                          )),
                                      // Spacer(),
                                      Expanded(
                                        child: Container(
                                            margin: EdgeInsets.all(5),
                                            alignment: Alignment.center,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    8.5,
                                            //  width: SizeConfig.widthMultiplier! * 20,
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment
                                                  .start, //Center Row contents horizontally,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: [
                                                InkWell(
                                                  child: Container(
                                                    height: SizeConfig
                                                            .heightMultiplier! *
                                                        5,
                                                    width: SizeConfig
                                                            .widthMultiplier! *
                                                        15,
                                                    decoration: BoxDecoration(
                                                        color: Colors.white,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(10),
                                                        border: Border.all(
                                                          color:
                                                              Color(0xffEA2127),
                                                        )),
                                                    child: Center(
                                                        child: Icon(
                                                      Icons
                                                          .add_shopping_cart_outlined,
                                                      color: Colors.red,
                                                      size: SizeConfig
                                                              .imageSizeMultiplier! *
                                                          5,
                                                    )),
                                                  ),
                                                  onTap: () async {
                                                    if (double.parse(widget
                                                            .item[index]
                                                            .price) >
                                                        0) {
                                                      if (double.parse(widget
                                                              .item[index]
                                                              .available_qty) >
                                                          0) {
                                                        _fetchData(context,
                                                            widget.item[index]);
                                                      } else {
                                                        setState(() {
                                                          _absorbing = true;
                                                        });
                                                        ErroMsg(context)
                                                            .snackBarWithCallback(
                                                                lang == 'en'
                                                                    ? "out of stock"
                                                                    : "غير متوفر",
                                                                () {
                                                          setState(() {
                                                            _absorbing = false;
                                                          });
                                                        });
                                                      }
                                                    } else {
                                                      setState(() {
                                                        _absorbing = true;
                                                      });
                                                      ErroMsg(context)
                                                          .snackBarWithCallback(
                                                              lang == 'en'
                                                                  ? "the price not showing"
                                                                  : "لا يوجد سعر للسلعة",
                                                              () {
                                                        setState(() {
                                                          _absorbing = false;
                                                        });
                                                      });
                                                    }
                                                  },
                                                ),
                                                SizedBox(
                                                  width: SizeConfig
                                                          .widthMultiplier! *
                                                      2,
                                                ),
                                                Expanded(
                                                  child: InkWell(
                                                    child: Container(
                                                      height: SizeConfig
                                                              .heightMultiplier! *
                                                          5,
                                                      decoration: BoxDecoration(
                                                          color: Colors.red,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(10),
                                                          border: Border.all(
                                                            color: Color(
                                                                0xffEA2127),
                                                          )),
                                                      child: Center(
                                                          child: Text(
                                                        getLang(context,
                                                            "More detail"),
                                                        style: TextStyle(
                                                            color: Colors.white,
                                                            fontSize: SizeConfig
                                                                    .textMultiplier! *
                                                                1.2),
                                                      )),
                                                    ),
                                                    onTap: () {
                                                      Navigator.of(context).push(
                                                          MaterialPageRoute(
                                                              builder: (context) =>
                                                                  ItemDetails(
                                                                      id: widget
                                                                          .item[
                                                                              index]
                                                                          .id)));
                                                    },
                                                  ),
                                                ),
                                              ],
                                            )),
                                      )
                                    ]),
                                /* Positioned(
                            bottom: -23,
                            right: lang == "en" ? 15 : 100,
                            child: InkWell(
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Color(0xff606061),
                                  shape: BoxShape.circle,
                                ),
                                alignment: Alignment.center,
                                height: SizeConfig.heightMultiplier! * 8.5,
                                width: SizeConfig.widthMultiplier! * 9,
                                child: IconButton(
                                  icon: Icon(Icons.arrow_forward_ios_rounded,
                                      color: Colors.white,
                                      size:
                                          SizeConfig.imageSizeMultiplier! * 5),
                                  onPressed: () {
                                    print("am here 3");
                                    /*  Navigator.of(context).push(
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                ItemDetails()));*/
                                  },
                                ),
                              ),
                              onTap: () {
                                print("am here 2");
                                /*   Navigator.of(context).push(MaterialPageRoute(
                                    builder: (context) => ItemDetails()));*/
                              },
                            )),*/
                              ])),
                          onTap: () {},
                        );
                      })
                  : Center(
                      child: CircularProgressIndicator(
                      valueColor: new AlwaysStoppedAnimation<Color>(
                          Colors.red), //choose your own color
                    )),
              SizedBox(
                height: SizeConfig.heightMultiplier,
              )
            ])));
  }
}
