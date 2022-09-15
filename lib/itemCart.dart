import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:mse/API/cartItemApi.dart';
import 'package:mse/API/getPictureItemCartApi.dart';
import 'package:mse/API/storValiableQuantity.dart';
import 'package:mse/MSG/errorMsg.dart';
import 'package:mse/applocal.dart';
import 'package:mse/cart.dart';
import 'package:mse/classe/cartItemClass.dart';
import 'package:mse/config.dart';
import 'package:mse/main.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:io';
import 'package:intl/intl.dart' as intl;

TextEditingController _textFieldController = TextEditingController();

class ItemCart extends StatefulWidget {
  final Function callbackFunction;
  double total;
  ItemCart({
    Key? key,
    required this.callbackFunction,
    required this.total,
  }) : super(key: key);

  @override
  _ItemCartState createState() => _ItemCartState();
}

class _ItemCartState extends State<ItemCart> {
  TextEditingController PromoCode = new TextEditingController();
  List<TextEditingController> _controllers = [];
  String promotion = "";
  var index1 = 1;

  var index = 1;
  //============error msg
  bool _absorbing = false;

  final formatter = intl.NumberFormat.decimalPattern();

  bool _isdelete = false;

  // _ItemCartState(Function callbackFunction, double total);
  var lang;
  List<CartItemClass> MyCart = [];
  List<String> picturPath = [];
  bool loaded = false;
  var token;
  void _fetchData(BuildContext context, CartItemClass MyCartItem, String type,
      int addItem) async {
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

    if (type == '1') {
      CartItemAPI cartAPI = new CartItemAPI(token: token!);
      cartAPI.fetchCart().then((value) {
        setState(() {
          MyCart = value;
          widget.total = 0;
          for (int i = 0; i < value.length; i++) {
            //   getImage = new GetPictureItemCartAPI(id: MyCart[i].item_id);
            setState(() {
              widget.total = widget.total +
                  ((double.parse(MyCart[i].price) *
                          double.parse(MyCart[i].item_qty)) -
                      ((double.parse(MyCart[i].price) *
                              double.parse(MyCart[i].item_qty) *
                              double.parse(MyCart[i].percentage)) /
                          100));
              //  getImageItem(value[i], i);
            });
          }
          widget.callbackFunction(widget.total, MyCart.length);
        });
      });
    }
    if (type == '2') {
      final response = await http
          .post(
              Uri.parse(
                  'http://mse.mahgoubsons.com/api/update/store_basket/${MyCartItem.id}'),
              // Send authorization headers to the backend.
              headers: {
                "TRONGATETOKEN": token,
              },
              body: json.encode({
                "item_qty": (int.parse(MyCartItem.item_qty) - 1).toString()
              }))
          .then((http.Response e) {
        if (e.statusCode == 200) {
          print("response.body in login ${e.body}");
          setState(() {
            CartItemAPI cartAPI = new CartItemAPI(token: token!);
            cartAPI.fetchCart().then((value) {
              setState(() {
                MyCart = value;
                widget.total = 0;
                for (int i = 0; i < value.length; i++) {
                  print("MyCart[i].percentage ${MyCart[i].percentage}");
                  widget.total = widget.total +
                      ((double.parse(MyCart[i].price) *
                              double.parse(MyCart[i].item_qty)) -
                          ((double.parse(MyCart[i].price) *
                                  double.parse(MyCart[i].item_qty) *
                                  double.parse(MyCart[i].percentage)) /
                              100));
                }
                widget.callbackFunction(widget.total, MyCart.length);
              });
            });

            ///   widget.callbackFunction(
            //    widget.total - double.parse(MyCartItem.price), MyCart.length);
          });
        } else {
          Fluttertoast.showToast(
              msg: lang == 'en' ? "Cancle" : "لم تنجح عملية الحذف ",
              toastLength: Toast.LENGTH_SHORT,
              gravity: ToastGravity.CENTER,
              timeInSecForIosWeb: 1,
              backgroundColor: Colors.red,
              textColor: Colors.white,
              fontSize: 16.0);
        }
        /*  index = index - 1;
                                                    widget.total = widget
                                                            .total -
                                                        double.parse(
                                                            MyCart[i].price);*/
      });
    }
    if (type == "3") {
      final response = await http
          .post(
              Uri.parse(
                  'http://mse.mahgoubsons.com/api/update/store_basket/${MyCartItem.id}'),
              // Send authorization headers to the backend.
              headers: {
                "TRONGATETOKEN": token,
              },
              body: json.encode({
                "item_qty": (int.parse(MyCartItem.item_qty) + 1).toString(),
              }))
          .then((http.Response e) {
        if (e.statusCode == 200) {
          print("response.body in login ${e.body}");
          setState(() {
            CartItemAPI cartAPI = new CartItemAPI(token: token!);
            cartAPI.fetchCart().then((value) {
              setState(() {
                MyCart = value;
                widget.total = 0;
                for (int i = 0; i < value.length; i++) {
                  print("MyCart[i].percentage ${MyCart[i].percentage}");
                  widget.total = widget.total +
                      ((double.parse(MyCart[i].price) *
                              double.parse(MyCart[i].item_qty)) -
                          ((double.parse(MyCart[i].price) *
                                  double.parse(MyCart[i].item_qty) *
                                  double.parse(MyCart[i].percentage)) /
                              100));
                }
                widget.callbackFunction(widget.total, MyCart.length);
              });
            });

            // widget.callbackFunction(
            //    widget.total + double.parse(MyCartItem.price), MyCart.length);
          });
        } else {
          setState(() {
            // _absorbing = true;
            type = '5';
          });
        }
        /*  index = index - 1;
                                                    widget.total = widget
                                                            .total -
                                                        double.parse(
                                                            MyCart[i].price);*/
      });
    }
    if (type == "4") {
      StorValiableQuntity valiable_Quntity =
          StorValiableQuntity(MyCartItem.item_id);
      var currentQuantity;
      valiable_Quntity
          .fetchStoreQuntity(MyCartItem.item_id)
          .then((value) async {
        setState(() {
          currentQuantity = value;
          print(
              " currentQuantity ${currentQuantity} itemCart.item_qty ${MyCartItem.item_qty}");
        });
        if (int.parse(currentQuantity) - int.parse(_textFieldController.text) >
            0) {
          final response = await http
              .post(
                  Uri.parse(
                      'http://mse.mahgoubsons.com/api/update/store_basket/${MyCartItem.id}'),
                  // Send authorization headers to the backend.
                  headers: {
                    "TRONGATETOKEN": token,
                  },
                  body: json.encode({"item_qty": (addItem).toString()}))
              .then((http.Response e) {
            if (e.statusCode == 200) {
              print("response.body in login ${e.body}");
              setState(() {
                CartItemAPI cartAPI = new CartItemAPI(token: token!);
                cartAPI.fetchCart().then((value) {
                  setState(() {
                    MyCart = value;
                    widget.total = 0;
                    for (int i = 0; i < value.length; i++) {
                      //   getImage = new GetPictureItemCartAPI(id: MyCart[i].item_id);
                      setState(() {
                        widget.total = widget.total +
                            ((double.parse(MyCart[i].price) *
                                    double.parse(MyCart[i].item_qty)) -
                                ((double.parse(MyCart[i].price) *
                                        double.parse(MyCart[i].item_qty) *
                                        double.parse(MyCart[i].percentage)) /
                                    100));

                        //  getImageItem(value[i], i);
                      });
                    }
                    widget.callbackFunction(widget.total, MyCart.length);
                  });
                });
              });
            } else {
              Navigator.of(context).pop();
              Navigator.of(context).pop();
              setState(() {
                // _absorbing = true;
                type = '5';
              });
            }
          });
        } else {
          setState(() {
            //  _absorbing = true;
            type = '5';
          });
        }
      });
    }
    await Future.delayed(const Duration(seconds: 3)).then((value) {
      if (type == '1') {
        Fluttertoast.showToast(
            msg: lang == 'en'
                ? "The item is deleted from cart"
                : "تم الحذف من العربة",
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.CENTER,
            timeInSecForIosWeb: 1,
            backgroundColor: Colors.red,
            textColor: Colors.white,
            fontSize: 16.0);
      }
      if (type == '2') {
        Fluttertoast.showToast(
            msg: "- 1 remove",
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.CENTER,
            timeInSecForIosWeb: 1,
            backgroundColor: Colors.red,
            textColor: Colors.white,
            fontSize: 16.0);
      }
      if (type == '3') {
        Fluttertoast.showToast(
            msg: "+ 1 added",
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.CENTER,
            timeInSecForIosWeb: 1,
            backgroundColor: Colors.red,
            textColor: Colors.white,
            fontSize: 16.0);
      }
      if (type == '4') {
        Navigator.of(context).pop();
        Fluttertoast.showToast(
            msg: "+ ${_textFieldController.text} added",
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.CENTER,
            timeInSecForIosWeb: 1,
            backgroundColor: Colors.red,
            textColor: Colors.white,
            fontSize: 16.0);
      }
      if (type == '5') {
        Navigator.of(context).pop();
        Navigator.of(context).pop();
        //Navigator.of(context).pop();
        Fluttertoast.showToast(
            msg:
                lang == 'en' ? "you can't add more" : "لا يمكنك زيادة الطلبية ",
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.CENTER,
            timeInSecForIosWeb: 1,
            backgroundColor: Colors.red,
            textColor: Colors.white,
            fontSize: 16.0);
      }
    });

    // Close the dialog programmatically
    if (type != '5') Navigator.of(context).pop();
  }

