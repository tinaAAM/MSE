import 'dart:io';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:camera/camera.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'dart:ui' as ui;
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:mse/API/addressCityApi.dart';
import 'package:mse/API/cropApi.dart';
import 'package:mse/Dash.dart';

import 'package:mse/agriMenu.dart';
import 'package:mse/applocal.dart';
import 'package:mse/classe/addressCity.dart';
import 'package:mse/classe/cropClass.dart';
import 'package:mse/closedart.dart';
import 'package:mse/config.dart';
import 'package:mse/main.dart';
import 'package:readmore/readmore.dart';
import 'package:flutter_holo_date_picker/flutter_holo_date_picker.dart';
import 'package:http/http.dart' as http;
import 'dart:io';
import 'dart:convert';

class cropDD extends StatefulWidget {
  const cropDD({Key? key}) : super(key: key);

  @override
  _cropDDState createState() => _cropDDState();
}

class _cropDDState extends State<cropDD> {
  bool _absorbing = false;
  final GlobalKey dropdownKey = GlobalKey();
  final GlobalKey dropdownKey1 = GlobalKey();
  // DateTime? _selectedDate;
  String? _chosenValue;
  CameraDescription? camera;

  late Future<void> _initializeControllerFuture;
  var _value = 1;
  var _valueFertiliser = 1;
  bool cameraOn = false;
  TextEditingController name1 = TextEditingController();
  TextEditingController name2 = TextEditingController();
  TextEditingController name3 = TextEditingController();

  String? selectedValue;
  String? selectedValue1;

