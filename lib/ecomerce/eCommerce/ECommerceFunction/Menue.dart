import 'package:flutter/material.dart';
import 'package:mse/Dash.dart';
import 'package:mse/applocal.dart';
import 'package:mse/classe/CatogreyListClass.dart';
import 'package:mse/closedart.dart';
import 'package:mse/config.dart';
import 'dart:ui' as ui;
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:mse/ecomerce/eCommerce/ECommerceFunction/itemsInStore.dart';
import 'package:mse/main.dart';

class MenueOfEcommarce extends StatefulWidget {
  const MenueOfEcommarce({Key? key}) : super(key: key);

  @override
  State<MenueOfEcommarce> createState() => _MenueOfEcommarceState();
}

class _MenueOfEcommarceState extends State<MenueOfEcommarce> {
  List<CatogreyList> Menue = [];

  Future<List<CatogreyList>> fetchMenue() async {
    final response = await http.get(Uri.parse(
        'http://mse.mahgoubsons.com/api/get/categories/?parent*!underscore!*category*!underscore!*id=0'));

    if (response.statusCode == 200) {
      var values = json.decode(response.body);
      //  print("am here ${values.toString()}");
      if (values.length > 0) {
        for (int i = 0; i < values.length; i++) {
          Map<String, dynamic> map = values[i];
          print("values[i] ${values[i]}");
          Menue.add(CatogreyList.fromJson(map));
        }
      }
    } else {}
    return Menue;
  }

  bool loaded = false;
  var lang;

  @override
  void initState() {
    // TODO: implement initState
    fetchMenue().whenComplete(() {
      setState(() {
        lang = mySharedPreferences!.getString('lang');
        loaded = true;
      });
    });
    super.initState();
  }

