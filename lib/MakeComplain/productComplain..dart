import 'dart:ui' as ui;
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_holo_date_picker/flutter_holo_date_picker.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:mse/API/wareHouseAPI.dart';
import 'package:mse/Dash.dart';
import 'package:mse/applocal.dart';
import 'package:mse/classe/CatogreyListClass.dart';
import 'package:mse/classe/brands.dart';
import 'package:mse/classe/StaffOrAgentComplainClass.dart';
import 'package:mse/classe/wareHouse.dart';
import 'package:mse/closedart.dart';
import 'package:mse/config.dart';
import 'package:http/http.dart' as http;
import 'dart:io';
import 'package:path/path.dart';
import 'package:async/async.dart';
import 'dart:convert';

class productComplain extends StatefulWidget {
  const productComplain({Key? key}) : super(key: key);

  @override
  State<productComplain> createState() => _productComplainState();
}

class _productComplainState extends State<productComplain> {
  var outputFormat = DateFormat('yyyy-MM-dd');
  DateTime _selectedDate = DateTime.now();
  bool _absorbing = false;
  final GlobalKey dropdownKey = GlobalKey();
  final GlobalKey dropdownKeyBrand = GlobalKey();
  final GlobalKey dropdownKeyWareHpuse = GlobalKey();
  TextEditingController descreption = TextEditingController();
  String? selectedValue;
  String? selectedValueBrand;
  String? selectedValueWareHouse;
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
          print("url_string ${Menue[i].url_string}");
        }
      }
    } else {}

    return Menue;
  }

  List<Brands> barnd = [];
  Future<List<Brands>> fetchBrand() async {
    final response =
        await http.get(Uri.parse('http://mse.mahgoubsons.com/api/get/brands'));

    if (response.statusCode == 200) {
      var values = json.decode(response.body);
      //  print("am here ${values.toString()}");
      if (values.length > 0) {
        for (int i = 0; i < values.length; i++) {
          Map<String, dynamic> map = values[i];
          print("values[i] ${values[i]}");
          if (Brands.fromJson(map).brandcode != '-1') {
            barnd.add(Brands.fromJson(map));
            print("url_string ${barnd.length}");
          }
          //  print("url_string ${barnd[i].brandcode}");
        }
      }
    } else {}

    return barnd;
  }

  bool loaded = false;
  List<WareHouse> wareHouse = [];
  int charLength = 0;
  _onChanged(String value) {
    setState(() {
      charLength = value.length;
    });
  }

