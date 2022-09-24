import 'dart:io';
import 'dart:convert';
import 'package:chips_choice_null_safety/chips_choice_null_safety.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:mse/API/cropAPIupdate.dart';
import 'package:mse/API/cropsAPI.dart';
import 'package:mse/Dash.dart';
import 'package:mse/MSG/acceptMsg.dart';
import 'package:mse/MSG/errorMsg.dart';
import 'package:mse/UnionRegistration.dart';
import 'package:mse/applocal.dart';
import 'package:mse/classe/cropClassUdateuser.dart';
import 'package:mse/classe/delivery_address.dart';
import 'package:mse/classe/user.dart';
import 'package:mse/classe/userType.dart';
import 'package:mse/classe/userUpdate.dart';
import 'package:mse/closedart.dart';
import 'package:mse/config.dart';
import 'package:mse/corporateRegister.dart';
import 'package:mse/distributorRegistration.dart';
import 'package:mse/farmerRegistration.dart';
import 'package:mse/govermentRegistration.dart';
import 'package:mse/login.dart';
import 'package:mse/main.dart';
import 'package:mse/ngoRegistration.dart';
import 'package:mse/userFunction/udateUser/otpUpdatePassword.dart';

import '../../classe/cropdiseasesClassUdateuser.dart';

class updateUserInf extends StatefulWidget {
  const updateUserInf({Key? key}) : super(key: key);

  @override
  State<updateUserInf> createState() => _updateUserInfState();
}

