import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:mse/API/searchCartWithId.dart';
import 'package:mse/Dash.dart';
import 'package:mse/E_comerce.dart';
import 'package:mse/ItemD.dart';
import 'package:mse/MSG/errorMsg.dart';
import 'package:mse/applocal.dart';
import 'package:mse/cart.dart';
import 'package:mse/classe/oneRecordID.dart';
import 'package:mse/classe/storItem.dart';
import 'package:mse/config.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:mse/ecomerce/eCommerce/ECommerceFunction/ECommMenue.dart';
import 'package:mse/ecomerce/eCommerce/ECommerceFunction/Menue.dart';

import 'package:mse/mach.dart';
import 'package:mse/main.dart';

class ItemDetails extends StatefulWidget {
  final String id;

  ItemDetails({
    required this.id,
    Key? key,
  }) : super(key: key);

  @override
  _ItemDetailsState createState() => _ItemDetailsState();
}

class _ItemDetailsState extends State<ItemDetails> {
  //============error msg
  bool _absorbing = false;

  late CarouselSlider carouselSlider;
  int _current = 0;
  List imgList = [];
  late OneRecordId oneItem;
  //==========================add to cart
  void _fetchData(BuildContext context, OneRecordId item) async {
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
            // widget.totalCart = (int.parse(widget.totalCart) + 1).toString();
            //  widget.callbackFunction(int.parse(widget.totalCart));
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
  //==========================

  Future<OneRecordId> fetchStore() async {
    //https://trongate.io/mse/api/get/store_items/9
    final response = await http.get(Uri.parse(
        'http://mse.mahgoubsons.com/api/get/store_items/${widget.id}'));
    print(response.statusCode);
    if (response.statusCode == 200) {
      setState(() {
        var values = jsonDecode(response.body);
        if (values != null) {
          Map<String, dynamic> map = values;
          oneItem = OneRecordId.fromJson(map);
          print("one item ${oneItem}");
        }
      });

      // print(store[0]);
      return oneItem;
    } else {
      // If the server did not return a 200 OK response,
      // then throw an exception.
      print("token ${response.statusCode}");
      throw Exception('Failed to load ');
    }
  }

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

  //==================cart count
  var token;
  int cartCountValue = 0;
  var lang;
  bool loaded = false;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    print("id is  ${widget.id}");
    setState(() {
      lang = mySharedPreferences!.getString('lang');
    });
    fetchStore().then((value) {
      setState(() {
        print('one time record ${oneItem.picture}');
        print(
            " oneItem.picture_path.contains(oneItem.picture) ${oneItem.picture_path.contains(oneItem.picture)}");
        if (oneItem.picture.isNotEmpty) {
          if (oneItem.picture_path.endsWith(oneItem.picture)) {
            print("pictur path ${oneItem.picture_path}");
            imgList.add(oneItem.picture_path);
            print(oneItem.gallery_pics);
            for (int i = 0; i < oneItem.gallery_pics.length; i++) {
              if (oneItem.gallery_pics[i] != null) {
                imgList.add(oneItem.gallery_pics[i]);
                print("imglist ${imgList}");
              }
            }
          }
        }
        print("imglist ${imgList}");
        cartCountValue = mySharedPreferences!.getInt('cartCount')!;
        token = mySharedPreferences!.getString('token');

        ///api/get/store_basket
        loaded = true;
      });
    });
  }

