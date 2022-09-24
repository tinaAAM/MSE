import 'dart:convert';
import 'dart:io';
import 'package:chips_choice_null_safety/chips_choice_null_safety.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:intl/intl.dart';
import 'package:mse/API/addressCityApi.dart';
import 'package:mse/API/cropAPIupdate.dart';
import 'package:mse/API/cropsAPI.dart';
import 'package:mse/Dash.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/services.dart';
import 'package:mse/MSG/errorMsg.dart';
import 'package:mse/UnionRegistration.dart';
import 'package:mse/applocal.dart';
import 'package:mse/classe/Crops.dart';
import 'package:mse/classe/addressCity.dart';
import 'package:mse/classe/cropClassUdateuser.dart';
import 'package:mse/classe/errorMsg.dart';
import 'package:mse/classe/userType.dart';

import 'package:mse/closedart.dart';
import 'package:mse/config.dart';
import 'package:mse/corporateRegister.dart';
import 'package:mse/distributorRegistration.dart';
import 'package:mse/farmerRegistration.dart';
import 'package:mse/govermentRegistration.dart';
import 'package:mse/ngoRegistration.dart';
import 'package:mse/registerCon.dart';
import 'package:mse/registrationDetails.dart';
import 'package:http/http.dart' as http;
import 'package:mse/userFunction/newUser/otpNewuser.dart';
import 'package:readmore/readmore.dart';
import '../../E_comerce.dart';
import '../../applocal.dart';
import '../../classe/cropdiseasesClassUdateuser.dart';
import '../../classe/userType.dart';
import '../../main.dart';
import 'dart:ui' as ui;

class Register extends StatefulWidget {
  const Register({Key? key}) : super(key: key);

  @override
  _RegisterState createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  // late FocusNode mobileFocuse;
  //////===============snake bar
  bool _absorbing = false;

  bool errorFlage = false;
  final GlobalKey<FormFieldState> formFieldKey = GlobalKey();
  final _formKey = GlobalKey<FormState>();
  AutovalidateMode mode = AutovalidateMode.disabled;
  String? lang;
  TextEditingController passwordController = TextEditingController();
  TextEditingController passwordController1 = TextEditingController();
  TextEditingController name1 = TextEditingController();
  TextEditingController name2 = TextEditingController();
  TextEditingController name3 = TextEditingController();
  TextEditingController mobile = TextEditingController();
  TextEditingController mobile2 = TextEditingController();
  bool _passwordVisible = false;
  bool _passwordVisible1 = false;
  bool firstName = true;
  bool farmlocationFlag = true;
  bool farmSizeFlag = true;
  bool secondName = true;
  bool thirdName = true;
  bool userType = true;
  bool City = true;
  bool mobile1 = true;
  bool cropFlage = true;
  bool passwordflage = true;
  bool passwordflag1 = true;
  List<String> tags = [];

  //==================user type
  final GlobalKey dropdownKey = GlobalKey();
  final GlobalKey dropdownKey1 = GlobalKey();
  String? selectedValue;
  String? selectedValue1;
  int index = -1;

  //==================location
  Position? position;
  late String location;
  String Address = "Khartoum";
  String city = "Khartoum";
  bool flagGetLocation = false;
  TextEditingController Area = TextEditingController();
  TextEditingController State = TextEditingController();
  TextEditingController Region = TextEditingController();
  TextEditingController FarmSize = TextEditingController();
  TextEditingController FarmLocation = TextEditingController();