  bool loadedpage = false;
  bool promoCodeFlag = false;
  @override
  void initState() {
    setState(() {
      lang = mySharedPreferences!.getString('lang');
      token = mySharedPreferences!.getString('token');
      CartItemAPI cartAPI = new CartItemAPI(token: token!);
      cartAPI.fetchCart().then((value) {
        setState(() {
          MyCart = value;
          print("value ${MyCart.length}");
          int i = 0;
          for (i = 0; i < value.length; i++) {
            //   getImage = new GetPictureItemCartAPI(id: MyCart[i].item_id);
            setState(() {
              print("value[i].percentage ${value[i].percentage}");
              widget.total = widget.total +
                  ((double.parse(value[i].price) *
                          double.parse(value[i].item_qty)) -
                      ((double.parse(value[i].price) *
                              double.parse(value[i].item_qty) *
                              double.parse(value[i].percentage)) /
                          100));

              //  getImageItem(value[i], i);

              widget.callbackFunction(widget.total, MyCart.length);
            });
          }
        });
      });
      loadedpage = true;
    });
    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    picturPath.clear();
    super.dispose();
  }

  Widget build(BuildContext context) {
    return SingleChildScrollView(
        child: AbsorbPointer(
            absorbing: _absorbing,
            child: Column(children: [
              loadedpage
                  ? GridView.builder(
                      scrollDirection: Axis.vertical,
                      shrinkWrap: true,
                      physics: ScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 1,
                        mainAxisExtent: SizeConfig.heightMultiplier! * 35,
                      ),
                      itemCount: MyCart.length,
                      itemBuilder: (BuildContext ctx, i) {
                        _controllers.add(new TextEditingController());
                        return Container(
                            // color: Colors.red,
                            margin: EdgeInsets.only(
                                top: SizeConfig.heightMultiplier! * 2,
                                left: SizeConfig.widthMultiplier! * 2.5,
                                right: SizeConfig.widthMultiplier! * 2.5),
                            height: SizeConfig.heightMultiplier! * 25,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: Color(0xffe2e2e2),
                              ),
                            ),
                            child: Column(
                                mainAxisAlignment: MainAxisAlignment
                                    .start, //Center Row contents horizontally,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment
                                        .center, //Center Row contents horizontally,
                                    crossAxisAlignment: CrossAxisAlignment
                                        .center, //Center Row contents vertically,
                                    children: [
                                      Container(
                                        // color: Colors.red,
                                        margin: EdgeInsets.only(
                                            top: SizeConfig.heightMultiplier! *
                                                3,
                                            left:
                                                SizeConfig.widthMultiplier! * 3,
                                            right: SizeConfig.widthMultiplier! *
                                                1.5,
                                            bottom:
                                                SizeConfig.heightMultiplier! *
                                                    2),
                                        // color: Colors.red,
                                        width: SizeConfig.widthMultiplier! * 30,
                                        height:
                                            SizeConfig.heightMultiplier! * 20,
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment
                                              .center, //Center Row contents horizontally,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Align(
                                              alignment: lang == 'en'
                                                  ? Alignment.centerLeft
                                                  : Alignment.centerRight,
                                              child: Text(
                                                lang == 'en'
                                                    ? MyCart[i]
                                                        .item_name_english
                                                    : MyCart[i]
                                                                .item_name_arabic
                                                                .length >
                                                            0
                                                        ? MyCart[i]
                                                            .item_name_arabic
                                                        : MyCart[i]
                                                            .item_name_english,
                                                style: TextStyle(
                                                    color: Colors.red,
                                                    fontSize: SizeConfig
                                                            .textMultiplier! *
                                                        1.8,
                                                    fontWeight:
                                                        FontWeight.bold),
                                              ),
                                            ),
                                            SizedBox(
                                              height:
                                                  SizeConfig.heightMultiplier,
                                            ),
                                            Align(
                                              alignment: lang == 'en'
                                                  ? Alignment.centerLeft
                                                  : Alignment.centerRight,
                                              child: Text(
                                                MyCart[i].item_code,
                                                style: TextStyle(
                                                    color: Colors.black,
                                                    fontSize: SizeConfig
                                                            .textMultiplier! *
                                                        1.6,
                                                    fontWeight:
                                                        FontWeight.normal),
                                              ),
                                            ),
                                            SizedBox(
                                              height:
                                                  SizeConfig.heightMultiplier,
                                            ),
                                            Align(
                                              alignment: lang == 'en'
                                                  ? Alignment.centerLeft
                                                  : Alignment.centerRight,
                                              //  alignment: Alignment.center,
                                              child: Text(
                                                "${formatter.format(double.parse(MyCart[i].price) * double.parse(MyCart[i].item_qty))} SDG",
                                                style: TextStyle(
                                                    color: MyCart[
                                                                    i]
                                                                .promo_code_id !=
                                                            null
                                                        ? Colors.red
                                                        : Colors.black,
                                                    fontSize: SizeConfig
                                                            .textMultiplier! *
                                                        1.8,
                                                    fontWeight: FontWeight.bold,
                                                    decoration: MyCart[
                                                                    i]
                                                                .promo_code_id !=
                                                            null
                                                        ? TextDecoration
                                                            .lineThrough
                                                        : TextDecoration.none),
                                              ),
                                            ),
                                            SizedBox(
                                                height: SizeConfig
                                                        .heightMultiplier! *
                                                    2),
                                            if (MyCart[i].promo_code_id != null)
                                              Align(
                                                alignment: lang == 'en'
                                                    ? Alignment.centerLeft
                                                    : Alignment.centerRight,
                                                //  alignment: Alignment.center,
                                                child: Text(
                                                  "${formatter.format((double.parse(MyCart[i].price) * double.parse(MyCart[i].item_qty)) - ((double.parse(MyCart[i].price) * double.parse(MyCart[i].item_qty) * double.parse(MyCart[i].percentage)) / 100))} SDG",
                                                  style: TextStyle(
                                                    color: Colors.green,
                                                    fontSize: SizeConfig
                                                            .textMultiplier! *
                                                        1.8,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              ),
                                          ],
                                        ),
                                      ),
                                      Container(
                                          // color: Colors.red,
                                          margin: EdgeInsets.only(
                                              top:
                                                  SizeConfig.heightMultiplier! *
                                                      3,
                                              left:
                                                  SizeConfig.widthMultiplier! *
                                                      3,
                                              right:
                                                  SizeConfig.widthMultiplier! *
                                                      1.5,
                                              bottom:
                                                  SizeConfig.heightMultiplier! *
                                                      2),
                                          // color: Colors.red,
                                          width:
                                              SizeConfig.widthMultiplier! * 48,
                                          height:
                                              SizeConfig.heightMultiplier! * 20,
                                          child: Column(
                                              mainAxisAlignment: MainAxisAlignment
                                                  .center, //Center Row contents horizontally,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: [
                                                Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center, //Center Row contents horizontally,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .center, //Center Row contents vertically,
                                                    children: [
                                                      InkWell(
                                                        child: Container(
                                                          alignment: Alignment
                                                              .centerLeft,
                                                          width: SizeConfig
                                                                  .widthMultiplier! *
                                                              15,
                                                          height: SizeConfig
                                                                  .heightMultiplier! *
                                                              8,
                                                          decoration:
                                                              BoxDecoration(
                                                            color: Color(
                                                                0xffE2E2E2),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        8),
                                                          ),
                                                          child: Align(
                                                            alignment: Alignment
                                                                .center,
                                                            child: Text(
                                                              "-",
                                                              style: TextStyle(
                                                                  color: Colors
                                                                      .black,
                                                                  fontSize:
                                                                      SizeConfig
                                                                              .textMultiplier! *
                                                                          3,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .normal),
                                                            ),
                                                          ),
                                                        ),
                                                        onTap: () async {
                                                          print(
                                                              'am here MyCart[i].item_qty ${MyCart[i].item_qty}');
                                                          if (MyCart[i]
                                                                  .item_qty ==
                                                              '1') {
                                                            await _delete(
                                                                    context,
                                                                    MyCart[i]
                                                                        .id)
                                                                .whenComplete(
                                                                    () {
                                                              if (yesDelete) {
                                                                _fetchData(
                                                                    context,
                                                                    MyCart[i],
                                                                    "1",
                                                                    1);
                                                              }
                                                            });
                                                          } else {
                                                            _fetchData(
                                                                context,
                                                                MyCart[i],
                                                                "2",
                                                                1);
                                                          }
                                                          //   print("total ${total}");
                                                        },
                                                      ),
                                                      InkWell(
                                                        child: Container(
                                                          alignment: Alignment
                                                              .centerLeft,
                                                          width: SizeConfig
                                                                  .widthMultiplier! *
                                                              18,
                                                          height: SizeConfig
                                                                  .heightMultiplier! *
                                                              8,
                                                          decoration:
                                                              BoxDecoration(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        8),
                                                          ),
                                                          child: Align(
                                                            alignment: Alignment
                                                                .center,
                                                            child: Text(
                                                              "${MyCart[i].item_qty}",
                                                              style: TextStyle(
                                                                  color: Colors
                                                                      .black,
                                                                  fontSize:
                                                                      SizeConfig
                                                                              .textMultiplier! *
                                                                          2.5,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .normal),
                                                            ),
                                                          ),
                                                        ),
                                                        onTap: () {
                                                          EnterNmber(context,
                                                              MyCart[i]);
                                                          print("am here ");
                                                        },
                                                      ),
                                                      InkWell(
                                                          child: Container(
                                                            alignment: Alignment
                                                                .centerLeft,
                                                            width: SizeConfig
                                                                    .widthMultiplier! *
                                                                15,
                                                            height: SizeConfig
                                                                    .heightMultiplier! *
                                                                8,
                                                            decoration:
                                                                BoxDecoration(
                                                              color: Color(
                                                                  0xffE2E2E2),
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          10),
                                                            ),
                                                            child: Align(
                                                              alignment:
                                                                  Alignment
                                                                      .center,
                                                              child: Text(
                                                                "+",
                                                                style: TextStyle(
                                                                    color: Colors
                                                                        .black,
                                                                    fontSize:
                                                                        SizeConfig.textMultiplier! *
                                                                            3,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .normal),
                                                              ),
                                                            ),
                                                          ),
                                                          onTap: () async {
                                                            //  MyCart[i].item_id
                                                            StorValiableQuntity
                                                                valiable_Quntity =
                                                                StorValiableQuntity(
                                                                    MyCart[i]
                                                                        .item_id);
                                                            var currentQuantity;
                                                            valiable_Quntity
                                                                .fetchStoreQuntity(
                                                                    MyCart[i]
                                                                        .item_id)
                                                                .then(
                                                                    (value) async {
                                                              setState(() {
                                                                currentQuantity =
                                                                    value;
                                                              });
                                                              if (int.parse(
                                                                          currentQuantity) -
                                                                      int.parse(
                                                                          MyCart[i]
                                                                              .item_qty) >
                                                                  0) {
                                                                _fetchData(
                                                                    context,
                                                                    MyCart[i],
                                                                    "3",
                                                                    1);
                                                              } else {
                                                                setState(() {
                                                                  _absorbing =
                                                                      true;
                                                                });
                                                                ErroMsg(context).snackBarWithCallback(
                                                                    lang == 'en'
                                                                        ? "you cant add more"
                                                                        : "لا يمكنك زيادة الطلبية ",
                                                                    () {
                                                                  setState(() {
                                                                    _absorbing =
                                                                        false;
                                                                  });
                                                                });
                                                              }
                                                            });
                                                          }),
                                                    ]),
                                                SizedBox(
                                                  height: SizeConfig
                                                      .heightMultiplier,
                                                ),
                                                Row(
                                                  children: [
                                                    Expanded(
                                                      child: Container(
                                                        //  width: SizeConfig
                                                        // .widthMultiplier! *
                                                        //    100,
                                                        height: SizeConfig
                                                                .heightMultiplier! *
                                                            5,
                                                        padding:
                                                            EdgeInsets.only(
                                                          //top: SizeConfig.heightMultiplier! * 1.5,
                                                          left: SizeConfig
                                                                  .widthMultiplier! *
                                                              4,
                                                          right: SizeConfig
                                                                  .widthMultiplier! *
                                                              4,
                                                        ),
                                                        decoration: BoxDecoration(
                                                            color: Colors.white,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        10),
                                                            border: Border.all(
                                                                color: Colors
                                                                    .red)),
                                                        child: TextFormField(
                                                          //  key: fieldKey,
                                                          controller: _controllers[
                                                              i]
                                                            ..text = MyCart[i]
                                                                        .percentage ==
                                                                    '0'
                                                                ? ""
                                                                : MyCart[i]
                                                                    .percentage,
                                                          readOnly: MyCart[i]
                                                                      .promo_code_id ==
                                                                  null
                                                              ? false
                                                              : true,
                                                          onChanged: (text) {
                                                            //    print('First text field: $text');
                                                          },
                                                          onTap: () {},
                                                          textAlignVertical:
                                                              TextAlignVertical
                                                                  .center,
                                                          textAlign: lang ==
                                                                  'ar'
                                                              ? TextAlign.right
                                                              : TextAlign.left,
                                                          style: TextStyle(
                                                            color: Color(
                                                                0xffBFBFC0),
                                                            fontSize: SizeConfig
                                                                    .textMultiplier! *
                                                                2,
                                                          ),
                                                          decoration:
                                                              InputDecoration(
                                                            contentPadding:
                                                                EdgeInsets.only(
                                                                    bottom: 15),
                                                            suffixIcon:
                                                                IconButton(
                                                              //  padding: const EdgeInsets.only(bottom: 30),
                                                              icon: Icon(
                                                                  MyCart[i].promo_code_id !=
                                                                          null
                                                                      ? Icons
                                                                          .confirmation_num
                                                                      : Icons
                                                                          .add_sharp,
                                                                  color: Colors
                                                                      .red,
                                                                  size: SizeConfig
                                                                          .imageSizeMultiplier! *
                                                                      5),
                                                              onPressed:
                                                                  () async {
                                                                print(
                                                                    "promo_code${_controllers[i].text}product_code ${MyCart[i].item_code}");
                                                                if (_controllers[
                                                                        i]
                                                                    .text
                                                                    .isNotEmpty) {
                                                                  promotion =
                                                                      _controllers[
                                                                              i]
                                                                          .text;
                                                                  print(
                                                                      "promo_code${_controllers[i].text}product_code ${MyCart[i].item_code}");
                                                                  final response = await http.post(
                                                                      Uri.parse(
                                                                          'http://mse.mahgoubsons.com/promotions/chcek_promotion_api'),
                                                                      headers: {
                                                                        "TRONGATETOKEN":
                                                                            token!,
                                                                      },
                                                                      body: json
                                                                          .encode({
                                                                        "promo_code":
                                                                            _controllers[i].text,
                                                                        "product_code":
                                                                            MyCart[i].item_code
                                                                      }));

                                                                  print(
                                                                      "response ${response.statusCode} body ${json.decode(response.body)}");
                                                                  if (json
                                                                          .decode(
                                                                              response.body)['status']
                                                                          .toString() ==
                                                                      'true') {
                                                                    setState(
                                                                        () {
                                                                      _controllers[
                                                                              i]
                                                                          .text = json
                                                                              .decode(response.body)[
                                                                          'percentage'];
                                                                      promoCodeFlag =
                                                                          true;
                                                                    });
                                                                    print(
                                                                        "promo_code: ${promotion}");
                                                                    final responseCode =
                                                                        await http
                                                                            .post(
                                                                                Uri.parse(
                                                                                    'http://mse.mahgoubsons.com/api/update/store_basket/${MyCart[i].id}'),
                                                                                // Send authorization headers to the backend.
                                                                                headers: {
                                                                                  "TRONGATETOKEN": token,
                                                                                },
                                                                                body: json.encode({
                                                                                  "promo_code": promotion,
                                                                                  "item_qty": MyCart[i].item_qty
                                                                                }))
                                                                            .then((http.Response
                                                                                e) {
                                                                      /*  Fluttertoast.showToast(
                                                                          msg:
                                                                              "http.Response e ${e.statusCode} body ${e.body} my Cart is ${MyCart[i].id} promocode id ${MyCart[i].promo_code_id}",
                                                                          toastLength: Toast
                                                                              .LENGTH_SHORT,
                                                                          gravity: ToastGravity
                                                                              .CENTER,
                                                                          timeInSecForIosWeb:
                                                                              1,
                                                                          backgroundColor: Colors
                                                                              .red,
                                                                          textColor: Colors
                                                                              .white,
                                                                          fontSize:
                                                                              16.0);*/
                                                                      print(
                                                                          "http.Response e ${e.statusCode} body ${e.body} my Cart is ${MyCart[i].id} promocode id ${MyCart[i].promo_code_id}");
                                                                      if (e.statusCode ==
                                                                          200) {
                                                                        setState(
                                                                            () {
                                                                          CartItemAPI
                                                                              cartAPI =
                                                                              new CartItemAPI(token: token!);
                                                                          cartAPI
                                                                              .fetchCart()
                                                                              .then((value) async {
                                                                            setState(() {
                                                                              MyCart = value;

                                                                              print("My cart value ${MyCart.length} percentage ${MyCart[i].percentage} ${MyCart[i].promo_code_id}");
                                                                              widget.total = 0;

                                                                              for (int j = 0; j < value.length; j++) {
                                                                                //   getImage = new GetPictureItemCartAPI(id: MyCart[i].item_id);
                                                                                setState(() {
                                                                                  print("value[i].percentage ${value[j].percentage}");
                                                                                  widget.total = widget.total + ((double.parse(value[j].price) * double.parse(value[j].item_qty)) - ((double.parse(value[j].price) * double.parse(value[j].item_qty) * double.parse(value[j].percentage)) / 100));

                                                                                  //  getImageItem(value[i], i);

                                                                                  widget.callbackFunction(widget.total, MyCart.length);
                                                                                });
                                                                              }
                                                                            });
                                                                          });
                                                                        });
                                                                        /*  showDialog(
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
                                                                              });*/

                                                                        /*  cartAPI =
                                                                              new CartItemAPI(token: token!);
                                                                          cartAPI
                                                                              .fetchCart()
                                                                              .then((value) async {
                                                                            setState(() {
                                                                              MyCart = value;

                                                                              print("My cart value ${MyCart.length} percentage ${value[i].percentage}");
                                                                              widget.total = 0;
                                                                            });
                                                                            await Future.delayed(const Duration(seconds: 3)).then((values) {
                                                                              for (int i = 0; i < MyCart.length; i++) {
                                                                                //   getImage = new GetPictureItemCartAPI(id: MyCart[i].item_id);
                                                                                setState(() {
                                                                                  print("value[i].percentage ${value[i].percentage}");
                                                                                  /*  if (value[i].percentage == '0') {
                                                                                    widget.total = widget.total + (double.parse(value[i].price) * double.parse(value[i].item_qty));
                                                                                  } else {
                                                                                    widget.total = widget.total + (double.parse(value[i].price) * double.parse(value[i].item_qty)) - ((double.parse(value[i].price) * double.parse(value[i].item_qty)) * (double.parse(value[i].percentage))) / 100;
                                                                                  }*/

                                                                                  //  getImageItem(value[i], i);
                                                                                });
                                                                              }
                                                                              widget.callbackFunction(widget.total, MyCart.length);
                                                                            });
                                                                          });
                                                                        });*/
                                                                      } else {
                                                                        Fluttertoast.showToast(
                                                                            msg: lang == 'en'
                                                                                ? "the promo code is not right"
                                                                                : "ارجوا مراجعة كود الخصم",
                                                                            toastLength: Toast
                                                                                .LENGTH_SHORT,
                                                                            gravity: ToastGravity
                                                                                .CENTER,
                                                                            timeInSecForIosWeb:
                                                                                1,
                                                                            backgroundColor:
                                                                                Colors.red,
                                                                            textColor: Colors.white,
                                                                            fontSize: 16.0);
                                                                      }
                                                                    });
                                                                  } else {
                                                                    print(
                                                                        "response http://mse.mahgoubsons.com/promotions/chcek_promotion_api is response ${response.statusCode} body ${json.decode(response.body)}");
                                                                    /* Fluttertoast.showToast(
                                                                        msg:
                                                                            "response http://mse.mahgoubsons.com/promotions/chcek_promotion_api is response ${response.statusCode} body ${json.decode(response.body)}",
                                                                        toastLength:
                                                                            Toast
                                                                                .LENGTH_SHORT,
                                                                        gravity:
                                                                            ToastGravity
                                                                                .CENTER,
                                                                        timeInSecForIosWeb:
                                                                            1,
                                                                        backgroundColor:
                                                                            Colors
                                                                                .red,
                                                                        textColor:
                                                                            Colors
                                                                                .white,
                                                                        fontSize:
                                                                            16.0);*/
                                                                    setState(
                                                                        () {
                                                                      PromoCode
                                                                          .clear();
                                                                    });
                                                                  }
                                                                }
                                                              },
                                                            ),
                                                            hintStyle: TextStyle(
                                                                color:
                                                                    Colors.red,
                                                                fontSize: SizeConfig
                                                                        .textMultiplier! *
                                                                    1.5,
                                                                fontFamily:
                                                                    "Arial"),
                                                            hintText: lang ==
                                                                    'en'
                                                                ? "Pomo Code"
                                                                : "كوبون الخصم",
                                                            border: InputBorder
                                                                .none,
                                                          ),
                                                        ),
                                                      ),
                                                    )
                                                  ],
                                                )
                                              ])),
                                    ],
                                  ),
                                  Expanded(
                                      child: InkWell(
                                    child: Container(
                                        height: 20,
                                        margin: EdgeInsets.all(2),
                                        decoration: BoxDecoration(
                                          color: Color(0xffE2e2e2),
                                          borderRadius: BorderRadius.all(
                                            Radius.circular(8),
                                          ),
                                        ),
                                        child: Row(
                                            mainAxisAlignment: MainAxisAlignment
                                                .center, //Center Row contents horizontally,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Container(
                                                //color: Colors.amber,
                                                alignment:
                                                    Alignment.centerRight,
                                                child: IconButton(
                                                  padding: EdgeInsets.zero,
                                                  icon: Icon(
                                                      Icons.delete_outline,
                                                      color: Color(0xff707070),
                                                      size: SizeConfig
                                                              .imageSizeMultiplier! *
                                                          8),
                                                  onPressed: () async {
                                                    await _delete(context,
                                                            MyCart[i].id)
                                                        .whenComplete(() {
                                                      if (yesDelete) {
                                                        _fetchData(context,
                                                            MyCart[i], "1", 1);
                                                      }
                                                    });
                                                  },
                                                ),
                                              ),
                                              Container(
                                                padding: EdgeInsets.zero,
                                                alignment: Alignment.centerLeft,
                                                child: Text(
                                                  getLang(context, "Remove"),
                                                  style: TextStyle(
                                                      color: Color(0xff606061),
                                                      fontSize: SizeConfig
                                                              .textMultiplier! *
                                                          2.5,
                                                      fontWeight:
                                                          FontWeight.normal),
                                                ),
                                              )
                                            ])),
                                    onTap: () async {
                                      await _delete(context, MyCart[i].id)
                                          .whenComplete(() {
                                        if (yesDelete) {
                                          _fetchData(
                                              context, MyCart[i], "1", 1);
                                        }
                                      });
                                    },
                                  )),
                                ]));
                      })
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
                    ))
            ])));
  }

  bool yesDelete = false;
  Future<bool> _delete(BuildContext context, String id) async {
    await showDialog(
        context: context,
        builder: (BuildContext ctx) {
          return AlertDialog(
            title: Text('delete item'),
            content: Text('Do you want to delete this item from the cart?'),
            actions: [
              // The "Yes" button
              TextButton(
                  onPressed: () async {
                    setState(() {
                      yesDelete = true;
                    });
                    //api/delete/store_basket/{id}
                    final response = await http.delete(
                      Uri.parse(
                          'http://mse.mahgoubsons.com/api/delete/store_basket/${id}'),
                      headers: {
                        "TRONGATETOKEN": token,
                      },
                    );
                    if (response.statusCode == 200) {
                    } else {
                      // If the server did not return a 200 OK response,
                      // then throw an exception.

                    }

                    // Close the dialog
                    Navigator.of(context).pop();
                  },
                  child: Text('Yes')),
              TextButton(
                  onPressed: () {
                    setState(() {
                      yesDelete = false;
                    });
                    Navigator.of(context).pop();
                  },
                  child: Text('No'))
            ],
          );
        });
    return _isdelete;
  }

  Future<void> EnterNmber(BuildContext context, CartItemClass itemCart) async {
    _textFieldController.text = itemCart.item_qty;

    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          content: SingleChildScrollView(
            child: Container(
                width: SizeConfig.widthMultiplier! * 50,
                height: SizeConfig.heightMultiplier! * 15,
                decoration: new BoxDecoration(
                  //  shape: BoxShape.rectangle,
                  color: const Color(0xFFFFFF),
                  borderRadius: new BorderRadius.all(Radius.circular(50.0)),
                ),
                child: Column(children: [
                  TextFormField(
                    keyboardType: TextInputType.number,
                    inputFormatters: <TextInputFormatter>[
                      // LengthLimitingTextInputFormatter(12),
                      FilteringTextInputFormatter.digitsOnly
                    ],
                    controller: _textFieldController,
                    decoration: new InputDecoration(
                      labelText: "Number of item to add",
                      hintText: "1",
                    ),
                    // keyboardType: TextInputType.number,
                  ),
                ])),
          ),
          title: Text('Request more item',
              style: TextStyle(
                  fontFamily: "Arial",
                  fontSize: SizeConfig.textMultiplier! * 2.5,
                  color: Colors.grey)),
          actions: <Widget>[
            InkWell(
              child: Container(
                height: SizeConfig.heightMultiplier! * 5,
                width: SizeConfig.widthMultiplier! * 100,
                decoration: BoxDecoration(
                  color: Color(0xffEA2127),
                  borderRadius: BorderRadius.circular(40),
                ),
                child: Center(
                  child: Text(
                    "${getLang(context, "Confirm")}",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: SizeConfig.textMultiplier! * 2,
                        fontWeight: FontWeight.normal,
                        fontFamily: 'Arial'),
                  ),
                ),
              ),
              onTap: () {
                if (_textFieldController.text.isNotEmpty) {
                  // Navigator.of(context).pop();
                  _fetchData(context, itemCart, "4",
                      int.parse(_textFieldController.text));
                }
              }, //BoxDecoration
            ),
            SizedBox(
              height: SizeConfig.heightMultiplier! * 1.5,
            ),
            InkWell(
              child: Container(
                height: SizeConfig.heightMultiplier! * 5,
                width: SizeConfig.widthMultiplier! * 100,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(40),
                  border: Border.all(
                    color: Color(0xffEA2127),
                  ),
                ),
                child: Center(
                  child: Text(
                    "${getLang(context, "Cancle")}",
                    style: TextStyle(
                        color: Colors.red,
                        fontSize: SizeConfig.textMultiplier! * 2,
                        fontWeight: FontWeight.normal,
                        fontFamily: 'Arial'),
                  ),
                ),
              ),
              onTap: () {
                setState(() {
                  //cancleFlag=true;
                });
                Navigator.of(context).pop();
              }, //BoxDecoration
            ),
          ],
        );
      },
    );
  }
}