  bool downList = true;
  //DateTime selectedDatePlanted = DateTime.now();
  TextEditingController _Datecontroller = TextEditingController();
  TextEditingController descreption = TextEditingController();
  //var dateFormat = DateFormat('dd/MM/yyyy');
  // value set to false
  bool _value1 = true;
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
  }

  Future getIamgG() async {
    final image = await imagePicker.pickImage(source: ImageSource.gallery);
    setState(() {
      _image = File(image!.path);
    });
  }

  //===========================location

  String location = 'Null, Press Button';
  String Address = 'search';

  Future<void> GetAddressFromLatLong(Position position) async {
    List<Placemark> placemarks =
        await placemarkFromCoordinates(position.latitude, position.longitude);
    print(placemarks);
    Placemark place = placemarks[0];
    Address =
        '${place.street}, ${place.subLocality}, ${place.locality}, ${place.postalCode}, ${place.country}';
    setState(() {
      name1.text = place.postalCode!;
      name2.text = place.subLocality!;
      name3.text = place.locality!;
      print("Im here${Address}");
    });
  }

  Future<Position> _getGeoLocationPosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Test if location services are enabled.
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      // Location services are not enabled don't continue
      // accessing the position and request users of the
      // App to enable the location services.
      await Geolocator.openLocationSettings();
      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      // Permissions are denied forever, handle appropriately.
      return Future.error(
          'Location permissions are permanently denied, we cannot request permissions.');
    }

    // When we reach here, permissions are granted and we can
    // continue accessing the position of the device.
    return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.bestForNavigation);
  }

  var lang;
  List<CropClass> crop = [];
  List<AddressCities> addressCities = [];
  bool loaded = false;
  var outputFormat = DateFormat('yyyy-mm-dd');
  DateTime _selectedDate = DateTime.now();
  @override
  initState() {
    // TODO: implement initState

    setState(() {
      lang = mySharedPreferences!.getString('lang');
      CropApi().fetchCrop().then((value) {
        if (value.length > 0) {
          for (int i = 0; i < value.length; i++) {
            if (value[i] != null) {
              crop.add(value[i]);
              print("crop ${crop[i].cropengname}");
            }
          }
        }
        AddressCityApi().fetchCities().then(((value) {
          if (value.length > 0) {
            for (int i = 0; i < value.length; i++) {
              if (value[i] != null) {
                addressCities.add(value[i]);
                // print("crop ${crop[i].cropengname}");
              }
            }
          }
          setState(() {
            loaded = true;
          });
        }));
      });
    });
    super.initState();
  }

  @override
  void dispose() {
    // Dispose of the controller when the widget is disposed.

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: new closeDart(context).onBackPressed,
      child: Scaffold(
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
                        descreption.text.length > 0 &&
                        selectedValue1 != null) {
                      print("token $token");
                      Map<String, String> headers = {
                        "Content-Type": "multipart/form-data",
                        "TRONGATETOKEN": token!
                      }; // ignore this headers if there is no authentication
// string to uri

                      var request = http.MultipartRequest(
                          "POST",
                          Uri.parse(
                              "http://mse.mahgoubsons.com/agricultural_crop_disease_diagnostics/create_agricultural_crop_disease_diagnostics_api"));
                      //["crop required","city required","date_planted required","fertiliser_used required","chemicals_used required","description required","address_description required"]

                      // ["crop required","city required","date_planted required","fertiliser_used required","chemicals_used required","address_description required"]
                      request.fields['crop'] =
                          crop[int.parse(selectedValue!) - 1].cropcode;

                      request.fields['city'] =
                          addressCities[int.parse(selectedValue1!) - 1].id;

                      request.fields['date_planted'] =
                          outputFormat.format(_selectedDate);
                      request.fields['description'] = descreption.text;
                      request.fields['fertiliser_used'] =
                          _valueFertiliser.toString();
                      request.fields['chemicals_used'] = _value.toString();
                      request.fields['address_description'] = descreption.text;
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
                          print("resJson ${resJson.toString()} ");
                        });
                        print(
                            "upload picture ${response.statusCode} body ${response.body}");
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
                                  builder: (context) => AgriMenue()));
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
                            getLang(context, "Crop Disease Diagnostic"),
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
        body: SingleChildScrollView(
          physics: AlwaysScrollableScrollPhysics(),
          child: AbsorbPointer(
            absorbing: _absorbing,
            child: loaded
                ? Container(
                    margin: EdgeInsets.only(
                      left: SizeConfig.widthMultiplier! * 4,
                      right: SizeConfig.widthMultiplier! * 4,
                      bottom: SizeConfig.heightMultiplier!,
                    ),
                    width: SizeConfig.widthMultiplier! * 100,
                    height: SizeConfig.heightMultiplier! * 220,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment
                          .start, //Center Column contents vertically,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(
                          height: SizeConfig.heightMultiplier! * 5,
                        ),
                        /*    Row(
                          mainAxisAlignment: MainAxisAlignment
                              .start, //Center Row contents horizontally,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                                child: Container(
                              padding: EdgeInsets.only(
                                  left: SizeConfig.widthMultiplier! * 3),
                              //  color: Colors.red,
                              // alignment: Alignment.centerLeft,
                              child: Text(
                                getLang(context, "Company 1"),
                                style: TextStyle(
                                    color: Colors.black,
                                    fontSize: SizeConfig.textMultiplier! * 2.5,
                                    fontWeight: FontWeight.bold,
                                    fontFamily: 'Arial'),
                              ),
                            ))
                          ]),
                      SizedBox(
                        height: SizeConfig.heightMultiplier! * 2,
                      ),
                      Row(
                          mainAxisAlignment: MainAxisAlignment
                              .start, //Center Row contents horizontally,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                                child: Directionality(
                                    //textDirection: TextDirection.LTR,
                                    textDirection: ui.TextDirection.rtl,
                                    child: Container(
                                        // color: Colors.red,
                                        margin: EdgeInsets.only(
                                            left:
                                                SizeConfig.widthMultiplier! * 3,
                                            right: SizeConfig.widthMultiplier! *
                                                3),
                                        child: ReadMoreText(
                                          'Lorem ipsum, or lipsum as it is sometimes known, is dummy text used in laying out print, graphic or web designs.Lorem ipsum, or lipsum as it is sometimes known, is dummy text used in laying out print, graphic or web designs.',
                                          trimLines: 2,
                                          colorClickableText: Colors.black,
                                          textAlign: TextAlign.justify,
                                          textDirection: ui.TextDirection.rtl,
                                          trimMode: TrimMode.Line,
                                          trimCollapsedText: 'Show more',
                                          trimExpandedText: 'Show less',
                                          style: TextStyle(
                                              fontSize:
                                                  SizeConfig.textMultiplier! *
                                                      2,
                                              fontWeight: FontWeight.normal,
                                              color: Colors.black),
                                          moreStyle: TextStyle(
                                              fontSize:
                                                  SizeConfig.textMultiplier! *
                                                      2,
                                              fontWeight: FontWeight.normal,
                                              color: Colors.red),
                                          lessStyle: TextStyle(
                                              fontSize:
                                                  SizeConfig.textMultiplier! *
                                                      2,
                                              fontWeight: FontWeight.normal,
                                              color: Colors.red),
                                        ))))
                          ]),*/
                        SizedBox(
                          height: SizeConfig.heightMultiplier! * 2,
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
                                //alignment: Alignment.centerLeft,
                                child: Text(
                                  getLang(context, "Crop*"),
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontSize:
                                          SizeConfig.textMultiplier! * 2.5,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: 'Arial'),
                                ),
                              ))
                            ]),
                        SizedBox(
                          height: SizeConfig.heightMultiplier! * 1.5,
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
                                        dropdownWidth:
                                            SizeConfig.widthMultiplier! * 80,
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
                                                overflow: TextOverflow.ellipsis,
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
                                                        : item.croparaname,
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
                                                ))
                                            .toList(),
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
                                            element
                                                .visitChildElements((element) {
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
                        SizedBox(
                          height: SizeConfig.heightMultiplier! * 3,
                        ),
                        /* Row(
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
                            getLang(context, "Seeds Name"),
                            style: TextStyle(
                                color: Colors.black,
                                fontSize: SizeConfig.textMultiplier! * 2.5,
                                fontWeight: FontWeight.bold,
                                fontFamily: 'Arial'),
                          ),
                        ))
                      ]),
                  Container(
                    height: SizeConfig.heightMultiplier! * 7,
                    margin: EdgeInsets.only(
                        left: SizeConfig.widthMultiplier! * 2.5,
                        right: SizeConfig.widthMultiplier! * 2.5),
                    padding: EdgeInsets.only(
                        left: SizeConfig.widthMultiplier! * 5,
                        right: SizeConfig.widthMultiplier! * 5),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(
                        color: Color(0xff707070),
                      ),
                    ),
                    child: DropdownButton2(
                      isExpanded: true,
                      underline: SizedBox.shrink(),
                      hint: Row(
                        children: [
                          SizedBox(
                            width: 4,
                          ),
                          Expanded(
                            child: Text(
                              getLang(context, 'Select'),
                              style: TextStyle(
                                  color: Color(0xff707070),
                                  fontSize: SizeConfig.textMultiplier! * 2,
                                  fontWeight: FontWeight.normal),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      items: items
                          .map((item) => DropdownMenuItem<String>(
                                value: item,
                                child: Text(
                                  item,
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xff707070),
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ))
                          .toList(),
                      value: selectedValue,
                      onChanged: (value) {
                        setState(() {
                          selectedValue = value as String;
                        });
                      },
                      icon: RotatedBox(
                        quarterTurns: lang == 'en' ? 1 : 3,
                        child: Icon(
                          Icons.arrow_forward_ios_sharp,
                          size: SizeConfig.imageSizeMultiplier! * 3,
                          color: Colors.black,
                        ),
                      ),
                      dropdownMaxHeight: 200,
                      //  dropdownWidth: 200,
                      dropdownPadding: null,
                      dropdownDecoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        //color: Colors.redAccent,
                      ),
                      dropdownElevation: 8,
                      scrollbarRadius: const Radius.circular(40),
                      scrollbarThickness: 6,
                      scrollbarAlwaysShow: true,
                      //  offset: const Offset(-20, 0),
                    ),
                  ),
                  */

                        Row(
                            mainAxisAlignment: MainAxisAlignment
                                .start, //Center Row contents horizontally,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(
                                child: InkWell(
                                  child: Container(
                                    padding: EdgeInsets.only(
                                        left: SizeConfig.widthMultiplier! * 4),
                                    // color: Colors.red,
                                    alignment: Alignment.centerLeft,
                                    child: Row(
                                      children: [
                                        Text(
                                          getLang(context, "Location"),
                                          style: TextStyle(
                                              color: Colors.black,
                                              fontSize:
                                                  SizeConfig.textMultiplier! *
                                                      2.5,
                                              fontWeight: FontWeight.bold,
                                              fontFamily: 'Arial'),
                                        ),
                                        SizedBox(
                                          width:
                                              SizeConfig.widthMultiplier! * 2,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ]),
                        SizedBox(
                          height: SizeConfig.heightMultiplier! * 1.5,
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
                                        dropdownWidth:
                                            SizeConfig.widthMultiplier! * 80,
                                        key: dropdownKey1,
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
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                          ],
                                        ),
                                        items: addressCities
                                            .map((item) =>
                                                DropdownMenuItem<String>(
                                                  value: item.id,
                                                  child: Text(
                                                    lang == 'en'
                                                        ? item.name_en
                                                        : item.name_ar,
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
                                                ))
                                            .toList(),
                                        value: selectedValue1,
                                        onChanged: (value) {
                                          setState(() {
                                            setState(() {
                                              selectedValue1 = value as String;
                                              print(
                                                  " selectedValue ${selectedValue1}");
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
                                    dropdownKey1.currentContext!
                                        .visitChildElements((element) {
                                      if (element.widget != null &&
                                          element.widget is Semantics) {
                                        element.visitChildElements((element) {
                                          if (element.widget != null &&
                                              element.widget is Actions) {
                                            element
                                                .visitChildElements((element) {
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
                        /*
                                        if (Address != "search")
                                          Icon(
                                            Icons.location_on,
                                            size: SizeConfig
                                                    .imageSizeMultiplier! *
                                                5,
                                            color: Colors.red,
                                          ),
                                        if (Address != "search")
                                          Text(
                                            getLang(context,
                                                "tap to get the current location"),
                                            style: TextStyle(
                                                color: Colors.red,
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        1.2,
                                                fontWeight: FontWeight.bold,
                                                fontFamily: 'Arial'),
                                          ),
                                      ]),
                                    ),
                                    onTap: () async {
                                      Position position =
                                          await _getGeoLocationPosition();
                                      location =
                                          'Lat: ${position.latitude} , Long: ${position.longitude}';
                                      GetAddressFromLatLong(position);
                                    }),
                              ),
                            ]),
                        SizedBox(
                          height: SizeConfig.heightMultiplier! * 1.5,
                        ),
                        Row(
                            mainAxisAlignment: MainAxisAlignment
                                .center, //Center Row contents horizontally,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: (Address == "search")
                                ? [
                                    Expanded(
                                      child: InkWell(
                                          child: Container(
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    7,
                                            margin: EdgeInsets.only(
                                                left: SizeConfig
                                                        .widthMultiplier! *
                                                    2.5,
                                                right: SizeConfig
                                                        .widthMultiplier! *
                                                    2.5),
                                            padding: EdgeInsets.only(
                                                left: SizeConfig
                                                        .widthMultiplier! *
                                                    5,
                                                right: SizeConfig
                                                        .widthMultiplier! *
                                                    5),
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius:
                                                  BorderRadius.circular(15),
                                              border: Border.all(
                                                color: Color(0xff707070),
                                              ),
                                            ),
                                            child: Row(children: [
                                              Text(
                                                getLang(context, "Search"),
                                                style: TextStyle(
                                                    color: Color(0xff707071),
                                                    fontSize: SizeConfig
                                                            .textMultiplier! *
                                                        2.2,
                                                    fontWeight:
                                                        FontWeight.normal,
                                                    fontFamily: 'Arial'),
                                              ),
                                              Spacer(),
                                              Icon(
                                                Icons.location_on,
                                                size: SizeConfig
                                                        .imageSizeMultiplier! *
                                                    3,
                                                color: Colors.black,
                                              ),
                                            ]),
                                          ),
                                          onTap: () async {
                                            Position position =
                                                await _getGeoLocationPosition();
                                            location =
                                                'Lat: ${position.latitude} , Long: ${position.longitude}';
                                            GetAddressFromLatLong(position);
                                          }),
                                    )
                                  ]
                                : [
                                    Expanded(
                                      child: Container(
                                        margin: EdgeInsets.only(left: 8),
                                        padding: EdgeInsets.only(
                                            left:
                                                SizeConfig.widthMultiplier! * 2,
                                            right: SizeConfig.widthMultiplier! *
                                                2),
                                        height:
                                            SizeConfig.heightMultiplier! * 8,
                                        // width: SizeConfig.widthMultiplier! * 90,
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
                                        child: TextField(
                                          controller: name1,
                                          textAlignVertical:
                                              TextAlignVertical.center,
                                          //   textAlign:
                                          //      lang == 'ar' ? TextAlign.right : TextAlign.left,
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! * 2,
                                          ),
                                          decoration: InputDecoration(
                                            hintStyle: TextStyle(
                                              color: Color(0xffC1C1C1),
                                              fontSize:
                                                  SizeConfig.textMultiplier! *
                                                      2,
                                              fontFamily: "Arial",
                                              fontWeight: FontWeight.normal,
                                            ),
                                            border: InputBorder.none,
                                            hintText:
                                                "${getLang(context, "Area")}",
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: SizeConfig.widthMultiplier!,
                                    ),
                                    Expanded(
                                        child: Container(
                                      padding: EdgeInsets.only(
                                          left: SizeConfig.widthMultiplier! * 2,
                                          right:
                                              SizeConfig.widthMultiplier! * 2),
                                      height: SizeConfig.heightMultiplier! * 8,
                                      //  width: SizeConfig.widthMultiplier! * 90,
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
                                      child: TextField(
                                        controller: name2,
                                        textAlignVertical:
                                            TextAlignVertical.center,
                                        //  textAlign:
                                        //     lang == 'ar' ? TextAlign.right : TextAlign.left,
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontSize:
                                              SizeConfig.textMultiplier! * 2,
                                        ),
                                        decoration: InputDecoration(
                                          hintStyle: TextStyle(
                                            color: Color(0xffC1C1C1),
                                            fontSize:
                                                SizeConfig.textMultiplier! * 2,
                                            fontFamily: "Arial",
                                            fontWeight: FontWeight.normal,
                                          ),
                                          border: InputBorder.none,
                                          hintText:
                                              "${getLang(context, "Block")}",
                                        ),
                                      ),
                                    )),
                                    SizedBox(
                                      width: SizeConfig.widthMultiplier!,
                                    ),
                                    Expanded(
                                      child: Container(
                                        margin: EdgeInsets.only(right: 8),
                                        padding: EdgeInsets.only(
                                            left:
                                                SizeConfig.widthMultiplier! * 2,
                                            right: SizeConfig.widthMultiplier! *
                                                2),
                                        height:
                                            SizeConfig.heightMultiplier! * 8,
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
                                        child: TextField(
                                          controller: name3,
                                          textAlignVertical:
                                              TextAlignVertical.center,
                                          //  textAlign:
                                          //       lang == 'ar' ? TextAlign.right : TextAlign.left,
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! * 2,
                                          ),
                                          decoration: InputDecoration(
                                            hintStyle: TextStyle(
                                              color: Color(0xffC1C1C1),
                                              fontSize:
                                                  SizeConfig.textMultiplier! *
                                                      2,
                                              fontFamily: "Arial",
                                              fontWeight: FontWeight.normal,
                                            ),
                                            border: InputBorder.none,
                                            hintText:
                                                "${getLang(context, "City")}",
                                          ),
                                        ),
                                      ),
                                    )
                                  ]),
                      */
                        SizedBox(
                          height: SizeConfig.heightMultiplier! * 3,
                        ),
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
                                      getLang(context, "Date Planted (Cal)"),
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontSize:
                                              SizeConfig.textMultiplier! * 2.5,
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
                                initialDate: DateTime.now(),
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
                                      fontSize: SizeConfig.textMultiplier! * 2),
                                  dividerColor: Color(0xff707071),
                                ),
                              ),
                            ),
                          ]),
                        ),
                        SizedBox(
                          height: SizeConfig.heightMultiplier!,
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
                                  flex: 3,
                                  child: Container(
                                    padding: EdgeInsets.only(
                                        left: SizeConfig.widthMultiplier! * 4),
                                    // color: Colors.red,
                                    // alignment: Alignment.centerLeft,
                                    child: Text(
                                      getLang(context, "Fertiliser  Used"),
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontSize:
                                              SizeConfig.textMultiplier! * 2.5,
                                          fontWeight: FontWeight.bold,
                                          fontFamily: 'Arial'),
                                    ),
                                  )),
                              Expanded(
                                  flex: 3,
                                  child: Container(
                                      padding: EdgeInsets.only(
                                          left:
                                              SizeConfig.widthMultiplier! * 4),
                                      margin: EdgeInsets.only(
                                          left:
                                              SizeConfig.widthMultiplier! * 2.5,
                                          right: SizeConfig.widthMultiplier! *
                                              2.5),
                                      alignment: Alignment.centerRight,
                                      child: Row(
                                        children: [
                                          Container(
                                            width:
                                                SizeConfig.widthMultiplier! * 3,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    5,
                                            child: Radio(
                                              value: 1,
                                              groupValue: _valueFertiliser,
                                              activeColor: Color(0xFF707070),
                                              onChanged: (value) {
                                                setState(() {
                                                  _valueFertiliser = 1;
                                                });
                                              },
                                            ),
                                          ),
                                          InkWell(
                                            child: Container(
                                              alignment: Alignment.center,
                                              width:
                                                  SizeConfig.widthMultiplier! *
                                                      10,
                                              height:
                                                  SizeConfig.heightMultiplier! *
                                                      5,
                                              child: Text(
                                                getLang(context, "Yes"),
                                                style: TextStyle(
                                                    color: Colors.black,
                                                    fontSize: SizeConfig
                                                            .textMultiplier! *
                                                        2,
                                                    fontWeight:
                                                        FontWeight.normal,
                                                    fontFamily: 'Arial'),
                                              ),
                                            ),
                                            onTap: () {
                                              setState(() {
                                                _valueFertiliser = 1;
                                              });
                                            },
                                          ),
                                          Spacer(),
                                          Container(
                                            width:
                                                SizeConfig.widthMultiplier! * 3,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    5,
                                            child: Radio(
                                              value: 0,
                                              groupValue: _valueFertiliser,
                                              activeColor: Color(0xFF707070),
                                              onChanged: (value) {
                                                setState(() {
                                                  _valueFertiliser = 0;
                                                  // downList = true;
                                                });
                                              },
                                            ),
                                          ),
                                          InkWell(
                                            child: Container(
                                              alignment: Alignment.center,
                                              width:
                                                  SizeConfig.widthMultiplier! *
                                                      10,
                                              height:
                                                  SizeConfig.heightMultiplier! *
                                                      5,
                                              child: Text(
                                                getLang(context, "No"),
                                                style: TextStyle(
                                                    color: Colors.black,
                                                    fontSize: SizeConfig
                                                            .textMultiplier! *
                                                        2,
                                                    fontWeight:
                                                        FontWeight.normal,
                                                    fontFamily: 'Arial'),
                                              ),
                                            ),
                                            onTap: () {
                                              setState(() {
                                                _valueFertiliser = 0;
                                                // downList = true;
                                              });
                                            },
                                          )
                                        ],
                                      )))
                            ]),
                        SizedBox(
                          height: SizeConfig.heightMultiplier! * 2,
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
                                flex: 3,
                                child: Opacity(
                                    opacity: _value == 1 ? 1 : 0.5,
                                    child: Container(
                                      padding: EdgeInsets.only(
                                          left:
                                              SizeConfig.widthMultiplier! * 4),
                                      // color: Colors.red,
                                      // alignment: Alignment.centerLeft,
                                      child: Text(
                                        getLang(context, "Chemicals Used"),
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    2.5,
                                            fontWeight: FontWeight.bold,
                                            fontFamily: 'Arial'),
                                      ),
                                    )),
                              ),
                              Expanded(
                                  flex: 3,
                                  child: Container(
                                      padding: EdgeInsets.only(
                                          left:
                                              SizeConfig.widthMultiplier! * 4),
                                      margin: EdgeInsets.only(
                                          left:
                                              SizeConfig.widthMultiplier! * 2.5,
                                          right: SizeConfig.widthMultiplier! *
                                              2.5),
                                      alignment: Alignment.centerRight,
                                      child: Row(
                                        children: [
                                          Container(
                                            width:
                                                SizeConfig.widthMultiplier! * 3,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    5,
                                            child: Radio(
                                              value: 1,
                                              groupValue: _value,
                                              activeColor: Color(0xFF707070),
                                              onChanged: (value) {
                                                setState(() {
                                                  _value = 1;
                                                });
                                              },
                                            ),
                                          ),
                                          InkWell(
                                            child: Container(
                                              alignment: Alignment.center,
                                              width:
                                                  SizeConfig.widthMultiplier! *
                                                      10,
                                              height:
                                                  SizeConfig.heightMultiplier! *
                                                      5,
                                              child: Text(
                                                getLang(context, "Yes"),
                                                style: TextStyle(
                                                    color: Colors.black,
                                                    fontSize: SizeConfig
                                                            .textMultiplier! *
                                                        2,
                                                    fontWeight:
                                                        FontWeight.normal,
                                                    fontFamily: 'Arial'),
                                              ),
                                            ),
                                            onTap: () {
                                              setState(() {
                                                _value = 1;
                                              });
                                            },
                                          ),
                                          Spacer(),
                                          Container(
                                            width:
                                                SizeConfig.widthMultiplier! * 3,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    5,
                                            child: Radio(
                                              value: 0,
                                              groupValue: _value,
                                              activeColor: Color(0xFF707070),
                                              onChanged: (value) {
                                                setState(() {
                                                  _value = 0;
                                                  downList = true;
                                                });
                                              },
                                            ),
                                          ),
                                          InkWell(
                                            child: Container(
                                              alignment: Alignment.center,
                                              width:
                                                  SizeConfig.widthMultiplier! *
                                                      10,
                                              height:
                                                  SizeConfig.heightMultiplier! *
                                                      5,
                                              child: Text(
                                                getLang(context, "No"),
                                                style: TextStyle(
                                                    color: Colors.black,
                                                    fontSize: SizeConfig
                                                            .textMultiplier! *
                                                        2,
                                                    fontWeight:
                                                        FontWeight.normal,
                                                    fontFamily: 'Arial'),
                                              ),
                                            ),
                                            onTap: () {
                                              setState(() {
                                                _value = 0;
                                                downList = true;
                                              });
                                            },
                                          )
                                        ],
                                      )))
                            ]),
                        /*
                  Opacity(
                      opacity: _value == 1 ? 1 : 0.5,
                      child: Stack(clipBehavior: Clip.none, children: [
                        Row(children: [
                          Expanded(
                            child: InkWell(
                                child: Container(
                                    alignment: Alignment.centerLeft,
                                    height: SizeConfig.heightMultiplier! * 7,
                                    margin: EdgeInsets.only(
                                        left: SizeConfig.widthMultiplier! * 2.5,
                                        right:
                                            SizeConfig.widthMultiplier! * 2.5),
                                    padding: EdgeInsets.only(
                                        left: SizeConfig.widthMultiplier! * 5,
                                        right: SizeConfig.widthMultiplier! * 5),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(15),
                                      border: Border.all(
                                        color: Color(0xff707070),
                                      ),
                                    ),
                                    child: Row(children: [
                                      Text(
                                        getLang(context, "Select"),
                                        style: TextStyle(
                                            color: Color(0xff707071),
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    2.2,
                                            fontWeight: FontWeight.normal,
                                            fontFamily: 'Arial'),
                                      ),
                                      Spacer(),
                                      RotatedBox(
                                        quarterTurns: lang == "en" ? 1 : 3,
                                        child: Icon(
                                          Icons.arrow_forward_ios_sharp,
                                          size:
                                              SizeConfig.imageSizeMultiplier! *
                                                  3,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ])),
                                onTap: () {
                                  setState(() {
                                    if (_value == 1) {
                                      downList = downList ? false : true;
                                      print(downList);
                                    }
                                    //  showPopUpMenuAtPosition(
                                    //   context);
                                  });
                                }),
                          ),
                        ]),
                      ])),
                 */
                        SizedBox(
                          height: SizeConfig.heightMultiplier! * 3,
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
                                  getLang(context, "Description"),
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontSize:
                                          SizeConfig.textMultiplier! * 2.5,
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
                            children: [
                              Expanded(
                                  child: Container(
                                      margin: EdgeInsets.only(
                                        left: SizeConfig.widthMultiplier! * 2.5,
                                        right:
                                            SizeConfig.widthMultiplier! * 2.5,
                                      ),
                                      padding: EdgeInsets.only(
                                          bottom: SizeConfig.heightMultiplier! *
                                              2.5,
                                          left: SizeConfig.widthMultiplier! * 5,
                                          right:
                                              SizeConfig.widthMultiplier! * 5),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(15),
                                        border: Border.all(
                                          color: Color(0xffe2e2e2),
                                        ),
                                      ),
                                      child: TextFormField(
                                          controller: descreption,
                                          maxLength: 400,
                                          onChanged: _onChanged,
                                          decoration: new InputDecoration(
                                            counterText: '${charLength}/400',
                                            border: InputBorder.none,
                                            hintText: getLang(context,
                                                "Issue or any other remarks"),
                                            hintStyle: TextStyle(
                                                color: Color(0xffE2e2e2),
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        2,
                                                fontWeight: FontWeight.normal),
                                          ),
                                          keyboardType: TextInputType.multiline,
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
                                  getLang(
                                      context, "Take / Upload Photos of crop"),
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontSize:
                                          SizeConfig.textMultiplier! * 2.5,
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
                                      height: SizeConfig.heightMultiplier! * 15,
                                      width: SizeConfig.widthMultiplier! * 30,
                                      //padding: EdgeInsets.all(4),
                                      decoration: BoxDecoration(
                                        color: Colors.red[100],
                                        borderRadius: BorderRadius.circular(10),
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
                                        width:
                                            SizeConfig.widthMultiplier! * 1.5),
                                    Container(
                                        height:
                                            SizeConfig.heightMultiplier! * 15,
                                        width: SizeConfig.widthMultiplier! * 30,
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
                                          top: SizeConfig.heightMultiplier! * 2,
                                          left:
                                              SizeConfig.widthMultiplier! * 2.5,
                                          right: SizeConfig.widthMultiplier! *
                                              2.5),
                                      height: SizeConfig.heightMultiplier! * 25,
                                      width: SizeConfig.widthMultiplier! * 55,
                                      decoration: BoxDecoration(
                                        image: DecorationImage(
                                            image: FileImage(_image!),
                                            fit: BoxFit.fill),
                                        // color: Colors.red,
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(
                                          color: Color(0xffe2e2e2),
                                        ),
                                      ),
                                    ),
                                    Container(
                                      margin: EdgeInsets.only(
                                          top: SizeConfig.heightMultiplier! * 2,
                                          left: SizeConfig.widthMultiplier!,
                                          right: SizeConfig.widthMultiplier! *
                                              2.5),
                                      height: SizeConfig.heightMultiplier! * 30,
                                      width: SizeConfig.widthMultiplier! * 20,
                                      decoration: BoxDecoration(
                                        // color: Colors.red,
                                        borderRadius: BorderRadius.circular(10),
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
                                            width: SizeConfig.widthMultiplier! *
                                                18,
                                            //padding: EdgeInsets.all(4),
                                            decoration: BoxDecoration(
                                              color: Colors.red[100],
                                              borderRadius:
                                                  BorderRadius.circular(5),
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
                                            width: SizeConfig.widthMultiplier! *
                                                18,
                                            //padding: EdgeInsets.all(4),
                                            decoration: BoxDecoration(
                                              color: Colors.red[100],
                                              borderRadius:
                                                  BorderRadius.circular(5),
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
                                            width: SizeConfig.widthMultiplier! *
                                                18,
                                            //padding: EdgeInsets.all(4),
                                            decoration: BoxDecoration(
                                              color: Colors.red[100],
                                              borderRadius:
                                                  BorderRadius.circular(5),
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
                      ],
                    ))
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
        ),
      ),
    );
    //
  }
}


// A widget that displays the picture taken by the user.