  Future<void> GetAddressFromLatLong(Position position) async {
    List<Placemark> placemarks =
        await placemarkFromCoordinates(position.latitude, position.longitude);
    print(placemarks);
    Placemark place = placemarks[0];

    setState(() {
      Address =
          '${place.street}, ${place.subLocality}, ${place.locality}, ${place.postalCode}, ${place.country},';
      Area.text = place.locality!;
      State.text = place.subLocality!;
      Region.text = place.administrativeArea! +
          place.subAdministrativeArea! +
          place.street!;
      Address = Area.text + "," + State.text + "," + Region.text;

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

//http://mse.mahgoubsons.com/api/get/account_types
  List<UserType> userTypeRecorde = [];

  Future<List<UserType>> fetchuserType() async {
    final response = await http
        .get(Uri.parse('http://mse.mahgoubsons.com/api/get/account_types'));

    if (response.statusCode == 200) {
      setState(() {});
      var values = json.decode(response.body);
      //  print("am here ${values.toString()}");
      if (values.length > 0) {
        for (int i = 0; i < values.length; i++) {
          if (values[i] != null) {
            Map<String, dynamic> map = values[i];
            userTypeRecorde.add(UserType.fromJson(map));

            //   print('store-------${store.length}');
            // print('store-------${store[i].item_name_english}');
          }
        }
      }
      // print(store[1]);
      return userTypeRecorde;
    } else {
      // If the server did not return a 200 OK response,
      // then throw an exception.
      print("token ${response.statusCode}");
      throw Exception('Failed to load ');
    }
  }

  final List<String> error = [];
  late ErrorM errorMsg;
  String description = "";

  Future<List<String>> fetchCreate(String cropDatabaseSave) async {
    print(
        '000000000000000000Adress ${Address} iuyiyiyiyiyiyiyiy(Area.text ++ State.text +  + Region.text)${(Area.text + ',' + State.text + ',' + Region.text)}');
    final response = await http.post(
        Uri.parse('http://mse.mahgoubsons.com/api/create/accounts'),
        body: json.encode(
          {
            "first_name": name1.text,
            "middle_name": name2.text,
            "last_name": name3.text,
            "account_type_id": (index + 1).toString(),
            "mobile_number": mobile.text,
            "password": passwordController.text,
            "password_repeat": passwordController1.text,
            "latitude": flagGetLocation ? position!.latitude : 15.5847880,
            "longitude": flagGetLocation ? position!.longitude : 32.5107380,
            "location_name": Address,
            "farm_location": FarmLocation.text,
            "farm_size": FarmSize.text,
            "crop_farm": cropDatabaseSave,
            //  crop.indexWhere((element) => element == tags.first) + 1,
            "city": selectedValue1
          },
        ));
    print("response.statusCode ${response.statusCode}");
    if (response.statusCode == 200) {
      print("json.decode(response.body) ${response.body}");
      // print(position.latitude);
      Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
              builder: (context) => OtpRequestNewUser(
                    SmsKey: response.body,
                    userName: name1.text,
                    accountType: (index + 1).toString(),
                    firstName: name1.text,
                    secondName: name2.text,
                    thirdName: name3.text,
                    address: Address,
                    mobileNumber: mobile.text,
                    password: passwordController.text,
                    password_repeat: passwordController1.text,
                  )),
          (route) => false);
      return error;
    } else {
      if (response.statusCode == 422) {
        print("json.decode(response.body) ${json.decode(response.body)}");
        setState(() {
          var values = jsonDecode(response.body);
          List<dynamic> map = values;
          errorMsg = ErrorM.fromJson(map);
          errorFlage = true;
          for (int i = 0; i < errorMsg.errors.length; i++) {
            description = description + errorMsg.errors[i] + "\n";
          }
          print("errorFlag $errorFlage length ${error.length}");
          if (description.contains('mobile')) {
            setState(() {
              mobile1 = false;
            });
          }
        });
        return error;
      } else
        throw Exception('Failed to load ');
    }
  }

  List<String> crop = [];
  List<CropdiseasesClassUpdate> cropList = [];
  String cropDatabase = "";
  List<AddressCities> addressCities = [];
  bool loaded = false;

  @override
  void initState() {
    super.initState();

    setState(() {
      lang = mySharedPreferences!.getString('lang');
      //  arabicLanguage = lang == 'ar' ? true : false;
      print("in first step${lang}");
      fetchuserType();
      // position.latitude=15.5847880;
      // mobileFocuse = FocusNode();
    });
    CropApiUpdate().fetchCrop().then((value) {
      setState(() {
        for (int i = 0; i < value.length; i++) {
          cropList.add(value[i]);
          if (lang == 'en')
            crop.add(value[i].cengname);
          else
            crop.add(value[i].caraname);
        }
      });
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
  }

  @override
  void dispose() {
    //  mobileFocuse.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
        key: _formKey,
        autovalidateMode: mode,
        child: WillPopScope(
            onWillPop: new closeDart(context).onBackPressed,
            child: Scaffold(
              bottomSheet: InkWell(
                child: Container(
                  margin: EdgeInsets.symmetric(
                      vertical: SizeConfig.heightMultiplier! * 2,
                      horizontal: SizeConfig.widthMultiplier! * 5),
                  height: SizeConfig.heightMultiplier! * 7,
                  width: SizeConfig.widthMultiplier! * 100,
                  decoration: BoxDecoration(
                    color: Color(0xffEA2127),
                    borderRadius: BorderRadius.circular(40),
                  ),
                  child: Center(
                    child: Text(
                      "${getLang(context, "Continue")}",
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: SizeConfig.textMultiplier! * 2,
                          fontWeight: FontWeight.normal,
                          fontFamily: 'Arial'),
                    ),
                  ),
                ),
                onTap: () {
                  setState(() {
                    description = "";
                  });
                  // fetchCreate();
                  final form = _formKey.currentState;
                  print("selectedValue1 $selectedValue1");
                  form?.validate();
                  if (tags.length == 0) {
                    setState(() {
                      cropFlage = false;
                    });
                  } else {
                    setState(() {
                      cropFlage = true;
                    });
                    for (int i = 0; i < tags.length; i++) {
                      var index = cropList.indexWhere((element) => lang == "en"
                          ? element.cengname == tags[i]
                          : element.caraname == tags[i]);
                      cropDatabase =
                          cropDatabase + cropList[index].id + ",";
                      print(
                          "cropList[index + 1].cropcode ${cropList[index].id}");
                    }
                    print("cropDatabase${cropDatabase}");
                  }
                  if (selectedValue1 != null) {
                    setState(() {
                      City = true;
                    });
                  } else {
                    setState(() {
                      City = false;
                    });
                  }
                  if (index == -1) {
                    setState(() {
                      userType = false;
                    });
                  } else {
                    if (index > -1) {
                      setState(() {
                        userType = true;
                      });
                      print("form!.validate() ${form!.validate()}");
                      if (form.validate()) {
                        form.save();

                        fetchCreate(cropDatabase);
                      }
                    } else {}
                  }
                }, //BoxDecoration
              ),
              body: AbsorbPointer(
                  absorbing: _absorbing,
                  child: SingleChildScrollView(
                    physics: AlwaysScrollableScrollPhysics(),
                    child: Center(
                        child: Container(
                      padding: EdgeInsets.only(
                          top: SizeConfig.heightMultiplier! * 4,
                          left: SizeConfig.widthMultiplier! * 4,
                          right: SizeConfig.widthMultiplier! * 4),
                      width: SizeConfig.widthMultiplier! * 100,
                      height: SizeConfig.heightMultiplier! * 170,
                      decoration: BoxDecoration(
                        //  color: Colors.blue,
                        borderRadius: BorderRadius.circular(18),
                      ),

                      child: Column(
                        children: <Widget>[
                          Flexible(
                            flex: 3,
                            fit: FlexFit.loose,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              //Center Row contents horizontally,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: <Widget>[
                                Container(
                                  /*  padding: EdgeInsets.only(
                            left: SizeConfig.widthMultiplier! * 2,
                            right: SizeConfig.widthMultiplier! * 2),*/
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    //  color: Colors.yellow,
                                  ),

                                  child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      //Center Row contents horizontally,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        SizedBox(
                                          height:
                                              SizeConfig.heightMultiplier! * 6,
                                        ),
                                        Text(
                                          "${getLang(context, "Welcome to")} ",
                                          style: TextStyle(
                                              color: Color(0xff606061),
                                              fontSize:
                                                  SizeConfig.textMultiplier! *
                                                      2,
                                              fontWeight: FontWeight.bold,
                                              fontFamily: "Arial"),
                                        ),
                                        Align(
                                          alignment: lang == 'ar'
                                              ? Alignment.centerRight
                                              : Alignment.centerLeft,
                                          child: Text(
                                            "${getLang(context, "MSE Digital Platform")} ",
                                            style: TextStyle(
                                                color: Color(0xffEA2127),
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        2.5,
                                                fontWeight: FontWeight.bold,
                                                fontFamily: "Arial"),
                                          ),
                                        ),
                                      ]), //BoxDecoration
                                ), //Container
                                //Flexible
                                Spacer(),
                                Expanded(
                                  child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        //  color: Colors.red,
                                      ),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Image.asset(
                                            "assets/registerImage.png",
                                            fit: BoxFit.fill,
                                            width: SizeConfig.widthMultiplier! *
                                                30,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    15,
                                          ),
                                        ],
                                      ) //BoxDecoration
                                      ),
                                ) //Container
                                //Flexible
                              ], //<Widget>[]
                            ),
                            //Row
                          ),
                          SizedBox(
                            height: SizeConfig.heightMultiplier! * 1.5,
                          ),
                          if (errorFlage)
                            Padding(
                              padding: EdgeInsets.only(left: 5),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                //Center Row contents horizontally,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                      child: ReadMoreText(
                                    description,
                                    trimLines: 2,
                                    textAlign: TextAlign.justify,
                                    colorClickableText: Colors.red,
                                    trimMode: TrimMode.Line,
                                    trimCollapsedText: 'Show more',
                                    trimExpandedText: 'Show less',
                                    style: TextStyle(
                                        fontSize:
                                            SizeConfig.textMultiplier! * 1.2,
                                        fontWeight: FontWeight.normal,
                                        color: Colors.red),
                                    moreStyle: TextStyle(
                                        fontSize:
                                            SizeConfig.textMultiplier! * 1.2,
                                        fontWeight: FontWeight.normal,
                                        color: Colors.red),
                                    lessStyle: TextStyle(
                                        fontSize:
                                            SizeConfig.textMultiplier! * 1.2,
                                        fontWeight: FontWeight.normal,
                                        color: Colors.red),
                                  ))
                                ],
                              ),
                            ),
                          SizedBox(
                            height: SizeConfig.heightMultiplier! * 1.5,
                          ),
                          //Flexible
                          Flexible(
                            flex: 1,
                            fit: FlexFit.loose,
                            child: Container(
                              width: SizeConfig.widthMultiplier! * 100,

                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                // color: Colors.white
                              ),
                              child: Text(
                                "${getLang(context, "Register to continue")}",
                                style: TextStyle(
                                    color: Color(0xff606061),
                                    fontSize: SizeConfig.textMultiplier! * 1.5,
                                    fontWeight: FontWeight.bold,
                                    fontFamily: "Arial"),
                              ), //BoxDecoration
                            ), //Container
                          ),

                          SizedBox(
                            height: SizeConfig.heightMultiplier!,
                          ), //
                          Flexible(
                            flex: 1,
                            fit: FlexFit.loose,
                            child: Container(
                                padding: EdgeInsets.zero,
                                height: SizeConfig.heightMultiplier! * 8,
                                width: SizeConfig.widthMultiplier! * 100,
                                child: Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    //Center Row contents horizontally,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Container(
                                          padding: EdgeInsets.only(
                                              left:
                                                  SizeConfig.widthMultiplier! *
                                                      2,
                                              right:
                                                  SizeConfig.widthMultiplier! *
                                                      2),
                                          height:
                                              SizeConfig.heightMultiplier! * 8,
                                          // width: SizeConfig.widthMultiplier! * 90,
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            border: Border.all(
                                                color: firstName
                                                    ? const Color(0xffD5D3D3)
                                                    : Colors.red,
                                                // set border color
                                                width: 1.5),
                                            // set border width
                                            borderRadius: const BorderRadius
                                                    .all(
                                                Radius.circular(
                                                    10.0)), // set rounded corner radius
                                          ),
                                          child: TextFormField(
                                            controller: name1,
                                            //    textAlignVertical: TextAlignVertical.center,
                                            textAlign: lang == 'ar'
                                                ? TextAlign.right
                                                : TextAlign.left,
                                            style: TextStyle(
                                              color: Colors.black,
                                              fontSize:
                                                  SizeConfig.textMultiplier! *
                                                      2,
                                            ),
                                            decoration: InputDecoration(
                                              errorStyle: TextStyle(
                                                fontSize:
                                                    SizeConfig.textMultiplier!,
                                              ),
                                              contentPadding: EdgeInsets.only(
                                                  bottom: SizeConfig
                                                          .heightMultiplier! *
                                                      2
                                                  // HERE THE IMPORTANT PART
                                                  ),
                                              hintStyle: TextStyle(
                                                color: Color(0xff707070),
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        1.5,
                                                fontFamily: "Arial",
                                                fontWeight: FontWeight.normal,
                                              ),
                                              border: InputBorder.none,
                                              hintText: getLang(
                                                  context, "First Name"),
                                            ),
                                            validator: (value) {
                                              if (value!.isEmpty) {
                                                setState(() {
                                                  firstName = false;
                                                });
                                                return lang == 'en'
                                                    ? 'the field is empty'
                                                    : 'أدخل الأسم';
                                              } else if (value.length < 2) {
                                                setState(() {
                                                  firstName = false;
                                                });
                                                return 'it is short';
                                              } else if (value
                                                  .contains(RegExp(r'[0-9]'))) {
                                                setState(() {
                                                  firstName = false;
                                                });
                                                return 'it contain number';
                                              } else {
                                                setState(() {
                                                  firstName = true;
                                                });
                                              }
                                              return null;
                                            },
                                            onSaved: (value) {
                                              name1.text = value!;
                                            },
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        width: SizeConfig.widthMultiplier!,
                                      ),
                                      Expanded(
                                          child: Container(
                                        padding: EdgeInsets.only(
                                            left:
                                                SizeConfig.widthMultiplier! * 2,
                                            right: SizeConfig.widthMultiplier! *
                                                2),
                                        height:
                                            SizeConfig.heightMultiplier! * 8,
                                        //  width: SizeConfig.widthMultiplier! * 90,
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          border: Border.all(
                                              color: secondName
                                                  ? const Color(0xffD5D3D3)
                                                  : Colors.red,
                                              // set border color
                                              width: 1.5),
                                          // set border width
                                          borderRadius: const BorderRadius.all(
                                              Radius.circular(
                                                  10.0)), // set rounded corner radius
                                        ),
                                        child: TextFormField(
                                          controller: name2,
                                          textAlign: lang == 'ar'
                                              ? TextAlign.right
                                              : TextAlign.left,
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! * 2,
                                          ),
                                          decoration: InputDecoration(
                                            errorStyle: TextStyle(
                                              fontSize:
                                                  SizeConfig.textMultiplier!,
                                            ),
                                            contentPadding: EdgeInsets.only(
                                                bottom: SizeConfig
                                                        .heightMultiplier! *
                                                    2
                                                // HERE THE IMPORTANT PART
                                                ),
                                            hintStyle: TextStyle(
                                              color: Color(0xff707070),
                                              fontSize:
                                                  SizeConfig.textMultiplier! *
                                                      1.5,
                                              fontFamily: "Arial",
                                              fontWeight: FontWeight.normal,
                                            ),
                                            border: InputBorder.none,
                                            hintText:
                                                getLang(context, "Second Name"),
                                          ),
                                          validator: (value) {
                                            if (value!.isEmpty) {
                                              setState(() {
                                                secondName = false;
                                              });
                                              return 'the field is empty';
                                            } else if (value.length < 2) {
                                              setState(() {
                                                secondName = false;
                                              });
                                              return 'it is short';
                                            } else if (value
                                                .contains(RegExp(r'[0-9]'))) {
                                              setState(() {
                                                secondName = false;
                                              });
                                              return 'it contain number';
                                            } else {
                                              setState(() {
                                                secondName = true;
                                              });
                                            }
                                            return null;
                                          },
                                          onSaved: (value) {
                                            name2.text = value!;
                                          },
                                        ),
                                      )),
                                      SizedBox(
                                        width: SizeConfig.widthMultiplier!,
                                      ),
                                      Expanded(
                                          child: Container(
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
                                              color: thirdName
                                                  ? const Color(0xffD5D3D3)
                                                  : Colors.red,
                                              // set border color
                                              width: 1.5),
                                          // set border width
                                          borderRadius: const BorderRadius.all(
                                              Radius.circular(
                                                  10.0)), // set rounded corner radius
                                        ),
                                        child: TextFormField(
                                          controller: name3,
                                          //  textAlignVertical: TextAlignVertical.center,
                                          textAlign: lang == 'ar'
                                              ? TextAlign.right
                                              : TextAlign.left,
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! * 2,
                                          ),
                                          decoration: InputDecoration(
                                            errorStyle: TextStyle(
                                              fontSize:
                                                  SizeConfig.textMultiplier!,
                                            ),
                                            contentPadding: EdgeInsets.only(
                                                bottom: SizeConfig
                                                        .heightMultiplier! *
                                                    2
                                                // HERE THE IMPORTANT PART
                                                ),
                                            hintStyle: TextStyle(
                                              color: Color(0xff707070),
                                              fontSize:
                                                  SizeConfig.textMultiplier! *
                                                      1.5,
                                              fontFamily: "Arial",
                                              fontWeight: FontWeight.normal,
                                            ),
                                            border: InputBorder.none,
                                            hintText:
                                                getLang(context, "Third Name"),
                                          ),
                                          validator: (value) {
                                            if (value!.isEmpty) {
                                              setState(() {
                                                thirdName = false;
                                              });
                                              return 'the field is empty';
                                            } else if (value.length < 2) {
                                              setState(() {
                                                thirdName = false;
                                              });
                                              return 'it is short';
                                            } else if (value
                                                .contains(RegExp(r'[0-9]'))) {
                                              setState(() {
                                                thirdName = false;
                                              });
                                              return 'it contain number';
                                            } else {
                                              setState(() {
                                                thirdName = true;
                                              });
                                            }
                                            return null;
                                          },
                                          onSaved: (value) {
                                            name3.text = value!;
                                          },
                                        ),
                                      )),
                                    ]) //BoxDecoration
                                ),
                            //Container
                          ),
                          //=========user type
                          SizedBox(
                            height: SizeConfig.heightMultiplier! * 1.5,
                          ),
                          Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              //Center Row contents horizontally,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  child: Container(
                                    padding: EdgeInsets.only(
                                        left: SizeConfig.widthMultiplier! * 2,
                                        right: SizeConfig.widthMultiplier! * 2),
                                    height: SizeConfig.heightMultiplier! * 7,
                                    width: SizeConfig.widthMultiplier! * 90,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      border: Border.all(
                                          color: userType
                                              ? const Color(0xffD5D3D3)
                                              : Colors.red,
                                          // set border color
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
                                                        context, "User type"),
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
                                            items: userTypeRecorde
                                                .map((item) =>
                                                    DropdownMenuItem<String>(
                                                      value: item
                                                          .account_type_name,
                                                      child: Text(
                                                        item.account_type_name,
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
                                                .toSet()
                                                .toList(),
                                            value: selectedValue,
                                            onChanged: (value) {
                                              setState(() {
                                                selectedValue = value as String;
                                                index = userTypeRecorde.indexWhere(
                                                    (element) => element
                                                        .account_type_name
                                                        .toLowerCase()
                                                        .startsWith(
                                                            selectedValue!
                                                                .toLowerCase()));
                                                print(
                                                    "selectedValue ${selectedValue} value ${value} index ${index}");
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
                                        dropdownKey.currentContext!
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
                                  ),
                                )
                              ]),
                          //=============================city
                          SizedBox(
                            height: SizeConfig.heightMultiplier! * 1.5,
                          ),
                          Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              //Center Row contents horizontally,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  child: Container(
                                    padding: EdgeInsets.only(
                                        left: SizeConfig.widthMultiplier! * 2,
                                        right: SizeConfig.widthMultiplier! * 2),
                                    height: SizeConfig.heightMultiplier! * 7,
                                    width: SizeConfig.widthMultiplier! * 90,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      border: Border.all(
                                          color: City
                                              ? const Color(0xffD5D3D3)
                                              : Colors.red,
                                          // set border color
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
                                                    getLang(context, "State"),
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
                                            items: addressCities
                                                .map((item) =>
                                                    DropdownMenuItem<String>(
                                                      value: item.id,
                                                      child: Text(
                                                        lang == 'en'
                                                            ? item.name_en
                                                            : item.name_ar
                                                                        .length >
                                                                    0
                                                                ? item.name_ar
                                                                : item.name_en,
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
                                                .toSet()
                                                .toList(),
                                            value: selectedValue1,
                                            onChanged: (value) {
                                              setState(() {
                                                selectedValue1 =
                                                    value as String;

                                                print(
                                                    "selectedValue ${selectedValue1} value ${value} index ${index}");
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
                                        dropdownKey1.currentContext!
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
                                  ),
                                )
                              ]),
                          //======================
                          SizedBox(
                            height: SizeConfig.heightMultiplier!,
                          ),
                          Container(
                            margin: const EdgeInsets.only(left: 15, right: 15),
                            child: Divider(
                              color: Colors.red[300],
                              thickness: 1,
                            ),
                          ),
                          SizedBox(
                            height: SizeConfig.heightMultiplier!,
                          ),
                          Flexible(
                            flex: 1,
                            fit: FlexFit.loose,
                            child: Container(
                                padding: EdgeInsets.only(
                                    left: SizeConfig.widthMultiplier! * 2.5,
                                    right: SizeConfig.widthMultiplier! * 2),
                                height: SizeConfig.heightMultiplier! * 8,
                                width: SizeConfig.widthMultiplier! * 100,
                                // alignment: Alignment.centerLeft,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  border: Border.all(
                                      color: mobile1
                                          ? const Color(0xffD5D3D3)
                                          : Colors.red, // set border color
                                      width: 1.5), // set border width
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(
                                          10.0)), // set rounded corner radius
                                ),
                                child: Directionality(
                                  textDirection: ui.TextDirection.ltr,
                                  child: TextFormField(
                                    textDirection: ui.TextDirection.ltr,
                                    key: formFieldKey,
                                    validator: (value) {
                                      print(
                                          "validator ${mobile.text.toString().startsWith('249')}");
                                      if (value!.isEmpty) {
                                        setState(() {
                                          mobile1 = false;
                                        });
                                        return 'it is empty';
                                      } else if (!mobile.text
                                          .toString()
                                          .startsWith('249')) {
                                        setState(() {
                                          mobile1 = false;
                                        });
                                        print("done");
                                        return 'must strat with 249';
                                      } else if (mobile.text.length < 12) {
                                        setState(() {
                                          mobile1 = false;
                                        });
                                        print("done");
                                        return 'length must be 12';
                                      } else {
                                        setState(() {
                                          mobile1 = true;
                                        });
                                      }
                                      return null;
                                    },

                                    onChanged: (val) async {
                                      if (val.length == 12) {
                                        var field = formFieldKey.currentState;
                                        if (field!.validate()) {
                                        } else {
                                          setState(() {
                                            _absorbing = true;
                                          });
                                          ErroMsg(context).snackBarWithCallback(
                                              'The mobile should start with 249',
                                              () {
                                            setState(() {
                                              _absorbing = false;
                                            });
                                          });
                                        }
                                      }
                                    },

                                    controller: mobile,
                                    // textDirection: ui.TextDirection.ltr,
                                    //  textAlignVertical: TextAlignVertical.center,
                                    keyboardType: TextInputType.number,
                                    inputFormatters: <TextInputFormatter>[
                                      LengthLimitingTextInputFormatter(12),
                                      FilteringTextInputFormatter.digitsOnly
                                    ],
                                    // Only numbers can be entered
                                    textAlign: TextAlign.left,
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: SizeConfig.textMultiplier! * 2,
                                    ),
                                    decoration: InputDecoration(
                                      errorStyle: TextStyle(
                                        fontSize: SizeConfig.textMultiplier!,
                                      ),
                                      contentPadding: EdgeInsets.only(
                                          bottom:
                                              SizeConfig.heightMultiplier! * 2
                                          // HERE THE IMPORTANT PART
                                          ),
                                      /* suffixIcon: Container(
                                margin: EdgeInsets.symmetric(
                                  vertical: SizeConfig.heightMultiplier! * 1.1,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.red,
                                  shape: BoxShape.circle,
                                ),
                                child: IconButton(
                                  padding: EdgeInsets.zero,
                                  icon: Icon(Icons.arrow_forward_ios_rounded,
                                      color: Colors.white,
                                      size:
                                          SizeConfig.imageSizeMultiplier! * 3),
                                  onPressed: () {
                                    print("");
                                  },
                                ),
                              ),*/
                                      hintStyle: TextStyle(
                                        color: Color(0xffC1C1C1),
                                        fontSize:
                                            SizeConfig.textMultiplier! * 1.5,
                                        fontFamily: "Arial",
                                        fontWeight: FontWeight.normal,
                                      ),
                                      hintText:
                                          getLang(context, "Mobile Number 249"),
                                    ),

                                    onSaved: (value) {
                                      mobile.text = value!;
                                    },
                                  ),
                                ) //BoxDecoration
                                ),
                            //Container
                          ),
//////////////from here otp
                          /*    SizedBox(
                        height: SizeConfig.heightMultiplier! * 3,
                      ), //SixedBox
                      Flexible(
                        flex: 1,
                        fit: FlexFit.loose,
                        child: Container(
                          alignment: Alignment.center,
                          width: SizeConfig.widthMultiplier! * 100,
                          height: SizeConfig.heightMultiplier! * 5,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            "${getLang(context, "OTP verification")}",
                            style: TextStyle(
                                color: Colors.black,
                                fontSize: SizeConfig.textMultiplier! * 2,
                                fontWeight: FontWeight.normal,
                                fontFamily: "Arial"),
                          ), //BoxDecoration
                        ), //Container
                      ), //Flexible //Flexible
                      SizedBox(
                        height: SizeConfig.heightMultiplier! * 1.2,
                      ),
                      Flexible(
                        flex: 1,
                        fit: FlexFit.loose,
                        child: Container(
                          alignment: Alignment.center,
                          width: SizeConfig.widthMultiplier! * 100,
                          height: SizeConfig.heightMultiplier! * 7,

                          child: Row(
                            children: <Widget>[
                              SizedBox(
                                width: SizeConfig.widthMultiplier!,
                              ), //SizedBox
                              Flexible(
                                flex: 1,
                                fit: FlexFit.loose,
                                child: Container(
                                    width: SizeConfig.widthMultiplier! * 10,
                                    height: SizeConfig.heightMultiplier! * 6,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      border: Border.all(
                                        color: Color(0xffD5D3D3),
                                      ),
                                    ),
                                    child: Center(
                                      child: TextField(
                                        textAlignVertical:
                                            TextAlignVertical.center,
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            color: Colors.red,
                                            fontSize:
                                                SizeConfig.textMultiplier! * 2),
                                        decoration: InputDecoration(
                                          hintStyle: TextStyle(
                                              color: Colors.red,
                                              fontSize:
                                                  SizeConfig.textMultiplier! *
                                                      2,
                                              fontFamily: "Arial"),
                                          border: InputBorder.none,
                                          hintText: '2',
                                        ),
                                      ),
                                    )), //BoxDecoration
                              ), //Container
                              //Flexible
                              SizedBox(
                                width: SizeConfig.widthMultiplier!,
                              ),
                              Flexible(
                                flex: 1,
                                fit: FlexFit.loose,
                                child: Container(
                                    width: SizeConfig.widthMultiplier! * 10,
                                    height: SizeConfig.heightMultiplier! * 6,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(10),
                                      border: Border.all(
                                        color: Color(0xffD5D3D3),
                                      ),
                                    ),
                                    child: Center(
                                      child: TextField(
                                        textAlignVertical:
                                            TextAlignVertical.center,
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            color: Colors.red,
                                            fontSize:
                                                SizeConfig.textMultiplier! * 2),
                                        decoration: InputDecoration(
                                          hintStyle: TextStyle(
                                              color: Colors.red,
                                              fontSize:
                                                  SizeConfig.textMultiplier! *
                                                      2,
                                              fontFamily: "Arial"),
                                          border: InputBorder.none,
                                          hintText: '6',
                                        ),
                                      ),
                                    )), //BoxDecoration
                              ), //Container

                              SizedBox(
                                width: SizeConfig.widthMultiplier!,
                              ),
                              Flexible(
                                flex: 1,
                                fit: FlexFit.loose,
                                child: Container(
                                    width: SizeConfig.widthMultiplier! * 10,
                                    height: SizeConfig.heightMultiplier! * 6,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(10),
                                      border: Border.all(
                                        color: Color(0xffD5D3D3),
                                      ),
                                    ),
                                    child: Center(
                                      child: TextField(
                                        textAlignVertical:
                                            TextAlignVertical.center,
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            color: Colors.red,
                                            fontSize:
                                                SizeConfig.textMultiplier! * 2),
                                        decoration: InputDecoration(
                                          hintStyle: TextStyle(
                                              color: Colors.red,
                                              fontSize:
                                                  SizeConfig.textMultiplier! *
                                                      2,
                                              fontFamily: "Arial"),
                                          border: InputBorder.none,
                                          hintText: '-',
                                        ),
                                      ),
                                    )), //BoxDecoration
                              ), //Container

                              SizedBox(
                                width: SizeConfig.widthMultiplier!,
                              ),
                              Flexible(
                                flex: 1,
                                fit: FlexFit.loose,
                                child: Container(
                                  width: SizeConfig.widthMultiplier! * 10,
                                  height: SizeConfig.heightMultiplier! * 6,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                      color: Color(0xffD5D3D3),
                                    ),
                                  ),
                                  child: Center(
                                    child: TextField(
                                      textAlignVertical:
                                          TextAlignVertical.center,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                          color: Colors.red,
                                          fontSize:
                                              SizeConfig.textMultiplier! * 2),
                                      decoration: InputDecoration(
                                        hintStyle: TextStyle(
                                            color: Colors.red,
                                            fontSize:
                                                SizeConfig.textMultiplier! * 2,
                                            fontFamily: "Arial"),
                                        border: InputBorder.none,
                                        hintText: '-',
                                      ),
                                    ),
                                  ), //BoxDecoration
                                ), //Container
                              ), //SizedBox
                            ], //<Widget>[]
                            mainAxisAlignment: MainAxisAlignment.center,
                          ), //Row
                        ), //Container
                      ),
                      SizedBox(
                        height: SizeConfig.heightMultiplier!,
                      ), //SixedBox
                      //Row
                      Flexible(
                        flex: 1,
                        fit: FlexFit.loose,
                        child: Container(
                          width: SizeConfig.widthMultiplier! * 100,
                          height: SizeConfig.heightMultiplier! * 3,
                          child: Center(
                              child: RichText(
                            text: TextSpan(
                              text:
                                  "${getLang(context, "If you didn't recieve the code")} ",
                              style: TextStyle(
                                  color: Color(0xff21142C),
                                  fontSize: SizeConfig.textMultiplier! * 2,
                                  fontWeight: FontWeight.normal,
                                  fontFamily: "Arial"),
                              children: <TextSpan>[
                                TextSpan(
                                  text: "${getLang(context, "Resend")}",
                                  style: TextStyle(
                                      color: Color(0xffEA2127),
                                      fontSize: SizeConfig.textMultiplier! * 2,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: "Arial"),
                                ),
                              ],
                            ),
                          )),
                        ), //BoxDecoration
                      ),
                      SizedBox(
                        height: SizeConfig.heightMultiplier!,
                      ),
                      Container(
                        margin: const EdgeInsets.only(left: 15, right: 15),
                        child: Divider(
                          color: Colors.red[300],
                          thickness: 1,
                        ),
                      ),
                      SizedBox(
                        height: SizeConfig.heightMultiplier!,
                      ), //
                      Flexible(
                        flex: 1,
                        fit: FlexFit.loose,
                        child: Container(
                          padding: EdgeInsets.only(
                              left: SizeConfig.widthMultiplier! * 2,
                              right: SizeConfig.widthMultiplier! * 2),
                          height: SizeConfig.heightMultiplier! * 8,
                          width: SizeConfig.widthMultiplier! * 90,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(
                                color:
                                    const Color(0xffD5D3D3), // set border color
                                width: 1.5), // set border width
                            borderRadius: const BorderRadius.all(
                                Radius.circular(
                                    10.0)), // set rounded corner radius
                          ),
                          child: TextField(
                            controller: mobile2,

                            keyboardType: TextInputType.number,
                            inputFormatters: <TextInputFormatter>[
                              FilteringTextInputFormatter.digitsOnly
                            ], // Only numbers can be entered
                            textAlign:
                                lang == 'ar' ? TextAlign.right : TextAlign.left,
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: SizeConfig.textMultiplier! * 2,
                            ),
                            decoration: InputDecoration(
                              contentPadding: EdgeInsets.only(
                                  bottom: SizeConfig.heightMultiplier! * 2
                                  // HERE THE IMPORTANT PART
                                  ),
                              hintStyle: TextStyle(
                                color: Color(0xff707070),
                                fontSize: SizeConfig.textMultiplier! * 1.5,
                                fontFamily: "Arial",
                                fontWeight: FontWeight.w400,
                              ),
                              border: InputBorder.none,
                              hintText:
                                  "${getLang(context, "Alternative Mobile Number")} ${getLang(context, "optional")}",
                            ),
                          ), //BoxDecoration
                        ),
                        //Container
                      ),
                      SizedBox(
                        height: SizeConfig.heightMultiplier!,
                      ),*/
                          SizedBox(
                            height: SizeConfig.heightMultiplier!,
                          ),
                          Container(
                            margin: const EdgeInsets.only(left: 15, right: 15),
                            child: Divider(
                              color: Colors.red[300],
                              thickness: 1,
                            ),
                          ),
                          SizedBox(
                            height: SizeConfig.heightMultiplier!,
                          ),
                          Container(
                            height: SizeConfig.heightMultiplier! * 8,
                            width: SizeConfig.widthMultiplier! * 90,
                            padding: EdgeInsets.only(
                              left: SizeConfig.widthMultiplier! * 3,
                              right: SizeConfig.widthMultiplier! * 3,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(
                                  color: passwordflage
                                      ? const Color(0xffD5D3D3)
                                      : Colors.red, // set border color
                                  width: 1.5), // set border width
                              borderRadius: const BorderRadius.all(
                                  Radius.circular(
                                      10.0)), // set rounded corner radius
                            ),
                            child: TextFormField(
                              validator: (value) {
                                if (value!.isEmpty) {
                                  setState(() {
                                    passwordflage = false;
                                  });
                                  return 'enter password';
                                } else if (value.length < 6) {
                                  setState(() {
                                    passwordflage = false;
                                  });
                                  return ' length above 6 ';
                                } else {
                                  setState(() {
                                    passwordflage = true;
                                  });
                                }
                                return null;
                              },
                              onSaved: (value) {
                                passwordController.text = value!;
                              },
                              textAlignVertical: TextAlignVertical.center,
                              textAlign: lang == 'ar'
                                  ? TextAlign.right
                                  : TextAlign.left,
                              controller: passwordController,
                              obscureText: !_passwordVisible,
                              style: TextStyle(
                                  color: Color(0xffC1C1C1),
                                  fontSize: SizeConfig.textMultiplier! * 2),
                              decoration: InputDecoration(
                                contentPadding: EdgeInsets.only(
                                    top: SizeConfig.heightMultiplier!
                                    // HERE THE IMPORTANT PART
                                    ),
                                errorStyle: TextStyle(
                                  fontSize: SizeConfig.textMultiplier!,
                                ),
                                suffixIcon: IconButton(
                                  //  padding: const EdgeInsets.only(bottom: 30),
                                  padding: EdgeInsets.only(
                                      top: SizeConfig.heightMultiplier!
                                      // HERE THE IMPORTANT PART
                                      ),
                                  icon: Icon(
                                      _passwordVisible
                                          ? Icons.visibility_outlined
                                          : Icons.visibility_off_outlined,
                                      color: const Color(0xff868686),
                                      size:
                                          SizeConfig.imageSizeMultiplier! * 5),
                                  onPressed: () {
                                    setState(() {
                                      _passwordVisible = !_passwordVisible;
                                    });
                                  },
                                ),
                                border: InputBorder.none,
                                hintStyle: TextStyle(
                                    color: Color(0xffC1C1C1),
                                    fontSize: SizeConfig.textMultiplier! * 2,
                                    fontFamily: "Arial"),
                                hintText: "${getLang(context, "New Password")}",
                              ),
                            ),
                          ),
                          SizedBox(
                            height: SizeConfig.heightMultiplier! * 2,
                          ),
                          Container(
                            height: SizeConfig.heightMultiplier! * 8,
                            width: SizeConfig.widthMultiplier! * 90,
                            padding: EdgeInsets.only(
                              left: SizeConfig.widthMultiplier! * 3,
                              right: SizeConfig.widthMultiplier! * 3,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(
                                  color: passwordflag1
                                      ? const Color(0xffD5D3D3)
                                      : Colors.red, // set border color
                                  width: 1.5), // set border width
                              borderRadius: const BorderRadius.all(
                                  Radius.circular(
                                      10.0)), // set rounded corner radius
                            ),
                            child: TextFormField(
                              validator: (value) {
                                if (value!.isEmpty) {
                                  setState(() {
                                    passwordflag1 = false;
                                  });
                                  return 'it is empty';
                                } else if (value.length < 6) {
                                  setState(() {
                                    passwordflag1 = false;
                                  });
                                  return 'must be above 6';
                                } else if (passwordController.text !=
                                    passwordController1.text) {
                                  setState(() {
                                    passwordflag1 = false;
                                    passwordflage = false;
                                  });
                                  return 'must be match';
                                } else {
                                  setState(() {
                                    passwordflag1 = true;
                                  });
                                }
                                return null;
                              },
                              onSaved: (value) {
                                passwordController1.text = value!;
                              },
                              textAlignVertical: TextAlignVertical.center,
                              textAlign: lang == 'ar'
                                  ? TextAlign.right
                                  : TextAlign.left,
                              controller: passwordController1,
                              obscureText: !_passwordVisible1,
                              style: TextStyle(
                                  color: Color(0xffC1C1C1),
                                  fontSize: SizeConfig.textMultiplier! * 2),
                              decoration: InputDecoration(
                                errorStyle: TextStyle(
                                  fontSize: SizeConfig.textMultiplier!,
                                ),
                                contentPadding: EdgeInsets.only(
                                    top: SizeConfig.heightMultiplier!
                                    // HERE THE IMPORTANT PART
                                    ),
                                suffixIcon: IconButton(
                                  //  padding: const EdgeInsets.only(bottom: 30),
                                  icon: Icon(
                                      _passwordVisible1
                                          ? Icons.visibility_outlined
                                          : Icons.visibility_off_outlined,
                                      color: const Color(0xff868686),
                                      size:
                                          SizeConfig.imageSizeMultiplier! * 5),
                                  onPressed: () {
                                    setState(() {
                                      _passwordVisible1 = !_passwordVisible1;
                                    });
                                  },
                                ),
                                border: InputBorder.none,
                                hintStyle: TextStyle(
                                    color: Color(0xffC1C1C1),
                                    fontSize: SizeConfig.textMultiplier! * 2,
                                    fontFamily: "Arial"),
                                hintText:
                                    "${getLang(context, "Re-enter New Password")}",
                              ),
                            ),
                          ),
                          Container(
                            margin: const EdgeInsets.only(left: 15, right: 15),
                            child: Divider(
                              color: Colors.red[300],
                              thickness: 1,
                            ),
                          ),
                          SizedBox(
                            height: SizeConfig.heightMultiplier!,
                          ), //
                          Flexible(
                              flex: 1,
                              fit: FlexFit.loose,
                              child: Container(
                                  height: SizeConfig.heightMultiplier! * 8,
                                  width: SizeConfig.widthMultiplier! * 90,
                                  child: Row(children: [
                                    Container(
                                      //  margin: EdgeInsets.all(10.0),
                                      height: SizeConfig.heightMultiplier! * 5,
                                      width: SizeConfig.widthMultiplier! * 8,
                                      decoration: BoxDecoration(
                                          color: Colors.red,
                                          shape: BoxShape.circle),
                                      child: SizedBox(
                                        width: double.infinity,
                                        child: IconButton(
                                          padding: EdgeInsets.zero,
                                          icon: Icon(Icons.location_on,
                                              color: Colors.white),
                                          iconSize:
                                              SizeConfig.imageSizeMultiplier! *
                                                  5,
                                          onPressed: () async {
                                            position =
                                                await _getGeoLocationPosition();

                                            location =
                                                'Lat: ${position!.latitude} , Long: ${position!.longitude}';
                                            GetAddressFromLatLong(position!)
                                                .then((value) {
                                              setState(() {
                                                flagGetLocation = true;
                                              });
                                            });
                                          },
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: SizeConfig.heightMultiplier! * 1.2,
                                    ), //
                                    Text(
                                      getLang(context,
                                          "tap to get the current location"),
                                      style: TextStyle(
                                          color: Colors.red,
                                          fontSize:
                                              SizeConfig.textMultiplier! * 1.5,
                                          fontWeight: FontWeight.bold,
                                          fontFamily: 'Arial'),
                                    ),
                                  ]))),

                          Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              //Center Row contents horizontally,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  child: Container(
                                    //  margin: EdgeInsets.only(left: 8),
                                    padding: EdgeInsets.only(
                                        left: SizeConfig.widthMultiplier! * 2,
                                        right: SizeConfig.widthMultiplier! * 2),
                                    height: SizeConfig.heightMultiplier! * 7,
                                    //  width: SizeConfig.widthMultiplier! * 90,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      border: Border.all(
                                          color: const Color(0xffD5D3D3),
                                          // set border color
                                          width: 1.5), // set border width
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(
                                              10.0)), // set rounded corner radius
                                    ),
                                    child: TextField(
                                      controller: Area,

                                      //   textAlign:
                                      //      lang == 'ar' ? TextAlign.right : TextAlign.left,
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize:
                                            SizeConfig.textMultiplier! * 2,
                                      ),
                                      decoration: InputDecoration(
                                        contentPadding: EdgeInsets.only(
                                            bottom:
                                                SizeConfig.heightMultiplier! * 2
                                            // HERE THE IMPORTANT PART
                                            ),
                                        hintStyle: TextStyle(
                                          color: Color(0xff707070),
                                          fontSize:
                                              SizeConfig.textMultiplier! * 1.5,
                                          fontFamily: "Arial",
                                          fontWeight: FontWeight.normal,
                                        ),
                                        border: InputBorder.none,
                                        hintText: getLang(context, "Area"),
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
                                      right: SizeConfig.widthMultiplier! * 2),
                                  height: SizeConfig.heightMultiplier! * 7,
                                  //  width: SizeConfig.widthMultiplier! * 90,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    border: Border.all(
                                        color: const Color(0xffD5D3D3),
                                        // set border color
                                        width: 1.5), // set border width
                                    borderRadius: const BorderRadius.all(
                                        Radius.circular(
                                            10.0)), // set rounded corner radius
                                  ),
                                  child: TextField(
                                    controller: State,

                                    //  textAlign:
                                    //     lang == 'ar' ? TextAlign.right : TextAlign.left,
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: SizeConfig.textMultiplier! * 2,
                                    ),
                                    decoration: InputDecoration(
                                      contentPadding: EdgeInsets.only(
                                          bottom:
                                              SizeConfig.heightMultiplier! * 2
                                          // HERE THE IMPORTANT PART
                                          ),
                                      hintStyle: TextStyle(
                                        color: Color(0xff707070),
                                        fontSize:
                                            SizeConfig.textMultiplier! * 1.5,
                                        fontFamily: "Arial",
                                        fontWeight: FontWeight.normal,
                                      ),
                                      border: InputBorder.none,
                                      hintText: getLang(context, "State"),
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
                                        left: SizeConfig.widthMultiplier! * 2,
                                        right: SizeConfig.widthMultiplier! * 2),
                                    height: SizeConfig.heightMultiplier! * 7,
                                    width: SizeConfig.widthMultiplier! * 90,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      border: Border.all(
                                          color: const Color(0xffD5D3D3),
                                          // set border color
                                          width: 1.5), // set border width
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(
                                              10.0)), // set rounded corner radius
                                    ),
                                    child: TextField(
                                      controller: Region,

                                      //  textAlign:
                                      //       lang == 'ar' ? TextAlign.right : TextAlign.left,
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize:
                                            SizeConfig.textMultiplier! * 2,
                                      ),
                                      decoration: InputDecoration(
                                        contentPadding: EdgeInsets.only(
                                            bottom:
                                                SizeConfig.heightMultiplier! * 2
                                            // HERE THE IMPORTANT PART
                                            ),
                                        hintStyle: TextStyle(
                                          color: Color(0xff707070),
                                          fontSize:
                                              SizeConfig.textMultiplier! * 1.5,
                                          fontFamily: "Arial",
                                          fontWeight: FontWeight.normal,
                                        ),
                                        border: InputBorder.none,
                                        hintText: getLang(context, "Region"),
                                      ),
                                    ),
                                  ),
                                )
                              ]),

                          SizedBox(
                            height: SizeConfig.heightMultiplier! * 3,
                          ),
                          Divider(color: Colors.red),
                          Row(
                            children: [
                              Expanded(
                                child: Container(
                                  margin: EdgeInsets.only(right: 8),
                                  padding: EdgeInsets.only(
                                      left: SizeConfig.widthMultiplier! * 2,
                                      right: SizeConfig.widthMultiplier! * 2),
                                  height: SizeConfig.heightMultiplier! * 7,
                                  width: SizeConfig.widthMultiplier! * 90,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    border: Border.all(
                                        color: farmlocationFlag
                                            ? Color(0xffD5D3D3)
                                            : Colors.red,
                                        // set border color
                                        width: 1.5), // set border width
                                    borderRadius: const BorderRadius.all(
                                        Radius.circular(
                                            10.0)), // set rounded corner radius
                                  ),
                                  child: TextFormField(
                                    controller: FarmLocation,

                                    //  textAlign:
                                    //       lang == 'ar' ? TextAlign.right : TextAlign.left,
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: SizeConfig.textMultiplier! * 2,
                                    ),
                                    decoration: InputDecoration(
                                      errorStyle: TextStyle(
                                        fontSize: SizeConfig.textMultiplier!,
                                      ),
                                      contentPadding: EdgeInsets.only(
                                          bottom:
                                              SizeConfig.heightMultiplier! * 2
                                          // HERE THE IMPORTANT PART
                                          ),
                                      hintStyle: TextStyle(
                                        color: Color(0xff707070),
                                        fontSize:
                                            SizeConfig.textMultiplier! * 1.5,
                                        fontFamily: "Arial",
                                        fontWeight: FontWeight.normal,
                                      ),
                                      border: InputBorder.none,
                                      hintText:
                                          getLang(context, "Farm Location"),
                                    ),
                                    validator: (value) {
                                      if (value!.isEmpty) {
                                        setState(() {
                                          farmlocationFlag = false;
                                        });
                                        return lang == 'en'
                                            ? 'the farm location is empty'
                                            : 'موقع المزرعة غير محدد';
                                      } else if (value.length < 2) {
                                        setState(() {
                                          farmlocationFlag = false;
                                        });
                                        return lang == 'en'
                                            ? 'it is short'
                                            : "ادخل عنوان صحيح";
                                      } else {
                                        setState(() {
                                          farmlocationFlag = true;
                                        });
                                      }
                                      return null;
                                    },
                                    onSaved: (value) {
                                      FarmLocation.text = value!;
                                    },
                                  ),
                                ),
                              )
                            ],
                          ),
                          SizedBox(
                            height: SizeConfig.heightMultiplier,
                          ), //SixedBox
                          Row(
                            children: [
                              Expanded(
                                child: Container(
                                  margin: EdgeInsets.only(right: 8),
                                  padding: EdgeInsets.only(
                                      left: SizeConfig.widthMultiplier! * 2,
                                      right: SizeConfig.widthMultiplier! * 2),
                                  height: SizeConfig.heightMultiplier! * 7,
                                  width: SizeConfig.widthMultiplier! * 90,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    border: Border.all(
                                        color: farmSizeFlag
                                            ? const Color(0xffD5D3D3)
                                            : Colors.red,
                                        // set border color
                                        width: 1.5), // set border width
                                    borderRadius: const BorderRadius.all(
                                        Radius.circular(
                                            10.0)), // set rounded corner radius
                                  ),
                                  child: TextFormField(
                                    controller: FarmSize,
                                    keyboardType: TextInputType.number,
                                    //  textAlign:
                                    //       lang == 'ar' ? TextAlign.right : TextAlign.left,
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: SizeConfig.textMultiplier! * 2,
                                    ),
                                    decoration: InputDecoration(
                                      errorStyle: TextStyle(
                                        fontSize: SizeConfig.textMultiplier!,
                                      ),
                                      contentPadding: EdgeInsets.only(
                                          bottom:
                                              SizeConfig.heightMultiplier! * 2
                                          // HERE THE IMPORTANT PART
                                          ),
                                      hintStyle: TextStyle(
                                        color: Color(0xff707070),
                                        fontSize:
                                            SizeConfig.textMultiplier! * 1.5,
                                        fontFamily: "Arial",
                                        fontWeight: FontWeight.normal,
                                      ),
                                      border: InputBorder.none,
                                      hintText: getLang(
                                          context, "Farm Size (Feddan)"),
                                    ),
                                    validator: (value) {
                                      if (value!.isEmpty) {
                                        setState(() {
                                          farmSizeFlag = false;
                                        });
                                        return lang == 'en'
                                            ? 'it is empty'
                                            : "ارجوا ادخال حجم المزرعة";
                                      } else if (FarmSize.text
                                          .toString()
                                          .startsWith('-')) {
                                        setState(() {
                                          farmSizeFlag = false;
                                        });
                                        print("done");
                                        return lang == 'en'
                                            ? 'please,enter number'
                                            : "ارجوا ادخال رقم ";
                                      } else if (mobile.text.length < 1) {
                                        setState(() {
                                          farmSizeFlag = false;
                                        });
                                        print("done");
                                        return lang == "en"
                                            ? 'enter valid number'
                                            : "ادخا قيمة صحيحة";
                                      } else {
                                        setState(() {
                                          farmSizeFlag = true;
                                        });
                                      }
                                      return null;
                                    },
                                    onSaved: (value) {
                                      FarmSize.text = value!;
                                    },
                                  ),
                                ),
                              )
                            ],
                          ),
                          SizedBox(
                            height: SizeConfig.heightMultiplier! * 2.5,
                          ),
                          Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              //Center Row contents horizontally,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                    child: Container(
                                        padding: EdgeInsets.only(
                                            left: SizeConfig.widthMultiplier! *
                                                2.5),
                                        //  color: Colors.red,
                                        //alignment: Alignment.centerLeft,
                                        child: RichText(
                                          text: TextSpan(
                                            text: getLang(
                                                context, "Crops Farmed"),
                                            style: TextStyle(
                                                color: Colors.black,
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        2.2,
                                                fontWeight: FontWeight.bold,
                                                fontFamily: 'Arial'),
                                            children: <TextSpan>[
                                              TextSpan(
                                                text:
                                                    " ${crop.length} ${getLang(context, "Crops available")}",
                                                style: TextStyle(
                                                    color: Colors.red,
                                                    fontSize: SizeConfig
                                                            .textMultiplier! *
                                                        1.5,
                                                    fontWeight: FontWeight.bold,
                                                    fontFamily: "Arial"),
                                              ),
                                            ],
                                          ),
                                        )))
                              ]),
                          if (!cropFlage)
                            Row(
                              children: [
                                Expanded(
                                    child: Container(
                                  child: Text(
                                    lang == "en"
                                        ? " * Select crops"
                                        : " * اختر المحصول",
                                    style: TextStyle(
                                        color: Colors.red,
                                        fontSize:
                                            SizeConfig.textMultiplier! * 1.4),
                                  ),
                                ))
                              ],
                            ),
                          SizedBox(height: SizeConfig.heightMultiplier!),
                          ChipsChoice<String>.multiple(
                            choiceActiveStyle: C2ChoiceStyle(
                              borderColor: Colors.red,
                              labelStyle: TextStyle(color: Colors.red),
                              color: Colors.red,
                            ),
                            value: tags,
                            onChanged: (val) {
                              setState(() {
                                tags = val;
                              });
                            },
                            choiceItems: C2Choice.listFrom<String, String>(
                              source: (crop),
                              value: (i, v) => v,
                              label: (i, v) => v,
                            ),
                            choiceStyle: C2ChoiceStyle(
                              showCheckmark: false,
                              color: Colors.blueGrey,
                              backgroundColor: Colors.white,
                              borderColor: Colors.blueGrey,
                              borderRadius:
                                  BorderRadius.all(Radius.circular(15)),
                            ),
                          ),
                        ], //<Widget>[]

                        crossAxisAlignment: CrossAxisAlignment.center,
                      ), //Column
                    ) //Padding
                        ), //Container
                  )),
            )));
  }
}