//=====related to the camera
  File? _image;
  final imagePicker = ImagePicker();
  Future getIamg() async {
    final image = await imagePicker.pickImage(source: ImageSource.camera);
    setState(() {
      _image = File(image!.path);
    });

    if (_image != null) {
      print('image selected');
    } else {
      print("No image selected");
    }
  }

  Future getIamgG() async {
    final image = await imagePicker.pickImage(source: ImageSource.gallery);
    setState(() {
      _image = File(image!.path);
    });
  }

  @override
  void initState() {
    fetchMenue().whenComplete(() {
      setState(() {
        fetchBrand().then((value) {
          setState(() {
            WareHouseAPI().fetchWareHouse().then((value) {
              setState(() {
                for (int i = 0; i < value.length; i++) {
                  wareHouse.add(value[i]);
                }
                loaded = true;
              });
            });
          });
        });
      });
    });
    super.initState();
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
              //textDirection: TextDirection.LTR,
              textDirection: ui.TextDirection.ltr,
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
                              Navigator.of(context).push(MaterialPageRoute(
                                  builder: (context) => Dash()));
                            },
                            icon: Icon(Icons.arrow_back_ios_sharp,
                                color: Colors.white,
                                size: SizeConfig.imageSizeMultiplier! * 5),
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
                            getLang(context, "Product Complaint"),
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: SizeConfig.textMultiplier! * 2.5,
                                fontWeight: FontWeight.bold,
                                fontFamily: 'Arial'),
                          ),
                        ),
                      ),
                      Spacer(flex: 1),
                    ],
                  )),
            )),
        resizeToAvoidBottomInset: true,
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
                            Icons.mail_outline,
                            color: Colors.red,
                            size: SizeConfig.imageSizeMultiplier! * 8,
                          )),
                          Text(
                            getLang(context, "Submit"),
                            style: TextStyle(
                                color: Colors.red,
                                fontSize: SizeConfig.textMultiplier! * 3,
                                fontWeight: FontWeight.normal,
                                fontFamily: 'Arial'),
                          ),
                        ])),
                  ),
                  onTap: () async {
                    if (selectedValue != null &&
                        selectedValueWareHouse != null &&
                        descreption.text.length > 0) {
                      print("token $token");
                      Map<String, String> headers = {
                        "Content-Type": "multipart/form-data",
                        "TRONGATETOKEN": token!
                      }; // ignore this headers if there is no authentication
// string to uri

                      print(
                          " request.fields['product_category']${Menue[int.parse(selectedValue!) - 1].category_name_english}");
                      var request = http.MultipartRequest(
                          "POST",
                          Uri.parse(
                              "http://mse.mahgoubsons.com/complaint_products/create_complaint_for_product_api"));
                      request.fields['product_category'] =
                          Menue[int.parse(selectedValue!) - 1]
                              .category_name_english;
                      if (selectedValue == '5')
                        request.fields['brand_id'] =
                            barnd[int.parse(selectedValueBrand!) - 1].brandname;
                      request.fields['branche_id'] =
                          wareHouse[int.parse(selectedValueWareHouse!) - 1]
                              .warehousename;

                      request.fields['purchase_date'] =
                          outputFormat.format(_selectedDate);
                      request.fields['complaint_description'] =
                          descreption.text;
                      request.headers.addAll({
                        "Content-Type": "multipart/form-data",
                        "TRONGATETOKEN": token!
                      });
                      if (_image != null) {
                        // print("image ${_image!.path.split(".").last}");
                        final file = await http.MultipartFile.fromPath(
                          'fileToUpload',
                          _image!.path,
                        );
                        print(file.filename);
                        request.files.add(
                          http.MultipartFile(
                            'fileToUpload',
                            _image!.readAsBytes().asStream(),
                            _image!.lengthSync(),
                            filename: _image!.path.split('/').last,
                          ),
                        );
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
                                padding:
                                    const EdgeInsets.symmetric(vertical: 20),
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
                                    Text(lang == 'en' ? "Wait..." : "انتظر..."),
                                  ],
                                ),
                              ),
                            );
                          });
                      var res = await request.send();
                      http.Response response =
                          await http.Response.fromStream(res);
                      await Future.delayed(const Duration(seconds: 1))
                          .then((value) {
                        setState(() {
                          var resJson = jsonDecode(response.body);
                          print("resJson ${resJson.toString()}");
                        });
                        if (response.statusCode == 200) {
                          setState(() {
                            _absorbing = true;
                          });
                          Fluttertoast.showToast(
                                  msg: getLang(context, "Data Save"),
                                  toastLength: Toast.LENGTH_SHORT,
                                  gravity: ToastGravity.CENTER,
                                  timeInSecForIosWeb: 1,
                                  backgroundColor: Colors.green,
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
                          print("Uploaded!");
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
                      });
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
                    margin: EdgeInsets.only(
                      top: SizeConfig.heightMultiplier! * 2,
                      left: SizeConfig.widthMultiplier! * 2,
                      right: SizeConfig.widthMultiplier! * 2,
                    ),
                    width: SizeConfig.widthMultiplier! * 100,
                    height: SizeConfig.heightMultiplier! * 150,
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
                                    ? "Which product category is your complaint related to?"
                                    : "الشكوى خاصة بأي فئة ؟",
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
                                      right: SizeConfig.widthMultiplier! * 2),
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
                                        width: SizeConfig.widthMultiplier! * 50,
                                        child: DropdownButton2(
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
                                                  getLang(context, "Select"),
                                                  style: TextStyle(
                                                      color: Color(0xff707070),
                                                      fontSize: SizeConfig
                                                              .textMultiplier! *
                                                          1.5,
                                                      fontWeight:
                                                          FontWeight.normal),
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              ),
                                            ],
                                          ),
                                          items: Menue.map((item) =>
                                              DropdownMenuItem<String>(
                                                value: item.id,
                                                child: Text(
                                                  lang == 'en'
                                                      ? item
                                                          .category_name_english
                                                      : item
                                                          .category_name_arabic,
                                                  style: TextStyle(
                                                    fontSize: SizeConfig
                                                            .textMultiplier! *
                                                        2,
                                                    fontWeight:
                                                        FontWeight.normal,
                                                    color: Color(0xff707070),
                                                  ),
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              )).toList(),
                                          value: selectedValue,
                                          onChanged: (value) {
                                            setState(() {
                                              setState(() {
                                                selectedValue = value as String;
                                                print(
                                                    " selectedValue ${selectedValue}");
                                                //==machinery
                                              });
                                            });
                                          },

                                          ///hide icon
                                          icon: RotatedBox(
                                            quarterTurns: lang == 'ar' ? 0 : 0,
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
                                        width: SizeConfig.widthMultiplier! * 28,
                                      ),
                                      Container(
                                        width: SizeConfig.widthMultiplier! * 7,
                                        decoration: BoxDecoration(
                                          color: Colors.red,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Center(
                                          child: RotatedBox(
                                            quarterTurns: lang == 'ar' ? 3 : 1,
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
                                          element.visitChildElements((element) {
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
                          if (selectedValue == '5')
                            Container(
                              alignment: lang == 'en'
                                  ? Alignment.centerLeft
                                  : Alignment.centerRight,
                              child: Text(
                                  lang == 'en'
                                      ? "Please select the brand"
                                      : "الرجاء تحديد العلامة التجارية",
                                  style: TextStyle(
                                      fontSize:
                                          SizeConfig.textMultiplier! * 1.7)),
                            ),
                          SizedBox(height: SizeConfig.heightMultiplier),
                          if (selectedValue == '5')
                            Row(
                                mainAxisAlignment: MainAxisAlignment
                                    .center, //Center Row contents horizontally,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Container(
                                    padding: EdgeInsets.only(
                                        left: SizeConfig.widthMultiplier! * 2,
                                        right: SizeConfig.widthMultiplier! * 2),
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
                                          width:
                                              SizeConfig.widthMultiplier! * 50,
                                          child: DropdownButton2(
                                            key: dropdownKeyBrand,
                                            isExpanded: true,
                                            underline: SizedBox.shrink(),
                                            hint: Row(
                                              children: [
                                                SizedBox(
                                                  width: 4,
                                                ),
                                                Expanded(
                                                  child: Text(
                                                    getLang(context, "Select"),
                                                    style: TextStyle(
                                                        color:
                                                            Color(0xff707070),
                                                        fontSize: SizeConfig
                                                                .textMultiplier! *
                                                            1.5,
                                                        fontWeight:
                                                            FontWeight.normal),
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            items: barnd
                                                .map((item) =>
                                                    DropdownMenuItem<String>(
                                                      value: item.id,
                                                      child: Text(
                                                        lang == 'en'
                                                            ? item.brandname
                                                            : item.brandcode,
                                                        style: TextStyle(
                                                          fontSize: SizeConfig
                                                                  .textMultiplier! *
                                                              2,
                                                          fontWeight:
                                                              FontWeight.normal,
                                                          color:
                                                              Color(0xff707070),
                                                        ),
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                      ),
                                                    ))
                                                .toList(),
                                            value: selectedValueBrand,
                                            onChanged: (value) {
                                              setState(() {
                                                setState(() {
                                                  selectedValueBrand =
                                                      value as String;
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
                                          width:
                                              SizeConfig.widthMultiplier! * 28,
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
                                        dropdownKeyBrand.currentContext!
                                            .visitChildElements((element) {
                                          if (element.widget != null &&
                                              element.widget is Semantics) {
                                            element
                                                .visitChildElements((element) {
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
                          SizedBox(height: SizeConfig.heightMultiplier),
                          Container(
                            alignment: lang == 'en'
                                ? Alignment.centerLeft
                                : Alignment.centerRight,
                            child: Text(
                                lang == 'en'
                                    ? "Where did you make your purchase?"
                                    : "من أين قمت بعملية الشراء؟",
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
                                      right: SizeConfig.widthMultiplier! * 2),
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
                                        width: SizeConfig.widthMultiplier! * 50,
                                        child: DropdownButton2(
                                          key: dropdownKeyWareHpuse,
                                          isExpanded: true,
                                          underline: SizedBox.shrink(),
                                          hint: Row(
                                            children: [
                                              SizedBox(
                                                width: 4,
                                              ),
                                              Expanded(
                                                child: Text(
                                                  getLang(context, "Select"),
                                                  style: TextStyle(
                                                      color: Color(0xff707070),
                                                      fontSize: SizeConfig
                                                              .textMultiplier! *
                                                          1.5,
                                                      fontWeight:
                                                          FontWeight.normal),
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              ),
                                            ],
                                          ),
                                          items: wareHouse
                                              .map((item) =>
                                                  DropdownMenuItem<String>(
                                                    value: item.id,
                                                    child: Text(
                                                      lang == 'en'
                                                          ? item.warehousename
                                                          : item.wharname,
                                                      style: TextStyle(
                                                        fontSize: SizeConfig
                                                                .textMultiplier! *
                                                            1.2,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color:
                                                            Color(0xff707070),
                                                      ),
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                    ),
                                                  ))
                                              .toList(),
                                          value: selectedValueWareHouse,
                                          onChanged: (value) {
                                            setState(() {
                                              selectedValueWareHouse =
                                                  value as String;
                                              //==machinery
                                            });
                                          },

                                          ///hide icon
                                          icon: RotatedBox(
                                            quarterTurns: lang == 'ar' ? 0 : 0,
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
                                        width: SizeConfig.widthMultiplier! * 28,
                                      ),
                                      Container(
                                        width: SizeConfig.widthMultiplier! * 7,
                                        decoration: BoxDecoration(
                                          color: Colors.red,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Center(
                                          child: RotatedBox(
                                            quarterTurns: lang == 'ar' ? 3 : 1,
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
                                      dropdownKeyWareHpuse.currentContext!
                                          .visitChildElements((element) {
                                        if (element.widget != null &&
                                            element.widget is Semantics) {
                                          element.visitChildElements((element) {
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
                          // When did you make your purchase?
                          Container(
                            margin: EdgeInsets.only(
                                top: SizeConfig.heightMultiplier! * 2,
                                left: SizeConfig.widthMultiplier! * 4,
                                right: SizeConfig.widthMultiplier! * 4),
                            padding: EdgeInsets.only(
                              top: SizeConfig.heightMultiplier! * 2,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: Colors.red,
                              ),
                            ),
                            child: Column(children: [
                              Row(
                                  mainAxisAlignment: MainAxisAlignment
                                      .start, //Center Row contents horizontally,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                        child: Container(
                                      padding: EdgeInsets.only(
                                          left: lang == 'en'
                                              ? SizeConfig.widthMultiplier! * 4
                                              : 0,
                                          right: lang == 'ar'
                                              ? SizeConfig.widthMultiplier! * 4
                                              : 0),
                                      // color: Colors.red,
                                      //  alignment: Alignment.centerLeft,
                                      child: Text(
                                        lang == 'en'
                                            ? "When did you make your purchase?"
                                            : "متى قمت بالشراء؟",
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    1.7,
                                            fontWeight: FontWeight.bold,
                                            fontFamily: 'Arial'),
                                      ),
                                    ))
                                  ]),
                              Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal:
                                        SizeConfig.widthMultiplier! * 10.5),
                                // height: 100,
                                child: DatePickerWidget(
                                  looping: false, // default is not looping
                                  firstDate: DateTime(2000, 1),
                                  lastDate: DateTime.now(),
                                  initialDate:
                                      DateTime.now(), // DateTime(1994),
                                  dateFormat:
                                      // "MM-dd(E)",
                                      "dd/MMMM/yyyy",
                                  //     locale: DatePicker.localeFromString('he'),
                                  onChange: (DateTime newDate, _) {
                                    setState(() {
                                      _selectedDate = newDate;
                                    });
                                    print(_selectedDate);
                                  },
                                  pickerTheme: DateTimePickerTheme(
                                    backgroundColor: Colors.transparent,
                                    itemTextStyle: TextStyle(
                                        color: Colors.black,
                                        fontSize:
                                            SizeConfig.textMultiplier! * 2),
                                    dividerColor: Color(0xff707071),
                                  ),
                                ),
                              ),
                            ]),
                          ),
                          //====Please provide a brief description of your issue or complaint
                          SizedBox(height: SizeConfig.heightMultiplier),
                          SizedBox(height: SizeConfig.heightMultiplier),
                          Container(
                            alignment: lang == 'en'
                                ? Alignment.centerLeft
                                : Alignment.centerRight,
                            child: Text(
                                lang == 'en'
                                    ? "Please provide a brief description of your issue or complaint"
                                    : "يرجى تقديم وصف موجز لمشكلتك أو شكواك",
                                style: TextStyle(
                                    fontSize:
                                        SizeConfig.textMultiplier! * 1.7)),
                          ),
                          SizedBox(height: SizeConfig.heightMultiplier),
                          SizedBox(
                            height: SizeConfig.heightMultiplier!,
                          ),
                          Row(
                              mainAxisAlignment: MainAxisAlignment
                                  .center, //Center Row contents horizontally,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                    child: Container(
                                        margin: EdgeInsets.only(
                                          left:
                                              SizeConfig.widthMultiplier! * 2.5,
                                          right:
                                              SizeConfig.widthMultiplier! * 2.5,
                                        ),
                                        padding: EdgeInsets.only(
                                            bottom:
                                                SizeConfig.heightMultiplier! *
                                                    2.5,
                                            left:
                                                SizeConfig.widthMultiplier! * 5,
                                            right: SizeConfig.widthMultiplier! *
                                                5),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius:
                                              BorderRadius.circular(15),
                                          border: Border.all(
                                            color: Color(0xffe2e2e2),
                                          ),
                                        ),
                                        child: TextFormField(
                                            controller: descreption,
                                            maxLength: 400,
                                            onChanged: _onChanged,
                                            style: TextStyle(
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        1.5),
                                            decoration: new InputDecoration(
                                              counterText: '${charLength}/400',
                                              border: InputBorder.none,
                                              hintText: getLang(context,
                                                  "Issue or any other remarks"),
                                              hintStyle: TextStyle(
                                                  color: Color(0xffE2e2e2),
                                                  fontSize: SizeConfig
                                                          .textMultiplier! *
                                                      2,
                                                  fontWeight:
                                                      FontWeight.normal),
                                            ),
                                            keyboardType:
                                                TextInputType.multiline,
                                            maxLines: 4)))
                              ]),
                          SizedBox(
                            height: SizeConfig.heightMultiplier! * 3,
                          ),
                          Container(
                            margin: const EdgeInsets.only(left: 15, right: 15),
                            child: Divider(
                              thickness: 1,
                            ),
                          ),
                          Row(
                              mainAxisAlignment: MainAxisAlignment
                                  .start, //Center Row contents horizontally,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                    child: Container(
                                  padding: EdgeInsets.only(
                                      left: SizeConfig.widthMultiplier! * 4),
                                  // color: Colors.red,
                                  // alignment: Alignment.centerLeft,
                                  child: Text(
                                    lang == "en"
                                        ? "Take / Upload Photos"
                                        : "رفع أو أخد صورة",
                                    style: TextStyle(
                                        //color: Colors.black,
                                        fontSize:
                                            SizeConfig.textMultiplier! * 1.5,
                                        fontWeight: FontWeight.bold,
                                        fontFamily: 'Arial'),
                                  ),
                                ))
                              ]),
                          SizedBox(
                            height: SizeConfig.heightMultiplier!,
                          ),
                          Row(
                              mainAxisAlignment: MainAxisAlignment
                                  .center, //Center Row contents horizontally,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: (_image == null)
                                  ? [
                                      Container(
                                        height:
                                            SizeConfig.heightMultiplier! * 15,
                                        width: SizeConfig.widthMultiplier! * 30,
                                        //padding: EdgeInsets.all(4),
                                        decoration: BoxDecoration(
                                          color: Colors.red[100],
                                          borderRadius:
                                              BorderRadius.circular(10),
                                        ),
                                        // alignment: Alignment.center,
                                        child: Column(
                                            mainAxisAlignment: MainAxisAlignment
                                                .center, //Center Row contents horizontally,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Center(
                                                  child: IconButton(
                                                icon: Icon(
                                                    Icons.camera_alt_outlined,
                                                    color: Colors.red,
                                                    size: SizeConfig
                                                            .imageSizeMultiplier! *
                                                        8),
                                                onPressed: getIamg,
                                              ))
                                            ]),
                                      ),
                                      SizedBox(
                                          width: SizeConfig.widthMultiplier! *
                                              1.5),
                                      Container(
                                          height:
                                              SizeConfig.heightMultiplier! * 15,
                                          width:
                                              SizeConfig.widthMultiplier! * 30,
                                          decoration: BoxDecoration(
                                            color: Colors.red[100],
                                            borderRadius:
                                                BorderRadius.circular(10),
                                          ),
                                          child: Column(
                                              mainAxisAlignment: MainAxisAlignment
                                                  .center, //Center Row contents horizontally,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: [
                                                Center(
                                                    child: IconButton(
                                                  icon: Icon(Icons.add_box,
                                                      color: Colors.red,
                                                      size: SizeConfig
                                                              .imageSizeMultiplier! *
                                                          6),
                                                  onPressed: getIamgG,
                                                ))
                                              ])),
                                    ]
                                  : [
                                      Container(
                                        margin: EdgeInsets.only(
                                            top: SizeConfig.heightMultiplier! *
                                                2,
                                            left: SizeConfig.widthMultiplier! *
                                                2.5,
                                            right: SizeConfig.widthMultiplier! *
                                                2.5),
                                        height:
                                            SizeConfig.heightMultiplier! * 25,
                                        width: SizeConfig.widthMultiplier! * 55,
                                        decoration: BoxDecoration(
                                          image: DecorationImage(
                                              image: FileImage(_image!),
                                              fit: BoxFit.fill),
                                          // color: Colors.red,
                                          borderRadius:
                                              BorderRadius.circular(10),
                                          border: Border.all(
                                            color: Color(0xffe2e2e2),
                                          ),
                                        ),
                                      ),
                                      Container(
                                        margin: EdgeInsets.only(
                                            top: SizeConfig.heightMultiplier! *
                                                2,
                                            left: SizeConfig.widthMultiplier!,
                                            right: SizeConfig.widthMultiplier! *
                                                2.5),
                                        height:
                                            SizeConfig.heightMultiplier! * 30,
                                        width: SizeConfig.widthMultiplier! * 20,
                                        decoration: BoxDecoration(
                                          // color: Colors.red,
                                          borderRadius:
                                              BorderRadius.circular(10),
                                        ),
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment
                                              .center, //Center Row contents horizontally,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Container(
                                              height:
                                                  SizeConfig.heightMultiplier! *
                                                      8,
                                              width:
                                                  SizeConfig.widthMultiplier! *
                                                      18,
                                              //padding: EdgeInsets.all(4),
                                              decoration: BoxDecoration(
                                                color: Colors.red[100],
                                                borderRadius:
                                                    BorderRadius.circular(5),
                                              ),
                                              // alignment: Alignment.center,
                                              child: Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .center, //Center Row contents horizontally,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: [
                                                    Center(
                                                        child: IconButton(
                                                      padding: EdgeInsets.zero,
                                                      icon: Icon(
                                                          Icons
                                                              .camera_alt_outlined,
                                                          color: Colors.red,
                                                          size: SizeConfig
                                                                  .imageSizeMultiplier! *
                                                              8),
                                                      onPressed: getIamg,
                                                    ))
                                                  ]),
                                            ),
                                            SizedBox(
                                              height:
                                                  SizeConfig.heightMultiplier!,
                                            ),
                                            Container(
                                              height:
                                                  SizeConfig.heightMultiplier! *
                                                      8,
                                              width:
                                                  SizeConfig.widthMultiplier! *
                                                      18,
                                              //padding: EdgeInsets.all(4),
                                              decoration: BoxDecoration(
                                                color: Colors.red[100],
                                                borderRadius:
                                                    BorderRadius.circular(5),
                                              ),
                                              // alignment: Alignment.center,
                                              child: Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .center, //Center Row contents horizontally,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: [
                                                    Center(
                                                        child: IconButton(
                                                      padding: EdgeInsets.zero,
                                                      icon: Icon(Icons.add_box,
                                                          color: Colors.red,
                                                          size: SizeConfig
                                                                  .imageSizeMultiplier! *
                                                              6),
                                                      onPressed: getIamgG,
                                                    ))
                                                  ]),
                                            ),
                                            SizedBox(
                                              height:
                                                  SizeConfig.heightMultiplier!,
                                            ),
                                            Container(
                                              height:
                                                  SizeConfig.heightMultiplier! *
                                                      8,
                                              width:
                                                  SizeConfig.widthMultiplier! *
                                                      18,
                                              //padding: EdgeInsets.all(4),
                                              decoration: BoxDecoration(
                                                color: Colors.red[100],
                                                borderRadius:
                                                    BorderRadius.circular(5),
                                              ),
                                              // alignment: Alignment.center,
                                              child: Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .center, //Center Row contents horizontally,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: [
                                                    Center(
                                                        child: IconButton(
                                                      padding: EdgeInsets.zero,
                                                      icon: Icon(Icons.delete,
                                                          color: Colors.red,
                                                          size: SizeConfig
                                                                  .imageSizeMultiplier! *
                                                              6),
                                                      onPressed: () {
                                                        setState(() {
                                                          _image = null;
                                                        });
                                                      },
                                                    ))
                                                  ]),
                                            ),
                                          ],
                                        ),
                                      )
                                    ]),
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
                        ))),
                  ),
          ),
        ),
      ),
    );
  }
}