class _updateUserInfState extends State<updateUserInf>
    with TickerProviderStateMixin {
  TextEditingController TextController = TextEditingController();
  //============error msg
  bool _absorbing = false;
  final GlobalKey<FormFieldState> formFieldKey = GlobalKey();
  final _formKey = GlobalKey<FormState>();
  AutovalidateMode mode = AutovalidateMode.disabled;
  String? lang;
  TextEditingController name1 = TextEditingController();
  TextEditingController name2 = TextEditingController();
  TextEditingController name3 = TextEditingController();
  TextEditingController mobile = TextEditingController();
  TextEditingController mobile2 = TextEditingController();
  bool firstName = true;
  bool secondName = true;
  bool thirdName = true;
  bool userType = true;
  bool mobile1 = true;
  bool _passwordVisible = false;
  bool _passwordVisible1 = false;
  bool flagGetLocation = false;
  Position? position;
  bool farmlocationFlag = true;
  TextEditingController FarmLocation = TextEditingController();
  bool farmSizeFlag = true;
  TextEditingController FarmSize = TextEditingController();
  List<String> tags = [];
  bool cropFlage = true;
  List<String> crop = [];
  List<CropdiseasesClassUpdate> cropList = [];
  String cropDatabase = "";
  //==================user type
  final GlobalKey dropdownKey = GlobalKey();
  String? selectedValue;

  int index = -1;
  //==================location
  late String location;
  late String Address;
  TextEditingController Area = TextEditingController();
  TextEditingController State = TextEditingController();
  TextEditingController Region = TextEditingController();
  TextEditingController locationAddress = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController passwordController1 = TextEditingController();
  bool passwordflage = true;
  bool passwordflag1 = true;
  Future<void> GetAddressFromLatLong(Position position) async {
    List<Placemark> placemarks =
        await placemarkFromCoordinates(position.latitude, position.longitude);
    print(placemarks);
    Placemark place = placemarks[0];
    Address =
        '${place.street}, ${place.subLocality}, ${place.locality}, ${place.postalCode}, ${place.country},';
    setState(() {
      Area.text = place.locality!;
      State.text = place.subLocality!;
      Region.text = place.country!;
      Address = Area.text + "," + State.text + "," + Region.text;
      Area.text = Address;
      locationAddress.text = Address;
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

  late String token;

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

  /*   final response = await http.get(
                                    Uri.parse(
                                        'http://mse.mahgoubsons.com/accounts/test'),
                                    // Send authorization headers to the backend.
                                    headers: {
                                      "trongatetoken": value.toString(),
                                      "http_trongatetoken": "rrrrr",
                                      "TRONGATETOKEN": value.toString(),
                                      "HTTP_TRONGATETOKEN": "http"
                                    },
                                  ).then((http.Response e) {
                                    if (e.statusCode == 200) {
                                      print("response.body in login ${e.body}");
                                    } else {
                                      print("falied");
                                    }
                                  });*/
  late UserUpdate userData;
  bool loaded = false;
  Future<String> fetchUser(String token) async {
    final response = await http.get(
      Uri.parse('http://mse.mahgoubsons.com/accounts/get_my_details'),
      headers: {
        "TRONGATETOKEN": token,
      },
    ).then((http.Response e) {
      if (e.statusCode == 200) {
        print("response.body in update ${e.body}");
        setState(() {
          var values = jsonDecode(e.body);
          if (values != null) {
            Map<String, dynamic> map = values;
            userData = UserUpdate.fromJson(map);
          }
        });
        return e.statusCode;
      } else {
        print("falied");
        return e.statusCode;
      }
    });
    return 'faild';

    /* if (response.statusCode == 200) {
      print("response.body ${jsonDecode(response.body)}");
      setState(() {
        var values = jsonDecode(response.body);
        if (values != null) {
          Map<String, dynamic> map = values;
          userLogin = User.fromJson(map);
        }
      });
      //  var values = json.decode(response.body);

      print(" values ${response.body}");

      return response.body;
    } else {
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
      return 'Failed';
    }*/
  }

///////====================all address
  List<DeliveryAddress> addresses = [];
  List<TextEditingController> addressesList = [];
  Future<String> fetchAddressList(String token) async {
    final response = await http.get(
      Uri.parse('http://mse.mahgoubsons.com/api/get/delivery_addresses'),
      headers: {
        "TRONGATETOKEN": token,
      },
    ).then((http.Response e) {
      if (e.statusCode == 200) {
        print("response.body in login ${e.body}");
        setState(() {
          var values = jsonDecode(e.body);
          if (values.length > 0) {
            for (int i = 0; i < values.length; i++) {
              if (values[i] != null) {
                Map<String, dynamic> map = values[i];
                addresses.add(DeliveryAddress.fromJson(map));

                //   print('Id-------${_slide_promo.lennvjhvgth}');
              }
            }
          }
        });
        return e.statusCode;
      } else {
        print("falied");
        return e.statusCode;
      }
    });
    return 'faild';
  }

  late TabController _tabController;
  ScrollController _scrollController = new ScrollController();

  int _activeIndex = 0;
  @override
  void initState() {
    super.initState();

    setState(() {
      _tabController = TabController(
        vsync: this,
        length: 3,
      );

      lang = mySharedPreferences!.getString('lang');
      //  arabicLanguage = lang == 'ar' ? true : false;
      print("in first step${lang}");
      // mobileFocuse = FocusNode();
      token = mySharedPreferences!.getString('token')!;
      print("token ${token}");
      fetchuserType().then((value) {
        setState(() {
          fetchUser(token).then((value) {
            setState(() {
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
              }).then((value) {
                setState(() {
                  List<String> clist = userData.crop_farm.split(",");
                  for (int i = 0; i < clist.length; i++) {
                    var index = cropList
                        .indexWhere((element) => element.id == clist[i]);
                    tags.add(crop[index]);
                  }
                });
              });
              print('value ${value}');
              name1.text = userData.first_name;
              name2.text = userData.middle_name;
              name3.text = userData.last_name;
              selectedValue =
                  userTypeRecorde[int.parse(userData.account_type_id) - 1]
                      .account_type_name;
              mobile.text = userData.mobile_number;
              Area.text = userData.location_name == null
                  ? "Eneter your location"
                  : userData.location_name;

              FarmLocation.text = userData.farm_location;
              FarmSize.text = userData.farm_size;
            });
            loaded = true;
            fetchAddressList(token).then((value) {
              for (int i = 0; i < addresses.length; i++) {
                addressesList.add(
                    TextEditingController(text: addresses[i].delivery_address));
              }
            });
          });
        });
      });
    });
    _tabController.addListener(() {
      setState(() {
        _activeIndex = _tabController.index;
        print("_activeIndex            ${_activeIndex}");
      });
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Widget build(BuildContext context) {
    return Form(
        key: _formKey,
        autovalidateMode: mode,
        child: WillPopScope(
            onWillPop: new closeDart(context).onBackPressed,
            child: DefaultTabController(
              length: 3,
              child: Scaffold(
                  resizeToAvoidBottomInset: true,
                  appBar: AppBar(
                    backgroundColor: Colors.white,
                    bottom: PreferredSize(
                      preferredSize: Size.fromHeight(15),
                      child: TabBar(
                        controller: _tabController,
                        //  isScrollable: false,
                        indicatorColor: Colors.red,
                        tabs: [
                          Tab(
                              icon: Icon(
                            Icons.account_circle,
                            color: Colors.red,
                          )),
                          Tab(
                              icon: Icon(Icons.note_alt,
                                  color: Colors.red)),
                          Tab(
                              icon: Icon(Icons.edit_location_outlined,
                                  color: Colors.red)),
                        ],
                      ),
                    ),
                  ),
                  bottomSheet: Container(
                    height: SizeConfig.heightMultiplier! * 10,
                    padding: EdgeInsets.only(
                        left: SizeConfig.widthMultiplier! * 2.5,
                        right: SizeConfig.widthMultiplier! * 2.5),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment
                              .center, //Center Row contents horizontally,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            InkWell(
                              child: Container(
                                height: SizeConfig.heightMultiplier! * 7,
                                width: SizeConfig.widthMultiplier! * 30,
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
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                      Text(
                                        getLang(context, "Save"),
                                        style: TextStyle(
                                            color: Colors.red,
                                            fontSize:
                                                SizeConfig.textMultiplier! * 3,
                                            fontWeight: FontWeight.normal,
                                            fontFamily: 'Arial'),
                                      ),
                                    ])),
                              ),
                              onTap: () async {
                                //accounts/submit_update_account_api
                                if (loaded) {
                                  print(
                                      "bbbbbbbbbbbbbbbbb _activeIndex ${_activeIndex}");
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

                                  if (_activeIndex == 0) {
                                    if (tags.length > 0) {
                                      for (int i = 0; i < tags.length; i++) {
                                        var index = cropList.indexWhere((element) =>
                                            lang == "en"
                                                ? element.cengname == tags[i]
                                                : element.caraname == tags[i]);
                                        cropDatabase = cropDatabase +
                                            cropList[index].id +
                                            ",";
                                      }
                                      final response = await http
                                          .post(
                                              Uri.parse(
                                                  'http://mse.mahgoubsons.com/accounts/submit_update_account_api'),
                                              // Send authorization headers to the backend.
                                              headers: {
                                                "TRONGATETOKEN": token,
                                              },
                                              body: json.encode(
                                                {
                                                  "first_name": name1.text,
                                                  "middle_name": name2.text,
                                                  "last_name": name3.text,
                                                  "account_type_id": index == -1
                                                      ? userData.account_type_id
                                                      : (index + 1).toString(),
                                                  "farm_location":
                                                      FarmLocation.text,
                                                  "farm_size": FarmSize.text,
                                                  "crop_farm": cropDatabase
                                                },
                                              ))
                                          .then((http.Response e) async {
                                        print("e for update ${e.statusCode}");
                                        if (e.statusCode == 200) {
                                          await Future.delayed(
                                                  const Duration(seconds: 1))
                                              .then((value) {});
                                          print("response.body in login ${e.body}");
                                          setState(() {
                                            mySharedPreferences?.setString(
                                                "user", name1.text);
                                            setState(() {
                                              _absorbing = true;
                                            });
                                            Fluttertoast.showToast(
                                                    msg: getLang(
                                                        context, "Data Save"),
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
                                            Navigator.of(context).pop();
                                          });
                                        } else {
                                          print("falied");
                                        }
                                      });
                                    } else {
                                      //if tags length zero
                                      await Future.delayed(
                                              const Duration(seconds: 1))
                                          .then((value) {
                                        setState(() {
                                          _absorbing = true;
                                        });
                                        Fluttertoast.showToast(
                                                msg: lang == 'en'
                                                    ? "Please select crops"
                                                    : "ارجوا اختيار نوع المحصول",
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
                                        Navigator.of(context).pop();
                                      });
                                    }
                                  } else {
                                    if (_activeIndex == 1) {}
                                  }
                                }
                              },
                            ),
                            Spacer(),
                            InkWell(
                              child: Container(
                                height: SizeConfig.heightMultiplier! * 7,
                                width: SizeConfig.widthMultiplier! * 60,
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

                      ],
                    ),
                  ),
                  body: AbsorbPointer(
                    absorbing: _absorbing,
                    child: TabBarView(
                      controller: _tabController,
                      children: [
                        loaded
                            ? _buildFirstPage(context)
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
                                        valueColor: new AlwaysStoppedAnimation<
                                                Color>(
                                            Colors.red), //choose your own color
                                      )),
                                    ))
                                  ]),
                        loaded
                            ? _buidDetials(
                                context,
                                userTypeRecorde
                                    .indexWhere((element) => element
                                        .account_type_name
                                        .toLowerCase()
                                        .startsWith(
                                            selectedValue!.toLowerCase()))
                                    .toString())
                            : Icon(Icons.no_accounts),
                        //  Icon(Icons.directions_bike),
                        loaded
                            ? _buildAddress(context)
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
                                        valueColor: new AlwaysStoppedAnimation<
                                                Color>(
                                            Colors.red), //choose your own color
                                      )),
                                    ))
                                  ]),
                      ],
                    ),
                  )),
            )));
  }

  Widget _buildAddress(BuildContext context) {
    setState(() {
      // _activeIndex = 2;
    });

    return SingleChildScrollView(
        physics: AlwaysScrollableScrollPhysics(),
        child: Container(
          height: SizeConfig.heightMultiplier! * 200,
          margin: EdgeInsets.all(20),
          child: Column(
            children: [
              InkWell(
                child: Row(
                  children: [
                    Icon(
                      Icons.add_location,
                      color: Colors.red,
                      size: SizeConfig.imageSizeMultiplier! * 10,
                    ),
                    SizedBox(
                      width: SizeConfig.widthMultiplier,
                    ),
                    Text(
                        lang == 'en'
                            ? "tap to add new address by using GPS"
                            : "انقر للحصول على موقع الحالي باستخدامGPS",
                        style: TextStyle(
                            color: Colors.red,
                            fontSize: SizeConfig.textMultiplier! * 1.5))
                  ],
                ),
                onTap: () async {
                  position = await _getGeoLocationPosition();

                  location =
                      'Lat: ${position!.latitude} , Long: ${position!.longitude}';
                  GetAddressFromLatLong(position!);
                },
              ),
              SizedBox(
                height: SizeConfig.heightMultiplier! * 1.5,
              ),
              Container(
                  // alignment: Alignment.centerLeft,
                  height: SizeConfig.heightMultiplier! * 8,
                  width: SizeConfig.widthMultiplier! * 90,
                  padding: EdgeInsets.only(
                      left: SizeConfig.widthMultiplier! * 3,
                      right: SizeConfig.widthMultiplier! * 3),
                  child: Row(children: [
                    Expanded(
                      child: Container(
                        // alignment: Alignment.centerLeft,
                        height: SizeConfig.heightMultiplier! * 8,
                        // width: SizeConfig.widthMultiplier! * 50,
                        padding: EdgeInsets.only(
                            left: SizeConfig.widthMultiplier! * 3,
                            right: SizeConfig.widthMultiplier! * 3),
                        decoration: BoxDecoration(
                          //  color: Colors.red,
                          border: Border.all(
                              color: Color(0xffD5D3D3), // set border color
                              width: 1.5), // set border width
                          borderRadius: const BorderRadius.all(Radius.circular(
                              10.0)), // set rounded corner radius
                        ),
                        child: TextFormField(
                          controller: locationAddress,
                          textAlign:
                              lang == 'ar' ? TextAlign.right : TextAlign.left,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2,
                          ),
                          decoration: InputDecoration(
                            contentPadding: EdgeInsets.zero,
                            errorStyle: TextStyle(height: 0),
                            hintStyle: TextStyle(
                              color: Color(0xff707070),
                              fontSize: SizeConfig.textMultiplier! * 1.5,
                              fontFamily: "Arial",
                              fontWeight: FontWeight.normal,
                            ),
                            border: InputBorder.none,
                          ),
                          onSaved: (value) {
                            //  OTP.text = value!;
                          },
                        ),
                      ),
                    ),
                    SizedBox(
                      width: SizeConfig.widthMultiplier,
                    ),
                    InkWell(
                      child: Container(
                        height: SizeConfig.heightMultiplier! * 8,
                        width: SizeConfig.widthMultiplier! * 15,
                        decoration: BoxDecoration(
                          color: Color(0xffEA2127),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Center(
                          child: Text(
                            lang == 'en' ? "Add" : "أضف",
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: SizeConfig.textMultiplier! * 2,
                                fontWeight: FontWeight.normal,
                                fontFamily: 'Arial'),
                          ),
                        ),
                      ),
                      onTap: () async {
                        if (locationAddress.text.length > 6) {
                          final response = await http
                              .post(
                                  Uri.parse(
                                      'http://mse.mahgoubsons.com/api/create/delivery_addresses'),
                                  headers: {
                                    "TRONGATETOKEN": token,
                                  },
                                  body: json.encode(
                                    {"delivery_address": locationAddress.text},
                                  ))
                              .then((value) {
                            print("value address   ${value}}");
                            addresses.clear();
                            locationAddress.clear();
                            fetchAddressList(token).then((value) {
                              addressesList.clear();
                              for (int i = 0; i < addresses.length; i++) {
                                addressesList.add(TextEditingController(
                                    text: addresses[i].delivery_address));
                              }
                            });
                          });
                        } else {
                          setState(() {
                            _absorbing = true;
                          });
                          ErroMsg(context).snackBarWithCallback(
                              lang == 'en'
                                  ? "Enter Address at least length 6"
                                  : "ارجوا ادخال عنوان صحيح  ", () {
                            setState(() {
                              _absorbing = false;
                            });
                          });
                        }
                      },
                    ),
                  ]) //BoxDecoration
                  ),
              Container(
                margin: const EdgeInsets.only(left: 15, right: 15),
                child: Divider(
                  color: Colors.red[300],
                  thickness: 1,
                ),
              ),
              SizedBox(
                height: SizeConfig.heightMultiplier! * 1.5,
              ),
              GridView.builder(
                  scrollDirection: Axis.vertical,
                  shrinkWrap: true,
                  physics: ScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 1,
                    mainAxisExtent: SizeConfig.heightMultiplier! * 25,
                  ),
                  itemCount: addresses.length,
                  itemBuilder: (BuildContext ctx, i) {
                    return Container(
                        //  color: Colors.red,
                        margin: EdgeInsets.only(
                            top: SizeConfig.heightMultiplier! * 2,
                            left: SizeConfig.widthMultiplier! * 2.5,
                            right: SizeConfig.widthMultiplier! * 2.5),
                        height: SizeConfig.heightMultiplier! * 25,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: Color(0xffe2e2e2),
                          ),
                        ),
                        child: Row(
                            mainAxisAlignment: MainAxisAlignment
                                .start, //Center Row contents horizontally,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                // color: Colors.red,
                                width: SizeConfig.widthMultiplier! * 10,
                                height: SizeConfig.heightMultiplier! * 15,
                                alignment: Alignment.center,
                                child: Text(
                                  "${i + 1}",
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontSize:
                                          SizeConfig.textMultiplier! * 2.5,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              Expanded(
                                  child: Container(
                                      width: SizeConfig.widthMultiplier! * 20,
                                      decoration: BoxDecoration(
                                        // color: Colors.amber,
                                        borderRadius: BorderRadius.only(
                                            topRight: lang == 'en'
                                                ? Radius.circular(20)
                                                : Radius.circular(0),
                                            topLeft: lang == 'ar'
                                                ? Radius.circular(20)
                                                : Radius.circular(0),
                                            bottomRight: lang == 'en'
                                                ? Radius.circular(20)
                                                : Radius.circular(0),
                                            bottomLeft: lang == 'ar'
                                                ? Radius.circular(20)
                                                : Radius.circular(0)),
                                        border: Border.all(
                                          color: Color.fromARGB(
                                              255, 185, 185, 185),
                                        ),
                                      ),
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment
                                            .start, //Center Row contents horizontally,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                              margin: EdgeInsets.all(5),
                                              height:
                                                  SizeConfig.heightMultiplier! *
                                                      15,
                                              decoration: BoxDecoration(
                                                borderRadius: BorderRadius.all(
                                                    Radius.circular(20)),
                                                color: Color.fromARGB(
                                                    255, 231, 230, 230),
                                                border: Border.all(
                                                  color: Color.fromARGB(
                                                      255, 185, 185, 185),
                                                ),
                                              ),
                                              child: TextFormField(
                                                  controller: addressesList[i],
                                                  style: TextStyle(
                                                      color: Color(0xff707070),
                                                      fontSize: SizeConfig
                                                              .textMultiplier! *
                                                          1.5,
                                                      fontWeight:
                                                          FontWeight.normal),
                                                  decoration:
                                                      new InputDecoration(
                                                    counterStyle: TextStyle(
                                                        color:
                                                            Color(0xff707070),
                                                        fontSize: SizeConfig
                                                                .textMultiplier! *
                                                            1.5,
                                                        fontWeight:
                                                            FontWeight.normal),
                                                    counterText: '',
                                                    border: InputBorder.none,
                                                    hintText: '',
                                                    hintStyle: TextStyle(
                                                        color:
                                                            Color(0xff707070),
                                                        fontSize: SizeConfig
                                                                .textMultiplier! *
                                                            1.5,
                                                        fontWeight:
                                                            FontWeight.normal),
                                                  ),
                                                  keyboardType:
                                                      TextInputType.multiline,
                                                  maxLines: 15)),
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment
                                                .end, //Center Row contents horizontally,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.end,
                                            children: [
                                              SizedBox(
                                                width:
                                                    SizeConfig.widthMultiplier,
                                              ),
                                              InkWell(
                                                child: Container(
                                                  height: SizeConfig
                                                          .heightMultiplier! *
                                                      5,
                                                  width: SizeConfig
                                                          .widthMultiplier! *
                                                      15,
                                                  decoration: BoxDecoration(
                                                    color: Color(0xffEA2127),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            5),
                                                  ),
                                                  child: Center(
                                                    child: Text(
                                                      lang == 'en'
                                                          ? "Edit"
                                                          : "حفظ",
                                                      style: TextStyle(
                                                          color: Colors.white,
                                                          fontSize: SizeConfig
                                                                  .textMultiplier! *
                                                              2,
                                                          fontWeight:
                                                              FontWeight.normal,
                                                          fontFamily: 'Arial'),
                                                    ),
                                                  ),
                                                ),
                                                onTap: () async {
                                                  ////api/update/delivery_addresses/{id}
                                                  if (addressesList[i]
                                                          .text
                                                          .length >
                                                      6) {
                                                    final response = await http
                                                        .post(
                                                            Uri.parse(
                                                                'http://mse.mahgoubsons.com/api/update/delivery_addresses/${addresses[i].id}'),
                                                            headers: {
                                                              "TRONGATETOKEN":
                                                                  token,
                                                            },
                                                            body: json.encode(
                                                              {
                                                                "delivery_address":
                                                                    addressesList[
                                                                            i]
                                                                        .text
                                                              },
                                                            ))
                                                        .then((value) {
                                                      if (value.statusCode ==
                                                          200) {
                                                        print(
                                                            "delete value   ${value}}");
                                                        setState(() {
                                                          _absorbing = true;
                                                        });
                                                        acceptMsg(context)
                                                            .snackBarWithCallback(
                                                                lang == 'en'
                                                                    ? "accomplished successfully"
                                                                    : "تم حفظ العنوان بنجاح",
                                                                () {
                                                          setState(() {
                                                            _absorbing = false;
                                                          });
                                                        });

                                                        addresses.clear();
                                                        TextController.clear();
                                                        fetchAddressList(token);
                                                      } else {
                                                        setState(() {
                                                          _absorbing = true;
                                                        });
                                                        ErroMsg(context)
                                                            .snackBarWithCallback(
                                                                value.body, () {
                                                          setState(() {
                                                            _absorbing = false;
                                                          });
                                                        });
                                                      }
                                                    });
                                                  } else {
                                                    setState(() {
                                                      _absorbing = true;
                                                    });
                                                    ErroMsg(context)
                                                        .snackBarWithCallback(
                                                            lang == 'en'
                                                                ? "Enter Address at least length 6"
                                                                : "ارجوا ادخال عنوان صحيح  ",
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
                                                    4,
                                              ),
                                              InkWell(
                                                child: Container(
                                                  height: SizeConfig
                                                          .heightMultiplier! *
                                                      5,
                                                  width: SizeConfig
                                                          .widthMultiplier! *
                                                      15,
                                                  decoration: BoxDecoration(
                                                    color: Color(0xffEA2127),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            5),
                                                  ),
                                                  child: Center(
                                                    child: Text(
                                                      lang == 'en'
                                                          ? "delete"
                                                          : "حذف",
                                                      style: TextStyle(
                                                          color: Colors.white,
                                                          fontSize: SizeConfig
                                                                  .textMultiplier! *
                                                              2,
                                                          fontWeight:
                                                              FontWeight.normal,
                                                          fontFamily: 'Arial'),
                                                    ),
                                                  ),
                                                ),
                                                onTap: () async {
                                                  // /api/delete/delivery_addresses/{id}
                                                  final response =
                                                      await http.delete(
                                                    Uri.parse(
                                                        'http://mse.mahgoubsons.com/api/delete/delivery_addresses/${addresses[i].id}'),
                                                    headers: {
                                                      "TRONGATETOKEN": token,
                                                    },
                                                  ).then((value) {
                                                    print(
                                                        "delete value   ${value}}");
                                                    setState(() {
                                                      _absorbing = true;
                                                    });
                                                    acceptMsg(context)
                                                        .snackBarWithCallback(
                                                            lang == 'en'
                                                                ? "this address deleted"
                                                                : "تم حذف العنوان بنجاح",
                                                            () {
                                                      setState(() {
                                                        _absorbing = false;
                                                      });
                                                    });

                                                    addresses.clear();
                                                    TextController.clear();
                                                    fetchAddressList(token);
                                                  });
                                                },
                                              ),
                                              SizedBox(
                                                width: SizeConfig
                                                        .widthMultiplier! *
                                                    2,
                                              ),
                                            ],
                                          )
                                        ],
                                      )))
                            ]));
                  })
            ],
          ),
        ));
  }

  Widget _buidDetials(BuildContext context, String selected) {
    setState(() {
      //    _activeIndex = 1;
    });
    return (selected == "0")
        ? FarmerRegistration(
            name1: name1.text,
            name2: name2.text,
            name3: name3.text,
            mobile: mobile.text,
            address: userData.location_name,
            password_repeat: "",
            password: " ",
          )
        : (selected == "1")
            ? UnionReg(
                name1: name1.text,
                name2: name2.text,
                name3: name3.text,
                mobile: mobile.text,
                address: userData.location_name,
              )
            : (selected == "2")
                ? CorporateRegister(
                    name1: name1.text,
                    name2: name2.text,
                    name3: name3.text,
                    mobile: mobile.text,
                    address: userData.location_name,
                  )
                : (selected == "3")
                    ?
                    //   print(selectedValue!.contains("NGO"));
                    NGORegistration(
                        name1: name1.text,
                        name2: name2.text,
                        name3: name3.text,
                        mobile: mobile.text,
                        address: userData.location_name,
                      )
                    : (selected == "4")
                        ? govermentRegistration(
                            name1: name1.text,
                            name2: name2.text,
                            name3: name3.text,
                            mobile: mobile.text,
                            address: userData.location_name,
                          )
                        : (selected == "5")
                            ? distributorRegistration(
                                name1: name1.text,
                                name2: name2.text,
                                name3: name3.text,
                                mobile: mobile.text,
                                address: userData.location_name,
                              )
                            : Center(child: Icon(Icons.no_accounts));

    //  Center(child: Icon(Icons.no_accounts));
  }

  Widget _buildFirstPage(BuildContext context) {
    setState(() {
      // _activeIndex = 0;
    });
    return SingleChildScrollView(
      physics: AlwaysScrollableScrollPhysics(),
      child: Center(
          child: Container(
        padding: EdgeInsets.only(
            top: SizeConfig.heightMultiplier! * 4,
            left: SizeConfig.widthMultiplier! * 4,
            right: SizeConfig.widthMultiplier! * 4),
        width: SizeConfig.widthMultiplier! * 100,
        height: SizeConfig.heightMultiplier! * 120,
        decoration: BoxDecoration(
          //  color: Colors.blue,
          borderRadius: BorderRadius.circular(18),
        ),

        child: Column(
          children: <Widget>[
            Flexible(
              flex: 2,
              fit: FlexFit.loose,
              child: Row(
                mainAxisAlignment:
                    MainAxisAlignment.start, //Center Row contents horizontally,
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
                        mainAxisAlignment: MainAxisAlignment
                            .start, //Center Row contents horizontally,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            height: SizeConfig.heightMultiplier! * 6,
                          ),
                          Text(
                            "${getLang(context, "Welcome to")} ",
                            style: TextStyle(
                                color: Color(0xff606061),
                                fontSize: SizeConfig.textMultiplier! * 2,
                                fontWeight: FontWeight.bold,
                                fontFamily: "Arial"),
                          ),
                          Align(
                            alignment: lang == 'ar'
                                ? Alignment.centerRight
                                : Alignment.centerLeft,
                            child: Text(
                              "${getLang(context, "MSE Login Detials")} ",
                              style: TextStyle(
                                  color: Color(0xffEA2127),
                                  fontSize: SizeConfig.textMultiplier! * 2.5,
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
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              "assets/registerImage.png",
                              fit: BoxFit.fill,
                              width: SizeConfig.widthMultiplier! * 30,
                              height: SizeConfig.heightMultiplier! * 12,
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
              height: SizeConfig.heightMultiplier! * 2,
            ), //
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
                  "${getLang(context, "note:(you cant edit your phone number)")}",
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
                padding: EdgeInsets.only(
                    left: SizeConfig.widthMultiplier! * 2,
                    right: SizeConfig.widthMultiplier!),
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
                      Radius.circular(10.0)), // set rounded corner radius
                ),
                child: TextFormField(
                  readOnly: true,
                  key: formFieldKey,
                  validator: (value) {
                    print(
                        "validator ${mobile.text.toString().startsWith('249')}");
                    if (value!.isEmpty) {
                      setState(() {
                        mobile1 = false;
                      });
                      return '';
                    } else if (!mobile.text.toString().startsWith('249')) {
                      setState(() {
                        mobile1 = false;
                      });
                      print("done");
                      return '';
                    } else {
                      setState(() {
                        mobile1 = true;
                      });
                    }
                    return null;
                  },

                  controller: mobile,
                  // textDirection: ui.TextDirection.ltr,
                  // textAlignVertical: TextAlignVertical.center,
                  keyboardType: TextInputType.number,
                  inputFormatters: <TextInputFormatter>[
                    LengthLimitingTextInputFormatter(12),
                    FilteringTextInputFormatter.digitsOnly
                  ], // Only numbers can be entered
                  textAlign: lang == 'ar' ? TextAlign.right : TextAlign.left,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: SizeConfig.textMultiplier! * 2,
                  ),
                  decoration: InputDecoration(
                    errorStyle: TextStyle(height: 0),
                    contentPadding:
                        EdgeInsets.only(bottom: SizeConfig.heightMultiplier! * 2
                            // HERE THE IMPORTANT PART
                            ),
                    hintStyle: TextStyle(
                      color: Color(0xff707070),
                      fontSize: SizeConfig.textMultiplier! * 1.5,
                      fontFamily: "Arial",
                      fontWeight: FontWeight.normal,
                    ),
                    border: InputBorder.none,
                    hintText: "249",
                  ),

                  onSaved: (value) {
                    mobile.text = value!;
                  },
                ), //BoxDecoration
              ),
              //Container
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
                  "${getLang(context, "Update Your Details")}",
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
                      mainAxisAlignment: MainAxisAlignment
                          .start, //Center Row contents horizontally,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Container(
                            padding: EdgeInsets.only(
                                left: SizeConfig.widthMultiplier! * 2,
                                right: SizeConfig.widthMultiplier! * 2),
                            height: SizeConfig.heightMultiplier! * 8,
                            // width: SizeConfig.widthMultiplier! * 90,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(
                                  color: firstName
                                      ? const Color(0xffD5D3D3)
                                      : Colors.red, // set border color
                                  width: 1.5), // set border width
                              borderRadius: const BorderRadius.all(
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
                                fontSize: SizeConfig.textMultiplier! * 2,
                              ),
                              decoration: InputDecoration(
                                errorStyle: TextStyle(height: 0),
                                contentPadding: EdgeInsets.only(
                                    bottom: SizeConfig.heightMultiplier! * 2
                                    // HERE THE IMPORTANT PART
                                    ),
                                hintStyle: TextStyle(
                                  color: Color(0xff707070),
                                  fontSize: SizeConfig.textMultiplier! * 1.5,
                                  fontFamily: "Arial",
                                  fontWeight: FontWeight.normal,
                                ),
                                border: InputBorder.none,
                                hintText: getLang(context, "First Name"),
                              ),
                              validator: (value) {
                                if (value!.isEmpty) {
                                  setState(() {
                                    firstName = false;
                                  });
                                  return '';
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
                              left: SizeConfig.widthMultiplier! * 2,
                              right: SizeConfig.widthMultiplier! * 2),
                          height: SizeConfig.heightMultiplier! * 8,
                          //  width: SizeConfig.widthMultiplier! * 90,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(
                                color: secondName
                                    ? const Color(0xffD5D3D3)
                                    : Colors.red, // set border color
                                width: 1.5), // set border width
                            borderRadius: const BorderRadius.all(
                                Radius.circular(
                                    10.0)), // set rounded corner radius
                          ),
                          child: TextFormField(
                            controller: name2,
                            textAlign:
                                lang == 'ar' ? TextAlign.right : TextAlign.left,
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: SizeConfig.textMultiplier! * 2,
                            ),
                            decoration: InputDecoration(
                              errorStyle: TextStyle(height: 0),
                              contentPadding: EdgeInsets.only(
                                  bottom: SizeConfig.heightMultiplier! * 2
                                  // HERE THE IMPORTANT PART
                                  ),
                              hintStyle: TextStyle(
                                color: Color(0xff707070),
                                fontSize: SizeConfig.textMultiplier! * 1.5,
                                fontFamily: "Arial",
                                fontWeight: FontWeight.normal,
                              ),
                              border: InputBorder.none,
                              hintText: getLang(context, "Second Name"),
                            ),
                            validator: (value) {
                              if (value!.isEmpty) {
                                setState(() {
                                  secondName = false;
                                });
                                return '';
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
                              left: SizeConfig.widthMultiplier! * 2,
                              right: SizeConfig.widthMultiplier! * 2),
                          height: SizeConfig.heightMultiplier! * 8,
                          width: SizeConfig.widthMultiplier! * 90,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(
                                color: thirdName
                                    ? const Color(0xffD5D3D3)
                                    : Colors.red, // set border color
                                width: 1.5), // set border width
                            borderRadius: const BorderRadius.all(
                                Radius.circular(
                                    10.0)), // set rounded corner radius
                          ),
                          child: TextFormField(
                            controller: name3,
                            //  textAlignVertical: TextAlignVertical.center,
                            textAlign:
                                lang == 'ar' ? TextAlign.right : TextAlign.left,
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: SizeConfig.textMultiplier! * 2,
                            ),
                            decoration: InputDecoration(
                              errorStyle: TextStyle(height: 0),
                              contentPadding: EdgeInsets.only(
                                  bottom: SizeConfig.heightMultiplier! * 2
                                  // HERE THE IMPORTANT PART
                                  ),
                              hintStyle: TextStyle(
                                color: Color(0xff707070),
                                fontSize: SizeConfig.textMultiplier! * 1.5,
                                fontFamily: "Arial",
                                fontWeight: FontWeight.normal,
                              ),
                              border: InputBorder.none,
                              hintText: getLang(context, "Third Name"),
                            ),
                            validator: (value) {
                              if (value!.isEmpty) {
                                setState(() {
                                  thirdName = false;
                                });
                                return '';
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
                mainAxisAlignment: MainAxisAlignment
                    .center, //Center Row contents horizontally,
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
                                : Colors.red, // set border color
                            width: 1.5), // set border width
                        borderRadius: const BorderRadius.all(
                            Radius.circular(10.0)), // set rounded corner radius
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
                                      getLang(context, "User type"),
                                      style: TextStyle(
                                          color: Color(0xff707070),
                                          fontSize:
                                              SizeConfig.textMultiplier! * 1.5,
                                          fontWeight: FontWeight.normal),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                              items: userTypeRecorde
                                  .map((item) => DropdownMenuItem<String>(
                                        value: item.account_type_name,
                                        child: Text(
                                          item.account_type_name,
                                          style: TextStyle(
                                            fontSize:
                                                SizeConfig.textMultiplier! * 2,
                                            fontWeight: FontWeight.normal,
                                            color: Color(0xff707070),
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ))
                                  .toList(),
                              value: selectedValue,
                              onChanged: (value) {
                                setState(() {
                                  setState(() {
                                    selectedValue = value as String;
                                    index = userTypeRecorde.indexWhere(
                                        (element) => element.account_type_name
                                            .toLowerCase()
                                            .startsWith(
                                                selectedValue!.toLowerCase()));
                                    print(
                                        "selectedValue ${selectedValue} value ${value} index ${index}");
                                  });
                                });
                              },

                              ///hide icon
                              icon: RotatedBox(
                                quarterTurns: lang == 'ar' ? 0 : 0,
                                child: Icon(
                                  Icons.arrow_forward_ios_sharp,
                                  size: SizeConfig.imageSizeMultiplier! * 2,
                                  color: Colors.white,
                                ),
                              ),
                              dropdownMaxHeight: 200,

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
                                  size: SizeConfig.imageSizeMultiplier! * 3,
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
                                  element.visitChildElements((element) {
                                    Actions.invoke(
                                        element, const ActivateIntent());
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
            //=============================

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
                              : Colors.red, // set border color
                          width: 1.5), // set border width
                      borderRadius: const BorderRadius.all(
                          Radius.circular(10.0)), // set rounded corner radius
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
                            bottom: SizeConfig.heightMultiplier! * 2
                            // HERE THE IMPORTANT PART
                            ),
                        hintStyle: TextStyle(
                          color: Color(0xff707070),
                          fontSize: SizeConfig.textMultiplier! * 1.5,
                          fontFamily: "Arial",
                          fontWeight: FontWeight.normal,
                        ),
                        border: InputBorder.none,
                        hintText: getLang(context, "Farm Location"),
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
                              : Colors.red, // set border color
                          width: 1.5), // set border width
                      borderRadius: const BorderRadius.all(
                          Radius.circular(10.0)), // set rounded corner radius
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
                            bottom: SizeConfig.heightMultiplier! * 2
                            // HERE THE IMPORTANT PART
                            ),
                        hintStyle: TextStyle(
                          color: Color(0xff707070),
                          fontSize: SizeConfig.textMultiplier! * 1.5,
                          fontFamily: "Arial",
                          fontWeight: FontWeight.normal,
                        ),
                        border: InputBorder.none,
                        hintText: getLang(context, "Farm Size (Feddan)"),
                      ),
                      validator: (value) {
                        if (value!.isEmpty) {
                          setState(() {
                            farmSizeFlag = false;
                          });
                          return lang == 'en'
                              ? 'it is empty'
                              : "ارجوا ادخال حجم المزرعة";
                        } else if (FarmSize.text.toString().startsWith('-')) {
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
                mainAxisAlignment:
                    MainAxisAlignment.start, //Center Row contents horizontally,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                      child: Container(
                          padding: EdgeInsets.only(
                              left: SizeConfig.widthMultiplier! * 2.5),
                          //  color: Colors.red,
                          //alignment: Alignment.centerLeft,
                          child: RichText(
                            text: TextSpan(
                              text: getLang(context, "Crops Farmed"),
                              style: TextStyle(
                                  color: Colors.black,
                                  fontSize: SizeConfig.textMultiplier! * 2.2,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'Arial'),
                              children: <TextSpan>[
                                TextSpan(
                                  text:
                                      " ${crop.length} ${getLang(context, "Crops available")}",
                                  style: TextStyle(
                                      color: Colors.red,
                                      fontSize:
                                          SizeConfig.textMultiplier! * 1.5,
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
                      lang == "en" ? " * Select crops" : " * اختر المحصول",
                      style: TextStyle(
                          color: Colors.red,
                          fontSize: SizeConfig.textMultiplier! * 1.4),
                    ),
                  ))
                ],
              ),
            SizedBox(height: SizeConfig.heightMultiplier!),
            ChipsChoice<String>.multiple(
              choiceStyle: // Choice item style configuration
                  C2ChoiceStyle(
                      labelStyle:
                          TextStyle(fontSize: SizeConfig.textMultiplier! * 1.2),
                      color: Colors.red),
              choiceActiveStyle: C2ChoiceStyle(
                borderColor: Colors.red,
                labelStyle: TextStyle(
                    color: Colors.red,
                    fontSize: SizeConfig.textMultiplier! * 1.2),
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
            ),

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
                            color: Colors.red, shape: BoxShape.circle),
                        child: SizedBox(
                          width: double.infinity,
                          child: IconButton(
                            padding: EdgeInsets.zero,
                            icon: Icon(Icons.lock_outline_rounded,
                                color: Colors.white),
                            iconSize: SizeConfig.imageSizeMultiplier! * 5,
                            onPressed: () async {
                              final response = await http.post(
                                  Uri.parse(
                                      'http://mse.mahgoubsons.com/accounts/submit_mobile_number_api'),
                                  body: json.encode(
                                    {"mobile_number": mobile.text},
                                  ));
                              print(response.statusCode);
                              if (response.statusCode == 200) {
                                print("response.body ${response.body}");
                                Navigator.of(context).pushAndRemoveUntil(
                                    MaterialPageRoute(
                                        builder: (context) => OtpUpdateRequest(
                                            SmsKey: response.body.toString(),
                                            Mobile: userData.mobile_number)),
                                    (route) => false);
                              } else {
                                setState(() {
                                  _absorbing = true;
                                });
                                ErroMsg(context).snackBarWithCallback(
                                    'Faild in create OTP contact customer service',
                                    () {
                                  setState(() {
                                    _absorbing = false;
                                  });
                                });
                              }
                              /*  position = await _getGeoLocationPosition();
                              location =
                                  'Lat: ${position!.latitude} , Long: ${position!.longitude}';
                              GetAddressFromLatLong(position!).then((value) {
                                setState(() {
                                  flagGetLocation = true;
                                });
                              });
                              ;*/
                            },
                          ),
                        ),
                      ),
                      SizedBox(
                        width: SizeConfig.heightMultiplier! * 1.2,
                      ),
                      InkWell(
                        child: //
                            Text(
                          getLang(context, "tap to reset your password"),
                          style: TextStyle(
                              color: Colors.red,
                              fontSize: SizeConfig.textMultiplier! * 1.5,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Arial'),
                        ),
                        onTap: () async {
                          final response = await http.post(
                              Uri.parse(
                                  'http://mse.mahgoubsons.com/accounts/submit_mobile_number_api'),
                              body: json.encode(
                                {"mobile_number": mobile.text},
                              ));
                          print(response.statusCode);
                          if (response.statusCode == 200) {
                            print("response.body ${response.body}");
                            Navigator.of(context).pushAndRemoveUntil(
                                MaterialPageRoute(
                                    builder: (context) => OtpUpdateRequest(
                                          SmsKey: response.body.toString(),
                                          Mobile: userData.mobile_number,
                                        )),
                                (route) => false);
                          } else {
                            setState(() {
                              _absorbing = true;
                            });
                            ErroMsg(context).snackBarWithCallback(
                                'Faild in create OTP contact customer service',
                                () {
                              setState(() {
                                _absorbing = false;
                              });
                            });
                          }
                        },
                      ),


                    ]))),
            //delete account
            InkWell(
              child: //
              Text(
                getLang(context, "delete account"),
                style: TextStyle(
                    color: Colors.red,
                    fontSize: SizeConfig.textMultiplier! * 1.5,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Arial'),
              ),
              onTap: () async {
                final response = await http.get(
                  Uri.parse(
                      'http://mse.mahgoubsons.com/accounts/delete_account_api'),
                    headers: {
                      "TRONGATETOKEN": token,
                    }
                );
                print(response.statusCode);
                if (response.statusCode == 200) {
                  print("response.body ${response.body}");

                  mySharedPreferences?.setBool('login', false);

                  Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(
                          builder: (context) => SplashScreen()),
                          (route) => false);

                  /*
                            Navigator.of(context).pushAndRemoveUntil(
                                MaterialPageRoute(
                                    builder: (context) => OtpUpdateRequest(
                                          SmsKey: response.body.toString(),
                                          Mobile: userData.mobile_number,
                                        )),
                                (route) => false);
                            */
                } else {
                  setState(() {
                    _absorbing = true;
                  });
                  ErroMsg(context).snackBarWithCallback(
                      'Faild in create OTP contact customer service',
                          () {
                        setState(() {
                          _absorbing = false;
                        });
                      });
                }
              },
            ),
            //dBox
            //Row
          ], //<Widget>[]

          crossAxisAlignment: CrossAxisAlignment.center,
        ), //Column
      ) //Padding
          ), //Container
    );
  }
}
