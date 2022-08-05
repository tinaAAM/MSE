import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:mse/API/searchCartWithId.dart';
import 'package:mse/MSG/errorMsg.dart';
import 'package:mse/applocal.dart';
import 'package:mse/classe/storItem.dart';
import 'package:mse/config.dart';
import 'package:mse/itemDetails.dart';
import 'package:mse/main.dart';
import 'package:intl/intl.dart' as intl;
import 'package:http/http.dart' as http;
import 'dart:convert';

class OfferGrid extends StatefulWidget {
  List<StoreItem> item;
  Function callbackFunction;
  String totalCart;
  OfferGrid(
      {Key? key,
      required this.item,
      required this.callbackFunction,
      required this.totalCart})
      : super(key: key);

  @override
  State<OfferGrid> createState() => _OfferGridState();
}

class _OfferGridState extends State<OfferGrid> {
  final formatter = intl.NumberFormat.decimalPattern();
  String? lang;
  var token;
  int cartCountValue = 0;
  //============error msg
  bool _absorbing = false;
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
            //  _absorbing = false;
          });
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
    await Future.delayed(const Duration(seconds: 2)).then((value) {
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
    setState(() {
      lang = mySharedPreferences!.getString('lang');
      token = mySharedPreferences!.getString('token');
      cartCountValue = mySharedPreferences!.getInt('cartCount')!;
    });
  }

  Widget build(BuildContext context) {
    return SingleChildScrollView(
        child: Column(children: [
      GridView.builder(
          scrollDirection: Axis.vertical,
          shrinkWrap: true,
          physics: ScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisExtent: SizeConfig.heightMultiplier! * 50,
          ),
          itemCount: widget.item.length,
          itemBuilder: (BuildContext ctx, index) {
            return Container(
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
                child: SingleChildScrollView(
                    child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                      Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            color: Colors.white,
                          ),
                          margin: EdgeInsets.only(
                              top: SizeConfig.heightMultiplier! - 2.5,
                              left: SizeConfig.widthMultiplier!,
                              right: SizeConfig.widthMultiplier!,
                              bottom: SizeConfig.heightMultiplier! * 2),
                          padding: EdgeInsets.only(
                              top: SizeConfig.heightMultiplier! * 2,
                              left: SizeConfig.widthMultiplier!,
                              right: SizeConfig.widthMultiplier!,
                              bottom: SizeConfig.heightMultiplier! * 2),
                          width: SizeConfig.widthMultiplier! * 44,
                          height: SizeConfig.heightMultiplier! * 22,
                          child: widget.item[index].picture_path.isEmpty ||
                                  !(widget.item[index].picture_path.contains(
                                      widget.item[index].picture_file_name))
                              ? Icon(
                                  Icons.error,
                                  color: Color(0xffEBEBEB),
                                )
                              : Image.network(
                                  widget.item[index].picture_path,
                                  loadingBuilder:
                                      (context, child, loadingProgress) =>
                                          (loadingProgress == null)
                                              ? child
                                              : CircularProgressIndicator(),
                                  errorBuilder: (context, error, stackTrace) =>
                                      new Icon(
                                    Icons.image_not_supported_outlined,
                                    color: Color(0xff707071),
                                  ),
                                )),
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
                              ? widget.item[index].item_name_english
                              : widget.item[index].item_name_arabic.length > 0
                                  ? widget.item[index].item_name_arabic
                                  : widget.item[index].item_name_english,
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: SizeConfig.textMultiplier! * 1.2,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                      SizedBox(
                        height: SizeConfig.heightMultiplier,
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
                          widget.item[index].item_code,
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: SizeConfig.textMultiplier! * 1.2,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                      SizedBox(
                        height: SizeConfig.heightMultiplier,
                      ),
                      if (widget.item[index].brand_code != "-1")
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
                                ? widget.item[index].brand_name_en
                                : widget.item[index].brand_name_ar,
                            style: TextStyle(
                                color: Colors.red,
                                fontSize: SizeConfig.textMultiplier! * 1.2,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                      SizedBox(
                        height: SizeConfig.heightMultiplier,
                      ),
                      Directionality(
                        //textDirection: TextDirection.LTR,
                        textDirection: TextDirection.ltr,
                        child: Container(
                            width: SizeConfig.widthMultiplier! * 100,
                            height: SizeConfig.heightMultiplier! * 5,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(15),
                            ),
                            alignment: Alignment.center,
                            margin: EdgeInsets.only(
                              left: SizeConfig.widthMultiplier! * 2,
                              right: SizeConfig.widthMultiplier! * 2,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  formatter.format(
                                      double.parse(widget.item[index].price)),
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontSize:
                                          SizeConfig.textMultiplier! * 1.5,
                                      fontWeight: FontWeight.bold),
                                ),
                                SizedBox(width: SizeConfig.widthMultiplier),
                                Padding(
                                  padding: EdgeInsets.only(top: 2),
                                  child: Text(
                                    "SDG",
                                    style: TextStyle(
                                        color: Colors.red,
                                        fontSize:
                                            SizeConfig.textMultiplier! * 1.2,
                                        fontWeight: FontWeight.bold),
                                  ),
                                )
                              ],
                            )),
                      ),
                      SizedBox(
                        height: SizeConfig.heightMultiplier,
                      ),
                      Container(
                          margin: EdgeInsets.only(
                            left: SizeConfig.widthMultiplier! * 2,
                            right: SizeConfig.widthMultiplier! * 2,
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: InkWell(
                                  child: Container(
                                      // width: SizeConfig.widthMultiplier! * 30,
                                      height: SizeConfig.heightMultiplier! * 5,
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                            color: Colors.red, width: 1),
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                      child: Center(
                                          child: Icon(
                                              Icons.add_shopping_cart_rounded,
                                              color: Colors.red))),
                                  onTap: () {
                                    if (double.parse(widget.item[index].price) >
                                        0) {
                                      if (double.parse(widget
                                              .item[index].available_qty) >
                                          0) {
                                        _fetchData(context, widget.item[index]);
                                      } else {
                                        setState(() {
                                          _absorbing = true;
                                        });
                                        ErroMsg(context).snackBarWithCallback(
                                            lang == 'en'
                                                ? "out of stock"
                                                : "غير متوفر", () {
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
                              ),
                              SizedBox(
                                width: SizeConfig.widthMultiplier,
                              ),
                              Expanded(
                                  child: InkWell(
                                child: Container(
                                    //width: SizeConfig.widthMultiplier! * 30,
                                    height: SizeConfig.heightMultiplier! * 5,
                                    decoration: BoxDecoration(
                                      color: Colors.red,
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                    child: Center(
                                        child: Text(
                                      getLang(context, "Details"),
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontFamily: "Arial",
                                          fontSize:
                                              SizeConfig.textMultiplier! * 1.5,
                                          fontWeight: FontWeight.bold),
                                    ))),
                                onTap: () {
                                  Navigator.of(context).push(MaterialPageRoute(
                                      builder: (context) => ItemDetails(
                                          id: widget.item[index].id)));
                                },
                              ))
                            ],
                          ))
                    ])));
          })
    ]));
  }
}
