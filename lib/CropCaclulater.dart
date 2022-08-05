import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:mse/API/cropsAPI.dart';
import 'package:mse/Dash.dart';

import 'package:mse/agriMenu.dart';
import 'package:mse/applocal.dart';
import 'package:mse/classe/Crops.dart';
import 'package:mse/classe/cropCalculaterResult.dart';
import 'package:mse/classe/ordersClasses/orders.dart';
import 'package:mse/closedart.dart';
import 'package:mse/config.dart';
import 'package:mse/main.dart';
import 'package:mse/resultOfCalculate.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:io';

class calculater extends StatefulWidget {
  const calculater({Key? key}) : super(key: key);

  @override
  _calculaterState createState() => _calculaterState();
}

class _calculaterState extends State<calculater> {
  bool _absorbing = false;
  String cropName = "";
  TextEditingController size = TextEditingController();
  final GlobalKey dropdownKey = GlobalKey();
  var _chosenValue;
  var _Farmingtypevalue = 1;
  var lang;
  String? selectedValue;
  TextEditingController Area = TextEditingController();
  List<Crops> crop = [];
  bool loaded = false;
  @override
  void initState() {
    // TODO: implement initState

    setState(() {
      lang = mySharedPreferences!.getString('lang');
      //  arabicLanguage = lang == 'ar' ? true : false;
      print("in first step${lang}");
      CropsAPI().fetchCrop().then((value) {
        for (int i = 0; i < value.length; i++) {
          crop.add(value[i]);
        }
        setState(() {
          loaded = true;
        });
      });
    });
    print(lang);
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
        onWillPop: new closeDart(context).onBackPressed,
        child: Scaffold(
            resizeToAvoidBottomInset: false,
            appBar: AppBar(
                elevation: 0,
                backgroundColor: Colors.white,
                automaticallyImplyLeading: false,
                title: Directionality(
                    //textDirection: TextDirection.LTR,
                    textDirection: TextDirection.ltr,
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
                              .center, //Center Row contents horizontally,
                          crossAxisAlignment: CrossAxisAlignment
                              .center, //Center Row contents vertically,
                          children: [
                            Flexible(
                              flex: 1,
                              fit: FlexFit.loose,
                              child: Container(
                                // color: Colors.pink,
                                width: SizeConfig.widthMultiplier! * 10,
                                alignment: Alignment.center,
                                child: IconButton(
                                  onPressed: () {
                                    Navigator.of(context).push(
                                        MaterialPageRoute(
                                            builder: (context) => AgriMenue()));
                                  },
                                  icon: Icon(Icons.arrow_back_ios_sharp,
                                      color: Colors.white,
                                      size:
                                          SizeConfig.imageSizeMultiplier! * 5),
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 6,
                              child: Container(
                                // color: Colors.red,
                                width: SizeConfig.widthMultiplier! * 50,
                                alignment: Alignment.center,
                                margin: EdgeInsets.only(
                                    //   top: SizeConfig.heightMultiplier! * 4,
                                    left: SizeConfig.widthMultiplier!,
                                    right: SizeConfig.widthMultiplier!),
                                child: Text(
                                  getLang(context, "Crop Calculators"),
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize:
                                          SizeConfig.textMultiplier! * 2.5,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: 'Arial'),
                                ),
                              ),
                            ),
                            Spacer(flex: 1),
                          ],
                        )))),
            bottomSheet: Container(
              height: SizeConfig.heightMultiplier! * 10,
              padding: EdgeInsets.only(
                  left: SizeConfig.widthMultiplier! * 2.5,
                  right: SizeConfig.widthMultiplier! * 2.5),
              child: Row(
                mainAxisAlignment: MainAxisAlignment
                    .center, //Center Row contents horizontally,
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
                                Icons.calculate,
                                color: Colors.red,
                                size: SizeConfig.imageSizeMultiplier! * 8,
                              )),
                              Text(
                                getLang(context, "Caculate"),
                                style: TextStyle(
                                    color: Colors.red,
                                    fontSize: SizeConfig.textMultiplier! * 3,
                                    fontWeight: FontWeight.normal,
                                    fontFamily: 'Arial'),
                              ),
                            ])),
                      ),
                      onTap: () async {
                        if (selectedValue != null && size.text.length > 0) {
                          final response = await http.post(
                              Uri.parse(
                                  'http://mse.mahgoubsons.com/crop_calculators/crop_calculators_api'),
                              // Send authorization headers to the backend.
                              headers: {
                                "TRONGATETOKEN": token!,
                              },
                              body: json.encode({
                                "crop_code":
                                    crop[int.parse(selectedValue!) - 1].cropcode
                              }));
                          print(
                              "response ${response.statusCode} ${response.body}");
                          if (response.statusCode == 200) {
                            List<CropCalculaterClass> result = [];
                            var values = json.decode(response.body);
                            print("am here ${values['data'].toString()}");
                            if (values['data'].length > 0) {
                              for (int i = 0; i < values['data'].length; i++) {
                                if (values['data'][i] != null) {
                                  Map<String, dynamic> map = values['data'][i];
                                  result.add(CropCalculaterClass.fromJson(map));
                                  print(
                                      "result ${result.length} ${result[i].componentarabname}");
                                }
                              }
                              showDialog(
                                  // The user CANNOT close this dialog  by pressing outsite it
                                  barrierDismissible: false,
                                  context: context,
                                  builder: (_) {
                                    return Dialog(
                                      // The background color
                                      backgroundColor: Colors.white,
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 20),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            // The loading indicator
                                            CircularProgressIndicator(
                                                color: Colors.red),
                                            SizedBox(
                                              height: 15,
                                            ),
                                            // Some text
                                            Text(lang == 'en'
                                                ? "Wait..."
                                                : "انتظر..."),
                                          ],
                                        ),
                                      ),
                                    );
                                  });
                              await Future.delayed(const Duration(seconds: 1))
                                  .then((value) {
                                Navigator.of(context).pushAndRemoveUntil(
                                    MaterialPageRoute(
                                        builder: (context) => resultOfCal(
                                              result: result,
                                              size: size.text,
                                              name: lang == 'en'
                                                  ? crop[int.parse(
                                                              selectedValue!) -
                                                          1]
                                                      .cropengname
                                                  : crop[int.parse(
                                                              selectedValue!) -
                                                          1]
                                                      .croparaname,
                                            )),
                                    (route) => false);
                              });
                            }
                          } else {
                            print("${response.statusCode}");
                            setState(() {
                              _absorbing = true;
                            });
                            Fluttertoast.showToast(
                                    msg: lang == 'en'
                                        ? "Try again later"
                                        : "نرجو المحاولة مرتا أخرى",
                                    toastLength: Toast.LENGTH_SHORT,
                                    gravity: ToastGravity.CENTER,
                                    timeInSecForIosWeb: 1,
                                    backgroundColor: Colors.black,
                                    textColor: Colors.white,
                                    fontSize: 16.0)
                                .whenComplete(() {
                              setState(() {
                                _absorbing = false;
                                Navigator.of(context).pushAndRemoveUntil(
                                    MaterialPageRoute(
                                        builder: (context) => Dash()),
                                    (route) => false);
                              });
                            });
                          }
                        } else {
                          setState(() {
                            _absorbing = true;
                          });
                          Fluttertoast.showToast(
                                  msg: lang == 'en'
                                      ? "Some field is empty"
                                      : "بعض الحقول فارغة",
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
                      }),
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
            body: SingleChildScrollView(
              physics: AlwaysScrollableScrollPhysics(),
              child: AbsorbPointer(
                absorbing: _absorbing,
                child: loaded
                    ? Container(
                        // color: Colors.amber,
                        padding: EdgeInsets.symmetric(
                            horizontal: SizeConfig.widthMultiplier! * 4,
                            vertical: SizeConfig.heightMultiplier!),
                        width: SizeConfig.widthMultiplier! * 100,
                        height: SizeConfig.heightMultiplier! * 100,
                        child: Column(
                            mainAxisAlignment: MainAxisAlignment
                                .start, //Center Column contents vertically,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: <Widget>[
                              Container(
                                alignment: lang == 'en'
                                    ? Alignment.centerLeft
                                    : Alignment.centerRight,
                                child: Text(
                                    lang == 'en'
                                        ? "Enter crop name"
                                        : "ادخل اسم المحصول",
                                    style: TextStyle(
                                        fontSize:
                                            SizeConfig.textMultiplier! * 1.7)),
                              ),
                              SizedBox(height: SizeConfig.heightMultiplier),
                              Row(
                                  mainAxisAlignment: MainAxisAlignment
                                      .center, //Center Row contents horizontally,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Container(
                                      padding: EdgeInsets.only(
                                          left: SizeConfig.widthMultiplier! * 2,
                                          right:
                                              SizeConfig.widthMultiplier! * 2),
                                      height: SizeConfig.heightMultiplier! * 7,
                                      width: SizeConfig.widthMultiplier! * 90,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        border: Border.all(
                                            color: const Color(
                                                0xffD5D3D3), // set border color
                                            width: 1.5), // set border width
                                        borderRadius: const BorderRadius.all(
                                            Radius.circular(
                                                10.0)), // set rounded corner radius
                                      ),
                                      child: InkWell(
                                        child: Row(children: [
                                          Container(
                                            width: SizeConfig.widthMultiplier! *
                                                50,
                                            child: DropdownButton2(
                                              dropdownWidth:
                                                  SizeConfig.widthMultiplier! *
                                                      80,
                                              key: dropdownKey,
                                              isExpanded: true,
                                              underline: SizedBox.shrink(),
                                              hint: Row(
                                                children: [
                                                  SizedBox(
                                                    width: 4,
                                                  ),
                                                  Expanded(
                                                    child: Text(
                                                      getLang(
                                                          context, "Select"),
                                                      style: TextStyle(
                                                          color:
                                                              Color(0xff707070),
                                                          fontSize: SizeConfig
                                                                  .textMultiplier! *
                                                              1.5,
                                                          fontWeight: FontWeight
                                                              .normal),
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              items: crop
                                                  .map((item) =>
                                                      DropdownMenuItem<String>(
                                                        value: item.id,
                                                        child: Text(
                                                          lang == 'en'
                                                              ? item.cropengname
                                                              : item.croparaname
                                                                          .length >
                                                                      0
                                                                  ? item
                                                                      .croparaname
                                                                  : item
                                                                      .cropengname,
                                                          style: TextStyle(
                                                            fontSize: SizeConfig
                                                                    .textMultiplier! *
                                                                2,
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal,
                                                            color: Color(
                                                                0xff707070),
                                                          ),
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                        ),
                                                      ))
                                                  .toList(),
                                              value: selectedValue,
                                              onChanged: (value) {
                                                setState(() {
                                                  setState(() {
                                                    selectedValue =
                                                        value as String;

                                                    print(
                                                        " selectedValue ${selectedValue}");
                                                    //==machinery
                                                  });
                                                });
                                              },

                                              ///hide icon
                                              icon: RotatedBox(
                                                quarterTurns:
                                                    lang == 'ar' ? 0 : 0,
                                                child: Icon(
                                                  Icons.arrow_forward_ios_sharp,
                                                  size: SizeConfig
                                                          .imageSizeMultiplier! *
                                                      2,
                                                  color: Colors.white,
                                                ),
                                              ),
                                              dropdownMaxHeight: 200,

                                              dropdownDecoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(14),
                                                //color: Colors.redAccent,
                                              ),
                                              dropdownElevation: 8,
                                              scrollbarRadius:
                                                  const Radius.circular(40),
                                              scrollbarThickness: 6,
                                              scrollbarAlwaysShow: true,
                                              //  offset: const Offset(-20, 0),
                                            ),
                                          ),
                                          SizedBox(
                                            width: SizeConfig.widthMultiplier! *
                                                28,
                                          ),
                                          Container(
                                            width:
                                                SizeConfig.widthMultiplier! * 7,
                                            decoration: BoxDecoration(
                                              color: Colors.red,
                                              shape: BoxShape.circle,
                                            ),
                                            child: Center(
                                              child: RotatedBox(
                                                quarterTurns:
                                                    lang == 'ar' ? 3 : 1,
                                                child: Icon(
                                                  Icons.arrow_forward_ios_sharp,
                                                  size: SizeConfig
                                                          .imageSizeMultiplier! *
                                                      3,
                                                  color: Colors.white,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ]),
                                        onTap: () {
                                          dropdownKey.currentContext!
                                              .visitChildElements((element) {
                                            if (element.widget != null &&
                                                element.widget is Semantics) {
                                              element.visitChildElements(
                                                  (element) {
                                                if (element.widget != null &&
                                                    element.widget is Actions) {
                                                  element.visitChildElements(
                                                      (element) {
                                                    Actions.invoke(element,
                                                        const ActivateIntent());
                                                  });
                                                }
                                              });
                                            }
                                          });
                                        },
                                      ),
                                    )
                                  ]),
                              SizedBox(height: SizeConfig.heightMultiplier),
                              Container(
                                alignment: lang == 'en'
                                    ? Alignment.centerLeft
                                    : Alignment.centerRight,
                                child: Text(
                                    lang == 'en'
                                        ? "Size (Feddan)"
                                        : "المساحة بالفدان",
                                    style: TextStyle(
                                        fontSize:
                                            SizeConfig.textMultiplier! * 1.7)),
                              ),
                              SizedBox(height: SizeConfig.heightMultiplier),
                              Container(
                                height: SizeConfig.heightMultiplier! * 7,
                                width: SizeConfig.widthMultiplier! * 90,
                                padding: EdgeInsets.only(
                                    left: SizeConfig.widthMultiplier! * 3,
                                    right: SizeConfig.widthMultiplier! * 3),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  border: Border.all(
                                      color:
                                          Color(0xffD5D3D3), // set border color
                                      width: 1.5), // set border width
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(
                                          10.0)), // set rounded corner radius
                                ),
                                child: TextField(
                                  keyboardType: TextInputType.number,
                                  textAlignVertical: TextAlignVertical.center,
                                  textAlign: lang == 'ar'
                                      ? TextAlign.right
                                      : TextAlign.left,
                                  controller: size,
                                  style: TextStyle(
                                    color: Color(0xffC1C1C1),
                                    fontSize: SizeConfig.textMultiplier! * 2,
                                  ),
                                  decoration: InputDecoration(
                                    hintStyle: TextStyle(
                                        color: Color(0xffC1C1C1),
                                        fontSize:
                                            SizeConfig.textMultiplier! * 2,
                                        fontFamily: "Arial"),
                                    border: InputBorder.none,
                                    hintText:
                                        "${getLang(context, "size by fadan")}",
                                  ),
                                ),
                              ),
                            ]))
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
                      )),
              ),
            )));
  }
}