  Widget build(BuildContext context) {
    void onPageChange(int index, CarouselPageChangedReason changeReason) {
      // print("index ${index}");
      // print("current ${_current}");
      setState(() {
        _current = index;
        //   print("current ${_current}");
      });
    }

    @override
    void dispose() {
      super.dispose();
      //  _timer.cancel();
    }

    return Scaffold(
        bottomSheet: Container(
          height: SizeConfig.heightMultiplier! * 10,
          padding: EdgeInsets.only(
              left: SizeConfig.widthMultiplier! * 2.5,
              right: SizeConfig.widthMultiplier! * 2.5),
          child: Row(
            mainAxisAlignment:
                MainAxisAlignment.center, //Center Row contents horizontally,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              InkWell(
                child: Container(
                  height: SizeConfig.heightMultiplier! * 7,
                  width: SizeConfig.widthMultiplier! * 50,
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
                      child: Row(
                          mainAxisAlignment: MainAxisAlignment
                              .center, //Center Row contents horizontally,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                        Center(
                            child: Icon(
                          Icons.add_shopping_cart_rounded,
                          color: Colors.red,
                          size: SizeConfig.imageSizeMultiplier! * 8,
                        )),
                        Text(
                          getLang(context, "Cart"),
                          style: TextStyle(
                              color: Colors.red,
                              fontSize: SizeConfig.textMultiplier! * 3,
                              fontWeight: FontWeight.normal,
                              fontFamily: 'Arial'),
                        ),
                      ])),
                ),
                onTap: () async {
                  if (double.parse(oneItem.price) > 0) {
                    if (double.parse(oneItem.available_qty) > 0) {
                      _fetchData(context, oneItem);
                    } else {
                      setState(() {
                        _absorbing = true;
                      });
                      ErroMsg(context).snackBarWithCallback(
                          lang == 'en' ? "out of stock" : "غير متوفر", () {
                        setState(() {
                          _absorbing = false;
                        });
                      });
                    }
                  } else {
                    setState(() {
                      _absorbing = true;
                    });
                    ErroMsg(context).snackBarWithCallback(
                        lang == 'en'
                            ? "the price not showing"
                            : "لا يوجد سعر للسلعة", () {
                      setState(() {
                        _absorbing = false;
                      });
                    });
                  }
                },
              ),
              Spacer(),
              InkWell(
                child: Container(
                  height: SizeConfig.heightMultiplier! * 7,
                  width: SizeConfig.widthMultiplier! * 40,
                  //   margin:
                  //  const EdgeInsets.symmetric(horizontal: 50),
                  decoration: BoxDecoration(
                    color: Color(0xffEA2127),
                    borderRadius: BorderRadius.circular(40),
                  ),
                  child: Center(
                    child: Text(
                      getLang(context, "Home"),
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: SizeConfig.textMultiplier! * 2,
                          fontWeight: FontWeight.normal,
                          fontFamily: 'Arial'),
                    ),
                  ),
                ),
                onTap: () {
                  Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(builder: (context) => Dash()),
                      (route) => false);
                },
              ),
            ],
          ),
        ),
        resizeToAvoidBottomInset: true,
        body: AbsorbPointer(
            absorbing: _absorbing,
            child: Container(
              color: Color(0xffebebeb),
              height: SizeConfig.heightMultiplier! * 100,
              width: SizeConfig.widthMultiplier! * 100,
              margin: EdgeInsets.only(
                top: SizeConfig.heightMultiplier! * 2,
              ),
              //left: SizeConfig.widthMultiplier!,
              // right: SizeConfig.widthMultiplier!,
              //bottom: SizeConfig.heightMultiplier! * 2),

              child: loaded
                  ? Column(
                      mainAxisAlignment: MainAxisAlignment
                          .start, //Center Column contents vertically,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Directionality(
                          textDirection: TextDirection.ltr,
                          child: Container(
                            // color: Colors.green,
                            height: SizeConfig.heightMultiplier! * 10,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment
                                  .center, //Center Row contents horizontally,
                              crossAxisAlignment: CrossAxisAlignment
                                  .center, //Center Row contents vertically,
                              children: [
                                Container(
                                  width: SizeConfig.widthMultiplier! * 10,
                                  height: SizeConfig.heightMultiplier! * 8,
                                  child: Align(
                                    alignment: Alignment.center,
                                    child: IconButton(
                                      onPressed: () {
                                        Navigator.of(context).push(
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    MenueOfEcommarce()));
                                      },
                                      icon: Icon(Icons.arrow_back_ios_sharp,
                                          color: Colors.black,
                                          size:
                                              SizeConfig.imageSizeMultiplier! *
                                                  5),
                                    ),
                                  ),
                                ),
                                Container(
                                  width: SizeConfig.widthMultiplier! * 70,
                                  height: SizeConfig.heightMultiplier! * 8,
                                  child: Align(
                                    alignment: Alignment.center,
                                    child: Text(
                                      "${getLang(context, "Item Detials")}",
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontSize:
                                              SizeConfig.textMultiplier! * 2.4,
                                          fontWeight: FontWeight.bold,
                                          fontFamily: 'Arial'),
                                    ),
                                  ),
                                ),
                                Container(
                                  //  color: Colors.red,
                                  //margin: EdgeInsets.only(
                                  //  top: SizeConfig.heightMultiplier! * 1.5,
                                  //left: SizeConfig.widthMultiplier!,
                                  // right: SizeConfig.widthMultiplier!,
                                  //bottom: SizeConfig.heightMultiplier! * 2),
                                  width: SizeConfig.widthMultiplier! * 20,
                                  height: SizeConfig.heightMultiplier! * 8,
                                  child: InkWell(
                                    onTap: () {
                                      //mySharedPreferences!.getInt('cartCount')
                                      if (cartCountValue > 0 &&
                                          double.parse(oneItem.price) > 0)
                                        Navigator.of(context).push(
                                            MaterialPageRoute(
                                                builder: (context) => Cart()));
                                    },
                                    child: Container(
                                      // right: SizeConfig.heightMultiplier! * 4),
                                      //height: SizeConfig.heightMultiplier! * 20,
                                      //  color: Colors.red,
                                      //  width: 10,
                                      //height: 40,
                                      child: Stack(
                                        children: [
                                          Align(
                                            alignment: Alignment.center,
                                            child: Icon(
                                              Icons.shopping_cart_outlined,
                                              color: cartCountValue <= 0
                                                  ? Colors.grey[400]
                                                  : Colors.red,
                                              size: SizeConfig
                                                      .imageSizeMultiplier! *
                                                  7.5,
                                            ),
                                          ),
                                          if (cartCountValue > 0)
                                            Align(
                                                alignment: Alignment.center,
                                                child: Container(
                                                    width: SizeConfig
                                                            .widthMultiplier! *
                                                        8,
                                                    height: SizeConfig
                                                            .widthMultiplier! *
                                                        12,
                                                    //color: Colors.blue,
                                                    // alignment: Alignment.topRight,

                                                    child: Align(
                                                      alignment:
                                                          Alignment.topCenter,
                                                      child: Container(
                                                        width: SizeConfig
                                                                .widthMultiplier! *
                                                            2,
                                                        height: SizeConfig
                                                                .heightMultiplier! *
                                                            2,
                                                        child: Text(
                                                            cartCountValue
                                                                .toString(),
                                                            style: TextStyle(
                                                                color:
                                                                    Colors.red,
                                                                fontSize: SizeConfig
                                                                        .textMultiplier! *
                                                                    1.2)),
                                                      ),
                                                    ))),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Container(
                          margin: EdgeInsets.only(
                            top: SizeConfig.heightMultiplier! * 1.5,
                          ),
                          width: SizeConfig.widthMultiplier! * 100,
                          height: SizeConfig.heightMultiplier! * 30,
                          decoration: BoxDecoration(
                            color: Colors.white,
                          ),
                          child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: <Widget>[
                                if (imgList.isEmpty)
                                  Container(
                                      width: SizeConfig.widthMultiplier! * 100,
                                      height: SizeConfig.heightMultiplier! * 30,
                                      color: Colors.white,
                                      margin: EdgeInsets.symmetric(
                                          horizontal: 10.0),
                                      child: Center(
                                        child: Icon(
                                          Icons.error,
                                          color: Color(0xff707071),
                                        ),
                                      )),
                                if (imgList.isNotEmpty)
                                  CarouselSlider(
                                      items: imgList.map((imgUrl) {
                                        return Builder(
                                          builder: (BuildContext context) {
                                            return Container(
                                                width: SizeConfig
                                                        .widthMultiplier! *
                                                    100,
                                                height: SizeConfig
                                                        .heightMultiplier! *
                                                    30,
                                                margin: EdgeInsets.symmetric(
                                                    horizontal: 10.0),
                                                decoration: BoxDecoration(
                                                    // color: Colors.green,

                                                    ),
                                                child: Image.network(
                                                  imgUrl,
                                                  loadingBuilder: (context,
                                                          child,
                                                          loadingProgress) =>
                                                      (loadingProgress == null)
                                                          ? child
                                                          : CircularProgressIndicator(),
                                                  errorBuilder: (context, error,
                                                          stackTrace) =>
                                                      new Icon(
                                                    Icons
                                                        .image_not_supported_outlined,
                                                    color: Color(0xff707071),
                                                  ),
                                                )
                                                /* CachedNetworkImage(
                                              imageUrl: imgUrl,
                                              placeholder: (context, url) =>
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
                                              )),
                                              errorWidget:
                                                  (context, url, error) =>
                                                      new Icon(
                                                Icons.error,
                                                color: Color(0xff707071),
                                              ),
                                            )*/
                                                );
                                          },
                                        );
                                      }).toList(),
                                      options: CarouselOptions(
                                          height:
                                              SizeConfig.heightMultiplier! * 30,
                                          initialPage: 0,
                                          enlargeCenterPage: true,
                                          autoPlay:
                                              imgList.length > 1 ? true : false,
                                          reverse: false,
                                          enableInfiniteScroll: true,
                                          autoPlayInterval:
                                              Duration(seconds: 2),
                                          autoPlayAnimationDuration:
                                              Duration(milliseconds: 2000),
                                          pauseAutoPlayOnTouch: true,
                                          scrollDirection: Axis.horizontal,
                                          onPageChanged: onPageChange)),
                              ]),
                        ),
                        Container(
                          width: SizeConfig.widthMultiplier! * 100,
                          height: SizeConfig.heightMultiplier! * 8,
                          color: Color(0Xffebebeb),
                          child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children:
                                  indicators(imgList.length, this._current)),
                        ),
                        Expanded(
                          child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(25),
                                    topRight: Radius.circular(25)),
                                color: Colors.white,
                              ),
                              height: SizeConfig.heightMultiplier! * 48,
                              child: LayoutBuilder(
                                builder: (BuildContext context,
                                    BoxConstraints viewportConstraints) {
                                  return SingleChildScrollView(
                                    child: ConstrainedBox(
                                      constraints: BoxConstraints(
                                          minHeight:
                                              viewportConstraints.maxHeight),
                                      child: Column(children: [
                                        ItemD(
                                          Machineries: oneItem,
                                        ),
                                      ]),
                                    ),
                                  );
                                },
                              )),
                        )
                      ],
                    )
                  : Column(
                      mainAxisAlignment: MainAxisAlignment
                          .center, //Center Column contents vertically,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                          Center(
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
                          ))
                        ]),
            )));
  }
}