  Widget build(BuildContext context) {
    return WillPopScope(
        onWillPop: new closeDart(context).onBackPressed,
        child: Scaffold(
            resizeToAvoidBottomInset: true,
            body: Center(
                child: Container(
                    margin: EdgeInsets.only(
                        top: SizeConfig.heightMultiplier! * 2,
                        //  left: SizeConfig.widthMultiplier!,
                        //right: SizeConfig.widthMultiplier!,
                        bottom: SizeConfig.heightMultiplier! * 4),
                    width: SizeConfig.widthMultiplier! * 100,
                    height: SizeConfig.heightMultiplier! * 300,
                    // decoration: BoxDecoration(
                    //  color: Colors.blue,
                    //   borderRadius: BorderRadius.circular(18),
                    //  ),
                    child: Column(children: <Widget>[
                      Directionality(
                        //textDirection: TextDirection.LTR,
                        textDirection: ui.TextDirection.ltr,
                        child: Flexible(
                          flex: 1,
                          fit: FlexFit.loose,
                          child: Container(
                              margin: EdgeInsets.only(
                                  top: SizeConfig.heightMultiplier! * 4,
                                  left: SizeConfig.widthMultiplier!,
                                  right: SizeConfig.widthMultiplier!,
                                  bottom: SizeConfig.heightMultiplier! * 4),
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
                                        Navigator.of(context)
                                            .pushAndRemoveUntil(
                                                MaterialPageRoute(
                                                    builder: (context) =>
                                                        Dash()),
                                                (route) => false);
                                      },
                                      icon: Icon(Icons.arrow_back_ios_sharp,
                                          color: Colors.white,
                                          size:
                                              SizeConfig.imageSizeMultiplier! *
                                                  5),
                                    ),
                                  ),
                                  Expanded(
                                      flex: 5,
                                      child: Container(
                                          // color: Colors.amber,
                                          child: Align(
                                        alignment: Alignment.center,
                                        child: Text(
                                          "${getLang(context, "E-Commerce")}",
                                          style: TextStyle(
                                              color: Colors.white,
                                              fontSize:
                                                  SizeConfig.textMultiplier! *
                                                      2.5,
                                              fontWeight: FontWeight.bold,
                                              fontFamily: 'Arial'),
                                        ),
                                      ))),
                                  Spacer(),
                                ],
                              )),
                        ),
                      ),
                      loaded
                          ? GridView.builder(
                              scrollDirection: Axis.vertical,
                              shrinkWrap: true,
                              physics: ScrollPhysics(),
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 3,
                                mainAxisExtent:
                                    SizeConfig.heightMultiplier! * 25,
                              ),
                              itemCount: Menue.length,
                              itemBuilder: (BuildContext ctx, index) {
                                return InkWell(
                                  child: Container(
                                      margin: EdgeInsets.only(
                                          top: SizeConfig.heightMultiplier!,
                                          left: SizeConfig.widthMultiplier!,
                                          right: SizeConfig.widthMultiplier!,
                                          bottom: SizeConfig.heightMultiplier!),
                                      width: SizeConfig.widthMultiplier! * 45,
                                      height: SizeConfig.heightMultiplier! * 45,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(15),
                                        // color: Colors.red,
                                      ),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        //Center Row contents horizontally,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        //Center Row contents vertically,
                                        children: [
                                          InkWell(
                                              // splashColor: Color(0xfff48f92),
                                              child: Container(
                                            margin: EdgeInsets.only(
                                                top: SizeConfig
                                                    .heightMultiplier!,
                                                left: SizeConfig
                                                        .widthMultiplier! *
                                                    2,
                                                right: SizeConfig
                                                        .widthMultiplier! *
                                                    2,
                                                bottom: SizeConfig
                                                        .heightMultiplier! *
                                                    2),
                                            width: SizeConfig.widthMultiplier! *
                                                25,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    15,
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius:
                                                  BorderRadius.circular(18),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: Color.fromARGB(
                                                          255, 185, 184, 184)
                                                      .withOpacity(0.2),
                                                  spreadRadius: 3,
                                                  blurRadius: 10,
                                                  offset: Offset(0,
                                                      3), // changes position of shadow
                                                ),
                                              ],
                                            ),
                                            child: Center(
                                              child: Menue[index]
                                                      .url_string
                                                      .contains("impliments")
                                                  ? Container(
                                                      width: SizeConfig
                                                              .widthMultiplier! *
                                                          12,
                                                      height: SizeConfig
                                                              .heightMultiplier! *
                                                          10,
                                                      decoration: BoxDecoration(
                                                        image: DecorationImage(
                                                          fit: BoxFit.fitWidth,
                                                          image: AssetImage(
                                                              'assets/ecom3.png'),
                                                        ),
                                                      ),
                                                    )
                                                  : Menue[index]
                                                          .url_string
                                                          .contains("inputs")
                                                      ? Container(
                                                          width: SizeConfig
                                                                  .widthMultiplier! *
                                                              8,
                                                          height: SizeConfig
                                                                  .heightMultiplier! *
                                                              8,
                                                          alignment:
                                                              Alignment.center,
                                                          decoration:
                                                              new BoxDecoration(
                                                            image: DecorationImage(
                                                                image: AssetImage(
                                                                    'assets/fertiliser.png'),
                                                                fit: BoxFit
                                                                    .fill),
                                                          ),
                                                        )
                                                      : Menue[index]
                                                              .url_string
                                                              .contains(
                                                                  'spare-parts')
                                                          ? Container(
                                                              width: SizeConfig
                                                                      .widthMultiplier! *
                                                                  12,
                                                              height: SizeConfig
                                                                      .heightMultiplier! *
                                                                  10,
                                                              child: Icon(
                                                                Icons
                                                                    .handyman_outlined,
                                                                size: SizeConfig
                                                                        .imageSizeMultiplier! *
                                                                    12,
                                                                color:
                                                                    Colors.red,
                                                              ),
                                                            )
                                                          : Menue[index]
                                                                  .url_string
                                                                  .contains(
                                                                      'tyers')
                                                              ? Container(
                                                                  width: SizeConfig
                                                                          .widthMultiplier! *
                                                                      12,
                                                                  height: SizeConfig
                                                                          .heightMultiplier! *
                                                                      10,
                                                                  child: Icon(
                                                                    Icons
                                                                        .camera_outlined,
                                                                    size: SizeConfig
                                                                            .imageSizeMultiplier! *
                                                                        12,
                                                                    color: Colors
                                                                        .red,
                                                                  ),
                                                                )
                                                              : Menue[index]
                                                                      .url_string
                                                                      .contains(
                                                                          'machinery')
                                                                  ? Container(
                                                                      width:
                                                                          SizeConfig.widthMultiplier! *
                                                                              12,
                                                                      height:
                                                                          SizeConfig.heightMultiplier! *
                                                                              10,
                                                                      child:
                                                                          Icon(
                                                                        Icons
                                                                            .agriculture_outlined,
                                                                        size: SizeConfig.imageSizeMultiplier! *
                                                                            12,
                                                                        color: Colors
                                                                            .red,
                                                                      ),
                                                                    )
                                                                  : Container(
                                                                      width:
                                                                          SizeConfig.widthMultiplier! *
                                                                              12,
                                                                      height:
                                                                          SizeConfig.heightMultiplier! *
                                                                              10,
                                                                      child:
                                                                          Icon(
                                                                        Icons
                                                                            .new_label_outlined,
                                                                        size: SizeConfig.imageSizeMultiplier! *
                                                                            12,
                                                                        color: Colors
                                                                            .red,
                                                                      ),
                                                                    ),
                                            ),
                                          )),
                                          Text(
                                            lang == 'en'
                                                ? Menue[index]
                                                    .category_name_english
                                                : Menue[index]
                                                    .category_name_arabic,
                                            style: TextStyle(
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        1.5,
                                                color: Color(0xff707071)),
                                          )
                                        ],
                                      )),
                                  onTap: () {
                                    sub_menue(context, Menue[index]);
                                  },
                                );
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
                    ])))));
  }

  Future<dynamic> sub_menue(BuildContext context, CatogreyList record) async {
    List<CatogreyList> SupMenue = [];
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
    final response = await http.get(Uri.parse(
        'http://mse.mahgoubsons.com/api/get/categories/?parent*!underscore!*category*!underscore!*id=${record.id}'));
    if (response.statusCode == 200) {
      var values = json.decode(response.body);
      print("==============response2=======${response.body}");
      if (values.length > 0) {
        for (int j = 0; j < values.length; j++) {
          Map<String, dynamic> map2 = values[j];

          if (values[j]['id'] == "118" || values[j]['id'] == "124") {
            print('Not to add ' + values[j]['id']);
          } else {
            print('To add ' + values[j]['id']);
            SupMenue.add(CatogreyList.fromJson(map2));
          }
        }
      }
      await Future.delayed(const Duration(seconds: 0)).then((value) {
        Navigator.of(context).pop();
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
                      itemCount: SupMenue.length,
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
                                lang == 'en'
                                    ? SupMenue[index].category_name_english
                                    : SupMenue[index].category_name_arabic,
                                style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold),
                              )),
                          onTap: () {
                            Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => ItemsInStore(
                                      url_string: SupMenue[index].url_string)),
                              (Route<dynamic> route) => false,
                            );
                            //Navigator.pop(context);
                          },
                        ));
                      }),
                ),
              );
            });
      });
    } else {
      Navigator.of(context).pop();
      throw Exception('Failed to load ');
    }
  }
}
