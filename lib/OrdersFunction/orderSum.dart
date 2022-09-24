import 'dart:async';
import 'dart:io';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:mse/API/addressCityApi.dart';
import 'package:mse/API/cartItemApi.dart';
import 'package:mse/Dash.dart';
import 'package:mse/MSG/errorMsg.dart';
import 'package:mse/applocal.dart';
import 'package:mse/cart.dart';
import 'package:mse/classe/addressCity.dart';
import 'package:mse/classe/cartItemClass.dart';
import 'package:mse/classe/delivery_address.dart';
import 'package:mse/classe/wareHouse.dart';
import 'package:mse/config.dart';
import 'package:mse/main.dart';
import 'package:mse/paymentMethod.dart';
import 'package:intl/intl.dart' as intl;

class OrderSum extends StatefulWidget {
  const OrderSum({Key? key}) : super(key: key);

  @override
  _OrderSumState createState() => _OrderSumState();
}

class _OrderSumState extends State<OrderSum> {
  double shipping = 0;
  final formatter = intl.NumberFormat.decimalPattern();
  int _index = 0;
  int _index1 = 0;
  Position? position;
  String? selectedValue;
  String? SelectedCitiesFee;

  //============error msg
  bool _absorbing = false;

  bool loaded = false;
  String? _chosenValue;
  var _value = 1;
  var _valuePickUP = 1;
  var _valueddress = 0;
  String selectedAddressId = "";
  String addressCode = "";
  String seletedWareHouseId = "";

  //===========================location

  String location = 'Null, Press Button';
  String Address = 'search';
  TextEditingController name1 = TextEditingController();
  TextEditingController name2 = TextEditingController();
  TextEditingController name3 = TextEditingController();
  TextEditingController locationAddress = TextEditingController();

  // TextEditingController DetailsAddress = TextEditingController();
  String SelectedAddressText = "";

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
      locationAddress.text = "$Address";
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
  var token;

  List<CartItemClass> MyCart = [];
  double total = 0;

///////====================all address
  List<DeliveryAddress> addresses = [];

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

  ////================fetch warehouse
  List<WareHouse> warehouse = [];

  Future<List<WareHouse>> fetchWarehouse() async {
    final response = await http
        .get(
      Uri.parse('http://mse.mahgoubsons.com/api/get/warehouses'),
    )
        .then((http.Response e) {
      if (e.statusCode == 200) {
        print("response.body in login ${e.body}");
        setState(() {
          var values = jsonDecode(e.body);
          if (values.length > 0) {
            for (int i = 0; i < values.length; i++) {
              if (values[i] != null) {
                Map<String, dynamic> map = values[i];
                warehouse.add(WareHouse.fromJson(map));

                //   print('Id-------${_slide_promo.lennvjhvgth}');
              }
            }
          }
        });
        return warehouse;
      } else {
        print("falied");
        return warehouse;
      }
    });
    return warehouse;
  }

  ///============Address Cities vCitiesCharge
  List<AddressCities> CitiesCharge = [];

  //====================keyboard open

  @override
  void initState() {
    super.initState();
    setState(() {
      lang = mySharedPreferences!.getString('lang');
      token = mySharedPreferences!.getString('token');

      CartItemAPI cartAPI = new CartItemAPI(token: token!);
      cartAPI.fetchCart().then((value) {
        setState(() {
          MyCart = value;

          print("value ${MyCart.length}");
          //print("cart ${jsonEncode(CartItemClass.fromJson(MyCart))}");

          // int i = 0;
          for (int i = 0; i < value.length; i++) {
            //   getImage = new GetPictureItemCartAPI(id: MyCart[i].item_id);

            //print(CartItemClass.fromJson(MyCart));

            double tax = double.parse(value[i].price) * (double.parse(value[i].tax_persengae) / 100)  * double.parse(value[i].item_qty);

            total = total + tax + ((double.parse(value[i].price) * double.parse(value[i].item_qty)) -
                    ((double.parse(value[i].price) *
                            double.parse(value[i].item_qty) *
                            double.parse(value[i].percentage)) /
                        100));
            ;

            //  getImageItem(value[i], i);

            //  widget.callbackFunction(widget.total);

          }
        });
        fetchAddressList(token).then((value) {
          selectedAddressId = addresses.first.id;
          SelectedAddressText = addresses.first.delivery_address;
          addressCode = addresses.first.address_code;
        });
        fetchWarehouse().then((value) {
          setState(() {
            AddressCityApi().fetchCities().then((value) {
              CitiesCharge = value;
              print("CitiesCharge ${CitiesCharge[1].name_en}");
              var index = CitiesCharge.indexWhere(
                  (element) => element.id == addresses.first.city_id);
              setState(() {
                shipping = double.parse(CitiesCharge[index].delivery_price);
              });

              print("shipping $shipping");
            });

            loaded = true;
          });
        });
      });
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  Widget build(BuildContext context) {
    final iskeyboard = MediaQuery.of(context).viewInsets.bottom != 0;
    return Scaffold(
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
                    //  left: SizeConfig.widthMultiplier!,
                    // right: SizeConfig.widthMultiplier!,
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
                  crossAxisAlignment: CrossAxisAlignment
                      .center, //Center Row contents vertically,
                  children: [
                    Flexible(
                      flex: 2,
                      fit: FlexFit.loose,
                      child: Container(
                        //   color: Colors.pink,
                        width: SizeConfig.widthMultiplier! * 10,
                        alignment: Alignment.centerLeft,
                        child: IconButton(
                          onPressed: () {
                            Navigator.of(context).push(MaterialPageRoute(
                                builder: (context) => Cart()));
                          },
                          icon: Icon(Icons.arrow_back_ios_sharp,
                              color: Colors.white,
                              size: SizeConfig.imageSizeMultiplier! * 5),
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 9,
                      child: Container(
                        //   color: Colors.red,
                        alignment: Alignment.center,
                        margin: EdgeInsets.only(
                            //   top: SizeConfig.heightMultiplier! * 4,
                            left: SizeConfig.widthMultiplier!,
                            right: SizeConfig.widthMultiplier!),
                        child: Text(
                          getLang(context, "Order Summery"),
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
          ),
        ),
        bottomSheet: (!iskeyboard)
            ? Container(
                padding: EdgeInsets.only(
                    top: SizeConfig.heightMultiplier! * 2.5,
                    left: SizeConfig.widthMultiplier!,
                    right: SizeConfig.widthMultiplier!),
                // color: Colors.green,
                height: SizeConfig.heightMultiplier! * 35,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: Color(0xfff1f1f1),
                  ),
                ),
                child: Column(
                    mainAxisAlignment: MainAxisAlignment
                        .center, //Center Column contents vertically,
                    crossAxisAlignment: CrossAxisAlignment
                        .center, //Center Column contents horizontally,
                    children: [
                      Container(
                          // color: Colors.red,
                          height: SizeConfig.heightMultiplier! * 5,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment
                                .center, //Center Row contents horizontally,
                            crossAxisAlignment: CrossAxisAlignment
                                .center, //Center Row contents vertically,
                            children: [
                              Container(
                                alignment: lang == 'en'
                                    ? Alignment.centerLeft
                                    : Alignment.centerRight,
                                width: SizeConfig.widthMultiplier! * 30,
                                margin: EdgeInsets.only(
                                    left: lang == 'en'
                                        ? SizeConfig.heightMultiplier! * 2.2
                                        : 0,
                                    right: lang == 'ar'
                                        ? SizeConfig.heightMultiplier! * 2.2
                                        : 0),
                                child: Text(
                                  getLang(context, "Total"),
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontSize:
                                          SizeConfig.textMultiplier! * 1.5,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: 'Arial'),
                                ),
                              ),
                              Spacer(),
                              Expanded(
                                  child: Container(
                                alignment: Alignment.centerRight,
                                // color: Colors.amber,
                                width: SizeConfig.widthMultiplier! * 15,
                                margin: EdgeInsets.only(
                                    right: SizeConfig.widthMultiplier! * 5),
                                child: Text(
                                  "${formatter.format(total)} SDG",
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontSize:
                                          SizeConfig.textMultiplier! * 1.4,
                                      fontWeight: FontWeight.normal,
                                      fontFamily: 'Arial'),
                                ),
                              ))
                            ],
                          )),
                      if (_value == 1)
                        Container(
                            // color: Colors.red,
                            height: SizeConfig.heightMultiplier! * 5,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment
                                  .center, //Center Row contents horizontally,
                              crossAxisAlignment: CrossAxisAlignment
                                  .center, //Center Row contents vertically,
                              children: [
                                Container(
                                  alignment: lang == 'en'
                                      ? Alignment.centerLeft
                                      : Alignment.centerRight,
                                  width: SizeConfig.widthMultiplier! * 30,
                                  margin: EdgeInsets.only(
                                      left: lang == 'en'
                                          ? SizeConfig.heightMultiplier! * 2.2
                                          : 0,
                                      right: lang == 'ar'
                                          ? SizeConfig.heightMultiplier! * 2.2
                                          : 0),
                                  child: Text(
                                    getLang(context, "Shipping"),
                                    style: TextStyle(
                                        color: Colors.green,
                                        fontSize:
                                            SizeConfig.textMultiplier! * 1.5,
                                        fontWeight: FontWeight.bold,
                                        fontFamily: 'Arial'),
                                  ),
                                ),
                                Spacer(),
                                Expanded(
                                    child: Container(
                                  alignment: Alignment.centerRight,
                                  // color: Colors.amber,
                                  width: SizeConfig.widthMultiplier! * 15,
                                  margin: EdgeInsets.only(
                                      right: SizeConfig.widthMultiplier! * 5),
                                  child: Text(
                                    "${formatter.format(shipping)} SDG",
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize:
                                            SizeConfig.textMultiplier! * 1.4,
                                        fontWeight: FontWeight.normal,
                                        fontFamily: 'Arial'),
                                  ),
                                ))
                              ],
                            )),
                      Divider(color: Colors.blueGrey),
                      Container(
                          // color: Colors.red,
                          height: SizeConfig.heightMultiplier! * 5,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment
                                .center, //Center Row contents horizontally,
                            crossAxisAlignment: CrossAxisAlignment
                                .center, //Center Row contents vertically,
                            children: [
                              Container(
                                alignment: lang == 'en'
                                    ? Alignment.centerLeft
                                    : Alignment.centerRight,
                                width: SizeConfig.widthMultiplier! * 30,
                                margin: EdgeInsets.only(
                                    left: lang == 'en'
                                        ? SizeConfig.heightMultiplier! * 2.2
                                        : 0,
                                    right: lang == 'ar'
                                        ? SizeConfig.heightMultiplier! * 2.2
                                        : 0),
                                child: Text(
                                  getLang(context, "Total Amount"),
                                  style: TextStyle(
                                      color: Colors.red,
                                      fontSize:
                                          SizeConfig.textMultiplier! * 1.5,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: 'Arial'),
                                ),
                              ),
                              Spacer(),
                              Expanded(
                                  child: Container(
                                alignment: Alignment.centerRight,
                                // color: Colors.amber,
                                width: SizeConfig.widthMultiplier! * 15,
                                margin: EdgeInsets.only(
                                    right: SizeConfig.widthMultiplier! * 5),
                                child: Text(
                                  _value == 1
                                      ? "${formatter.format(shipping + total)} SDG"
                                      : "${formatter.format(total)} SDG",
                                  style: TextStyle(
                                      color: Colors.red,
                                      fontSize:
                                          SizeConfig.textMultiplier! * 1.4,
                                      fontWeight: FontWeight.normal,
                                      fontFamily: 'Arial'),
                                ),
                              ))
                            ],
                          )),
                      Row(
                        mainAxisAlignment: MainAxisAlignment
                            .center, //Center Row contents horizontally,
                        crossAxisAlignment: CrossAxisAlignment
                            .center, //Center Row contents vertically,
                        children: [
                          InkWell(
                            onTap: () async {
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
                                          children: const [
                                            // The loading indicator
                                            CircularProgressIndicator(
                                                color: Colors.red),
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
                              print(
                                  "selectedAddressId ${selectedAddressId}  SelectedAddressText${SelectedAddressText} deliveryOrPickup ${_value} ");

                              if (_value == 2 && selectedValue != null) {
                                await Future.delayed(const Duration(seconds: 3))
                                    .then((value) {
                                  Navigator.of(context).pop();
                                  mySharedPreferences!
                                      .setString("address_id", selectedValue!);
                                  mySharedPreferences!.setString(
                                      "address_code",
                                      lang == 'en'
                                          ? warehouse[warehouse.indexWhere(
                                                  (element) =>
                                                      element.id ==
                                                      selectedValue)]
                                              .warehousename
                                          : warehouse[warehouse.indexWhere(
                                                  (element) =>
                                                      element.id ==
                                                      selectedValue)]
                                              .wharname);
                                  print("selectedAddressId ${selectedValue}");
                                  Navigator.of(context).push(MaterialPageRoute(
                                      builder: (context) => PaymentMethod(
                                            total: total,
                                            shipping: double.parse(
                                                shipping.toString()),
                                            deliveryOrPickup: _value,
                                          )));
                                });
                              } else {
                                if (_value == 1) {
                                  await Future.delayed(
                                          const Duration(seconds: 3))
                                      .then((value) {
                                    Navigator.of(context).pop();
                                    mySharedPreferences!.setString(
                                        "address_id", selectedAddressId);
                                    mySharedPreferences!
                                        .setString("address_code", addressCode);
                                    print(
                                        "selectedAddressId ${selectedAddressId}");
                                    Navigator.of(context)
                                        .push(MaterialPageRoute(
                                            builder: (context) => PaymentMethod(
                                                  total: total,
                                                  shipping: shipping,
                                                  deliveryOrPickup: _value,
                                                )));
                                  });
                                } else {
                                  await Future.delayed(
                                          const Duration(seconds: 3))
                                      .then((value) {
                                    Navigator.of(context).pop();
                                    setState(() {
                                      _absorbing = true;
                                    });
                                    ErroMsg(context).snackBarWithCallback(
                                        lang == 'en'
                                            ? "select warehouse"
                                            : "ارجوا اختيار مخزن", () {
                                      setState(() {
                                        _absorbing = false;
                                      });
                                    });
                                  });
                                }
                              }
                            },
                            child: Container(
                              //   color: Colors.red,
                              height: SizeConfig.heightMultiplier! * 12,
                              child: Center(
                                child: Container(
                                  height: SizeConfig.heightMultiplier! * 7,
                                  width: SizeConfig.widthMultiplier! * 50,
                                  //   margin:
                                  //  const EdgeInsets.symmetric(horizontal: 50),
                                  decoration: BoxDecoration(
                                    color: Color(0xffEA2127),
                                    borderRadius: BorderRadius.circular(40),
                                  ),
                                  child: Center(
                                    child: Text(
                                      getLang(context, "Continue to Payment"),
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize:
                                              SizeConfig.textMultiplier! * 2,
                                          fontWeight: FontWeight.normal,
                                          fontFamily: 'Arial'),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            width: SizeConfig.widthMultiplier,
                          ),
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
                                child: Text(
                                  "${getLang(context, "Home")}",
                                  style: TextStyle(
                                      color: Colors.red,
                                      fontSize: SizeConfig.textMultiplier! * 2,
                                      fontWeight: FontWeight.normal,
                                      fontFamily: 'Arial'),
                                ),
                              ),
                            ),
                            onTap: () {
                              Navigator.of(context).pushAndRemoveUntil(
                                  MaterialPageRoute(
                                      builder: (context) => Dash()),
                                  (route) => false);
                            },
                          ),
                        ],
                      ),
                    ]))
            : Row(),
        resizeToAvoidBottomInset: true,
        body: AbsorbPointer(
            absorbing: _absorbing,
            child: SingleChildScrollView(
                physics: AlwaysScrollableScrollPhysics(),
                child: Container(
                  padding: EdgeInsets.only(
                      top: SizeConfig.heightMultiplier! * 2,
                      left: SizeConfig.widthMultiplier!,
                      right: SizeConfig.widthMultiplier!),
                  width: SizeConfig.widthMultiplier! * 100,
                  height: SizeConfig.heightMultiplier! * 170,
                  //  color: Colors.amber,
                  child: loaded
                      ? Column(
                          mainAxisAlignment: MainAxisAlignment
                              .center, //Center Column contents vertically,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                                child: Container(
                                    //  color: Colors.blue,
                                    child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        //Center Column contents vertically,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                  Container(
                                      //color: Colors.amber,
                                      height: SizeConfig.heightMultiplier! * 22,
                                      width: SizeConfig.widthMultiplier! * 100,
                                      child: Container(
                                        //   color: Colors.red,
                                        height:
                                            SizeConfig.heightMultiplier! * 22,
                                        width: SizeConfig.widthMultiplier! * 50,
                                        child: PageView.builder(
                                          padEnds: false,
                                          scrollDirection: Axis.horizontal,
                                          // pageSnapping: false,
                                          controller: PageController(
                                            viewportFraction: 0.8,
                                            initialPage: 0,
                                          ),
                                          onPageChanged: (int index) =>
                                              setState(() => _index = index),
                                          itemCount: MyCart.length,
                                          itemBuilder: (context, i) {

                                            double tax = double.parse(MyCart[i].price) * (double.parse(MyCart[i].tax_persengae) / 100) * double.parse(MyCart[i].item_qty);
                                            //double total = tax + double.parse(MyCart[i].price) * double.parse(MyCart[i].item_qty);
                                            return Transform.scale(
                                              scale: i == _index ? 1 : 0.95,
                                              child: Container(
                                                margin: EdgeInsets.only(
                                                    top: SizeConfig
                                                        .heightMultiplier!,
                                                    bottom: SizeConfig
                                                        .heightMultiplier!,
                                                    left: SizeConfig
                                                            .widthMultiplier! *
                                                        2,
                                                    right: SizeConfig
                                                            .widthMultiplier! *
                                                        2),
                                                //color: Colors.blue,
                                                height: SizeConfig
                                                        .heightMultiplier! *
                                                    15,

                                                decoration: BoxDecoration(
                                                  //  color: Colors.blueGrey,
                                                  borderRadius:
                                                      BorderRadius.circular(20),
                                                  border: Border.all(
                                                    color: Color(0xffe2e2e2),
                                                  ),
                                                ),
                                                child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    //Center Row contents horizontally,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    //Center Row contents vertically,
                                                    children: [
                                                      Container(
                                                        // color: Colors.red,
                                                        width: SizeConfig
                                                                .widthMultiplier! *
                                                            10,
                                                        height: SizeConfig
                                                                .heightMultiplier! *
                                                            15,
                                                        alignment:
                                                            Alignment.center,
                                                        child: Text(
                                                          "${i + 1}",
                                                          style: TextStyle(
                                                              color:
                                                                  Colors.black,
                                                              fontSize: SizeConfig
                                                                      .textMultiplier! *
                                                                  2.5,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold),
                                                        ),
                                                      ),
                                                      Expanded(
                                                          child: Container(
                                                              decoration:
                                                                  BoxDecoration(
                                                                // color: Colors.amber,
                                                                borderRadius: BorderRadius.only(
                                                                    topRight: lang ==
                                                                            'en'
                                                                        ? Radius.circular(
                                                                            20)
                                                                        : Radius.circular(
                                                                            0),
                                                                    topLeft: lang ==
                                                                            'ar'
                                                                        ? Radius.circular(
                                                                            20)
                                                                        : Radius.circular(
                                                                            0),
                                                                    bottomRight: lang ==
                                                                            'en'
                                                                        ? Radius.circular(
                                                                            20)
                                                                        : Radius.circular(
                                                                            0),
                                                                    bottomLeft: lang ==
                                                                            'ar'
                                                                        ? Radius.circular(
                                                                            20)
                                                                        : Radius.circular(
                                                                            0)),
                                                                border:
                                                                    Border.all(
                                                                  color: Color
                                                                      .fromARGB(
                                                                          255,
                                                                          185,
                                                                          185,
                                                                          185),
                                                                ),
                                                              ),
                                                              child: Row(
                                                                  children: [
                                                                    /*  Expanded(
                                                                      child: Container(

                                                                          ///here
                                                                          width: SizeConfig.widthMultiplier! * 55,
                                                                          child: Container(
                                                                            width:
                                                                                SizeConfig.widthMultiplier! * 35,
                                                                            height:
                                                                                SizeConfig.heightMultiplier! * 20,
                                                                            margin:
                                                                                EdgeInsets.all(10),
                                                                            alignment:
                                                                                Alignment.center,
                                                                            child:
                                                                                Icon(
                                                                              Icons.image_not_supported_outlined,
                                                                              color: Color(0xff707071),
                                                                            ),
                                                                            // borderRadius: BorderRadius.circular(15),
                                                                          )),
                                                                    ),*/
                                                                    Expanded(
                                                                      child:
                                                                          Container(
                                                                        alignment:
                                                                            Alignment.center,
                                                                        margin:
                                                                            EdgeInsets.all(10),
                                                                        child: Column(
                                                                            mainAxisAlignment: MainAxisAlignment.center,
                                                                            //Center Row contents horizontally,
                                                                            crossAxisAlignment: CrossAxisAlignment.start,
                                                                            //Center Row contents vertically,
                                                                            children: [
                                                                              Align(
                                                                                alignment: lang == "en" ? Alignment.centerLeft : Alignment.centerRight,
                                                                                child: Text(
                                                                                  lang == 'en'
                                                                                      ? MyCart[i].item_name_english
                                                                                      : MyCart[i].item_name_arabic.length > 0
                                                                                          ? MyCart[i].item_name_arabic
                                                                                          : "لايوجد اسم عربي",
                                                                                  style: TextStyle(color: Colors.black, fontSize: SizeConfig.textMultiplier! * 1.2, fontWeight: FontWeight.bold),
                                                                                ),
                                                                              ),
                                                                              Align(
                                                                                alignment: lang == "en" ? Alignment.centerLeft : Alignment.centerRight,
                                                                                child: Text(
                                                                                  MyCart[i].item_code,
                                                                                  style: TextStyle(color: Colors.black, fontSize: SizeConfig.textMultiplier! * 1.2, fontWeight: FontWeight.normal),
                                                                                ),
                                                                              ),
                                                                              SizedBox(
                                                                                height: SizeConfig.heightMultiplier,
                                                                              ),
                                                                              //tax
                                                                              Align(
                                                                                alignment: lang == "en" ? Alignment.centerLeft : Alignment.centerRight,
                                                                                child: Text(
                                                                                    lang == 'ar' ? "السعر : "+formatter.format(double.parse(MyCart[i].price) * double.parse(MyCart[i].item_qty)) + " SDG" :
                                                                                    "Price : "+formatter.format(double.parse(MyCart[i].price) * double.parse(MyCart[i].item_qty)) + " SDG"
                                                                                  ,
                                                                                  //"Tax : " + formatter.format(double.parse(MyCart[i].price) * (double.parse(MyCart[i].tax_persengae) / 100) * double.parse(MyCart[i].item_qty)) + " SDG",
                                                                                  style: TextStyle(color: MyCart[i].promo_code_id != null ? Colors.red : Colors.black, fontSize: SizeConfig.textMultiplier! * 1.5, fontWeight: FontWeight.bold, decoration: MyCart[i].promo_code_id != null ? TextDecoration.lineThrough : TextDecoration.none),
                                                                                ),
                                                                              ),
                                                                              Align(
                                                                                alignment: lang == "en" ? Alignment.centerLeft : Alignment.centerRight,
                                                                                child: Text(
                                                                                    lang == 'ar' ?
                                                                                  "الضريبة : " + formatter.format(tax) + " SDG":
                                                                                  "Tax : " + formatter.format(tax) + " SDG"
                                                                                  ,
                                                                                  //"Tax : " + formatter.format(double.parse(MyCart[i].price) * (double.parse(MyCart[i].tax_persengae) / 100) * double.parse(MyCart[i].item_qty)) + " SDG",
                                                                                  style: TextStyle(color: MyCart[i].promo_code_id != null ? Colors.red : Colors.black, fontSize: SizeConfig.textMultiplier! * 1.5, fontWeight: FontWeight.bold, decoration: MyCart[i].promo_code_id != null ? TextDecoration.lineThrough : TextDecoration.none),
                                                                                ),
                                                                              ),
                                                                              Divider(height: 8,thickness: 1,),
                                                                              Align(
                                                                                alignment: lang == "en" ? Alignment.centerLeft : Alignment.centerRight,
                                                                                child: Text(
                                                                                    lang == 'ar'?
                                                                                  "الاجمالي : " + formatter.format(total) + " SDG":
                                                                                  "Total : " + formatter.format(total) + " SDG"
                                                                                  ,
                                                                                  //"Total : " + formatter.format(double.parse(MyCart[i].price) * double.parse(MyCart[i].item_qty)) + " SDG",
                                                                                  style: TextStyle(color: MyCart[i].promo_code_id != null ? Colors.red : Colors.black, fontSize: SizeConfig.textMultiplier! * 1.5, fontWeight: FontWeight.bold, decoration: MyCart[i].promo_code_id != null ? TextDecoration.lineThrough : TextDecoration.none),
                                                                                ),
                                                                              ),
                                                                              SizedBox(height: SizeConfig.heightMultiplier! * 2),
                                                                              if (MyCart[i].promo_code_id != null)
                                                                                Align(
                                                                                  alignment: lang == 'en' ? Alignment.centerLeft : Alignment.centerRight,
                                                                                  //  alignment: Alignment.center,
                                                                                  child: Text(
                                                                                    "${formatter.format((double.parse(MyCart[i].price) * double.parse(MyCart[i].item_qty)) - ((double.parse(MyCart[i].price) * double.parse(MyCart[i].item_qty) * double.parse(MyCart[i].percentage)) / 100))} SDG",
                                                                                    style: TextStyle(
                                                                                      color: Colors.green,
                                                                                      fontSize: SizeConfig.textMultiplier! * 1.8,
                                                                                      fontWeight: FontWeight.bold,
                                                                                    ),
                                                                                  ),
                                                                                ),
                                                                            ]),
                                                                      ),
                                                                    )
                                                                  ])))
                                                    ]),
                                              ),
                                            );
                                          },
                                        ),
                                      )),
                                  SizedBox(
                                    height: SizeConfig.heightMultiplier! * 1.5,
                                  ),
                                  Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      //Center Row contents horizontally,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Expanded(
                                          child: Container(
                                            padding: EdgeInsets.only(
                                                left: SizeConfig
                                                    .heightMultiplier!,
                                                right: SizeConfig
                                                    .heightMultiplier!),
                                            width: SizeConfig.widthMultiplier! *
                                                30,
                                            //  color: Colors.white,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    5,
                                            child: Align(
                                              alignment: lang == "en"
                                                  ? Alignment.centerLeft
                                                  : Alignment.centerRight,
                                              child: Text(
                                                lang == "en"
                                                    ? "Delivery Details"
                                                    : "تفاصيل الإستلام",
                                                style: TextStyle(
                                                    color: Colors.black,
                                                    fontSize: SizeConfig
                                                            .textMultiplier! *
                                                        2,
                                                    fontWeight:
                                                        FontWeight.bold),
                                              ),
                                            ),
                                          ),
                                        )
                                      ]),
                                  SizedBox(
                                    height: SizeConfig.heightMultiplier! * 1.5,
                                  ),
                                  Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      //Center Row contents horizontally,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Container(
                                          padding: EdgeInsets.only(
                                              left:
                                                  SizeConfig.heightMultiplier!,
                                              right:
                                                  SizeConfig.heightMultiplier!),
                                          // width: SizeConfig.widthMultiplier! * 100,
                                          // color: Colors.white,
                                          height:
                                              SizeConfig.heightMultiplier! * 5,
                                          child: Align(
                                            alignment: Alignment.centerLeft,
                                            child: Text(
                                              lang == "en"
                                                  ? "Delivery or Pick Up from nearest Agent/ Branch?"
                                                  : "هل ترغب بالتوصيل أو الإستلام من أقرب مركز؟",
                                              style: TextStyle(
                                                  color: Colors.black,
                                                  fontSize: SizeConfig
                                                          .textMultiplier! *
                                                      2,
                                                  fontWeight:
                                                      FontWeight.normal),
                                            ),
                                          ),
                                        ),
                                      ]),
                                  Row(
                                      mainAxisSize: MainAxisSize.min,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      //Center Row contents horizontally,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Expanded(
                                            flex: 1,
                                            child: Container(
                                                //constraints: BoxConstraints.expand(),
                                                // color: Colors.blue,
                                                margin: EdgeInsets.all(1.5),
                                                // padding: EdgeInsets.all(1.5),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  //Center Row contents horizontally,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,

                                                  children: [
                                                    Radio(
                                                      value: 1,
                                                      groupValue: _value,
                                                      activeColor: Colors.red,
                                                      onChanged: (value) {
                                                        setState(() {
                                                          _value = 1;
                                                        });
                                                      },
                                                    ),
                                                    Text(
                                                      getLang(
                                                          context, "Delivery"),
                                                      style: TextStyle(
                                                          color: Colors.black,
                                                          fontSize: SizeConfig
                                                                  .textMultiplier! *
                                                              2.2,
                                                          fontWeight:
                                                              FontWeight.normal,
                                                          fontFamily: 'Arial'),
                                                    ),
                                                  ],
                                                ))),
                                        Expanded(
                                          child: Container(
                                              //  color: Colors.white,
                                              margin: EdgeInsets.all(1.5),
                                              //  padding: EdgeInsets.all(3),
                                              child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  //Center Row contents horizontally,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: [
                                                    Radio(
                                                      value: 2,
                                                      groupValue: _value,
                                                      activeColor: Colors.red,
                                                      onChanged: (value) {
                                                        setState(() {
                                                          _value = 2;
                                                          Address = 'search';
                                                        });
                                                      },
                                                    ),
                                                    Text(
                                                      getLang(
                                                          context, "Pick up"),
                                                      style: TextStyle(
                                                          color: Colors.black,
                                                          fontSize: SizeConfig
                                                                  .textMultiplier! *
                                                              2.2,
                                                          fontWeight:
                                                              FontWeight.normal,
                                                          fontFamily: 'Arial'),
                                                    ),
                                                  ])),
                                        ),
                                      ]),
                                  SizedBox(
                                    height: SizeConfig.heightMultiplier! * 3,
                                  ),
                                  if (_value == 1)
                                    InkWell(
                                      child: Row(
                                        children: [
                                          Icon(
                                            Icons.add_location,
                                            color: Colors.red,
                                            size: SizeConfig
                                                    .imageSizeMultiplier! *
                                                10,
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
                                                  fontSize: SizeConfig
                                                          .textMultiplier! *
                                                      1.5))
                                        ],
                                      ),
                                      onTap: () async {
                                        position =
                                            await _getGeoLocationPosition();

                                        location =
                                            'Lat: ${position!.latitude} , Long: ${position!.longitude}';
                                        GetAddressFromLatLong(position!);
                                      },
                                    ),
                                  SizedBox(
                                    height: SizeConfig.heightMultiplier! * 1.5,
                                  ),
                                  SizedBox(
                                    height: SizeConfig.heightMultiplier! * 1.5,
                                  ),
                                  if (_value == 1)
                                    Container(
                                        // alignment: Alignment.centerLeft,
                                        height:
                                            SizeConfig.heightMultiplier! * 30,
                                        width:
                                            SizeConfig.widthMultiplier! * 100,
                                        padding: EdgeInsets.only(
                                            left: SizeConfig.widthMultiplier!,
                                            right: SizeConfig.widthMultiplier!),
                                        child: Column(children: [
                                          Expanded(
                                            child: Container(
                                              // alignment: Alignment.centerLeft,
                                              height:
                                                  SizeConfig.heightMultiplier! *
                                                      8,
                                              // width: SizeConfig.widthMultiplier! * 50,
                                              margin: EdgeInsets.only(
                                                  left: SizeConfig
                                                          .widthMultiplier! *
                                                      5,
                                                  right: SizeConfig
                                                          .widthMultiplier! *
                                                      5),
                                              padding: EdgeInsets.only(
                                                  left: SizeConfig
                                                          .widthMultiplier! *
                                                      5,
                                                  right: SizeConfig
                                                          .widthMultiplier! *
                                                      5),
                                              decoration: BoxDecoration(
                                                //  color: Colors.red,
                                                border: Border.all(
                                                    color: Color(0xffD5D3D3),
                                                    // set border color
                                                    width:
                                                        1.5), // set border width
                                                borderRadius: const BorderRadius
                                                        .all(
                                                    Radius.circular(
                                                        10.0)), // set rounded corner radius
                                              ),
                                              child: TextFormField(
                                                maxLines: 4,
                                                controller: locationAddress,
                                                textAlign: lang == 'ar'
                                                    ? TextAlign.right
                                                    : TextAlign.left,
                                                style: TextStyle(
                                                  color: Colors.black,
                                                  fontSize: SizeConfig
                                                          .textMultiplier! *
                                                      1.4,
                                                ),
                                                decoration: InputDecoration(
                                                  contentPadding:
                                                      EdgeInsets.zero,
                                                  errorStyle:
                                                      TextStyle(height: 0),
                                                  hintStyle: TextStyle(
                                                    color: Color(0xff707070),
                                                    fontSize: SizeConfig
                                                            .textMultiplier! *
                                                        1.5,
                                                    fontFamily: "Arial",
                                                    fontWeight:
                                                        FontWeight.normal,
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
                                            height: SizeConfig.widthMultiplier,
                                          ),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            //Center Row contents horizontally,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Expanded(
                                                flex: 8,
                                                child: Container(
                                                  height: SizeConfig
                                                          .heightMultiplier! *
                                                      7,
                                                  margin: EdgeInsets.only(
                                                      left: SizeConfig
                                                              .widthMultiplier! *
                                                          4,
                                                      right: SizeConfig
                                                              .widthMultiplier! *
                                                          4),
                                                  padding: EdgeInsets.only(
                                                      left: SizeConfig
                                                              .widthMultiplier! *
                                                          5,
                                                      right: SizeConfig
                                                              .widthMultiplier! *
                                                          5),
                                                  decoration: BoxDecoration(
                                                    //  color: Colors.red,
                                                    border: Border.all(
                                                        color:
                                                            Color(0xffD5D3D3),
                                                        // set border color
                                                        width: 1.5),
                                                    // set border width
                                                    borderRadius:
                                                        const BorderRadius.all(
                                                            Radius.circular(
                                                                10.0)), // set rounded corner radius
                                                  ),
                                                  child: DropdownButton2(
                                                    isExpanded: true,
                                                    // dropdownWidth: 5,
                                                    underline:
                                                        SizedBox.shrink(),
                                                    hint: Row(
                                                      children: [
                                                        SizedBox(
                                                          width: 4,
                                                        ),
                                                        Expanded(
                                                          child: Text(
                                                            getLang(context,
                                                                'Select'),
                                                            style: TextStyle(
                                                                color: Color(
                                                                    0xff707070),
                                                                fontSize: SizeConfig
                                                                        .textMultiplier! *
                                                                    2,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .normal),
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                          ),
                                                        ),
                                                      ],
                                                    ),

                                                    items: CitiesCharge.map(
                                                        (item) {
                                                      return DropdownMenuItem<
                                                          String>(
                                                        value: item.id,
                                                        child: Text(
                                                          lang == 'en'
                                                              ? item.name_en
                                                              : item.name_ar,
                                                          style: TextStyle(
                                                            fontSize: SizeConfig
                                                                    .textMultiplier! *
                                                                1.4,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            color: Color(
                                                                0xff707070),
                                                          ),
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                        ),
                                                      );
                                                    }).toList(),
                                                    value: SelectedCitiesFee,
                                                    onChanged: (value) {
                                                      setState(() {
                                                        SelectedCitiesFee =
                                                            value as String;
                                                        print(
                                                            "SelectedCitiesFee $SelectedCitiesFee");
                                                      });
                                                    },
                                                    icon: RotatedBox(
                                                      quarterTurns: 1,
                                                      child: Icon(
                                                        Icons
                                                            .arrow_forward_ios_sharp,
                                                        size: SizeConfig
                                                                .imageSizeMultiplier! *
                                                            3,
                                                        color: Colors.black,
                                                      ),
                                                    ),
                                                    dropdownMaxHeight: 200,
                                                    //  dropdownWidth: 200,
                                                    dropdownPadding: null,
                                                    dropdownDecoration:
                                                        BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              14),
                                                      //color: Colors.redAccent,
                                                    ),
                                                    dropdownElevation: 8,
                                                    scrollbarRadius:
                                                        const Radius.circular(
                                                            40),
                                                    scrollbarThickness: 6,
                                                    scrollbarAlwaysShow: true,
                                                    //  offset: const Offset(-20, 0),
                                                  ),
                                                ),
                                              ),
                                              InkWell(
                                                child: Container(
                                                  height: SizeConfig
                                                          .heightMultiplier! *
                                                      8,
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
                                                          ? "Add"
                                                          : "أضف",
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
                                                  if (locationAddress
                                                          .text.length >
                                                      6) {
                                                    if (SelectedCitiesFee !=
                                                        null) {
                                                      print(
                                                          "SelectedCitiesFee from add $SelectedCitiesFee");
                                                      final response =
                                                          await http
                                                              .post(
                                                                  Uri.parse(
                                                                      'http://mse.mahgoubsons.com/api/create/delivery_addresses'),
                                                                  headers: {
                                                                    "TRONGATETOKEN":
                                                                        token,
                                                                  },
                                                                  body: json
                                                                      .encode(
                                                                    {
                                                                      "delivery_address":
                                                                          locationAddress
                                                                              .text,
                                                                      "city_id":
                                                                          SelectedCitiesFee!
                                                                    },
                                                                  ))
                                                              .then((value) {
                                                        print(
                                                            "value address   ${value}}");
                                                        addresses.clear();
                                                        locationAddress.clear();
                                                        CitiesCharge.clear();

                                                        fetchAddressList(token)
                                                            .then((value) =>
                                                                AddressCityApi()
                                                                    .fetchCities());
                                                      });
                                                    } else {
                                                      setState(() {
                                                        _absorbing = true;
                                                      });
                                                      ErroMsg(context)
                                                          .snackBarWithCallback(
                                                              lang == 'en'
                                                                  ? "you have to select city"
                                                                  : " ارجو اختيار المدينة",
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
                                              Spacer()
                                            ],
                                          ),
                                        ]) //BoxDecoration
                                        ),
                                  Container(
                                    margin: const EdgeInsets.only(
                                        left: 15, right: 15),
                                    child: Divider(
                                      color: Colors.red[300],
                                      thickness: 1,
                                    ),
                                  ),
                                  SizedBox(
                                    height: SizeConfig.heightMultiplier! * 1.5,
                                  ),
                                  if (_value == 1)
                                    Container(

                                        /// color: Colors.amber,
                                        height:
                                            SizeConfig.heightMultiplier! * 20,
                                        width:
                                            SizeConfig.widthMultiplier! * 100,
                                        child: Container(
                                          //     color: Colors.red,
                                          height:
                                              SizeConfig.heightMultiplier! * 20,
                                          width:
                                              SizeConfig.widthMultiplier! * 50,
                                          child: PageView.builder(
                                            padEnds: false,
                                            scrollDirection: Axis.horizontal,
                                            // pageSnapping: false,
                                            controller: PageController(
                                              viewportFraction: 0.8,
                                              initialPage: 0,
                                            ),
                                            onPageChanged: (int index) =>
                                                setState(() => _index1 = index),
                                            itemCount: addresses.length,
                                            itemBuilder: (context, i) {
                                              return Transform.scale(
                                                scale: i == _index1 ? 1 : 0.95,
                                                child: Container(
                                                  margin: EdgeInsets.only(
                                                      top: SizeConfig
                                                          .heightMultiplier!,
                                                      bottom: SizeConfig
                                                          .heightMultiplier!,
                                                      left: SizeConfig
                                                              .widthMultiplier! *
                                                          2,
                                                      right: SizeConfig
                                                              .widthMultiplier! *
                                                          2),
                                                  //color: Colors.blue,
                                                  height: SizeConfig
                                                          .heightMultiplier! *
                                                      15,
                                                  decoration: BoxDecoration(
                                                    color: Colors.white,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            20),
                                                    border: Border.all(
                                                      color: Color(0xffe2e2e2),
                                                    ),
                                                  ),
                                                  child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      //Center Row contents horizontally,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      //Center Row contents vertically,
                                                      children: [
                                                        Container(
                                                          // color: Colors.red,
                                                          width: SizeConfig
                                                                  .widthMultiplier! *
                                                              10,
                                                          height: SizeConfig
                                                                  .heightMultiplier! *
                                                              15,
                                                          alignment:
                                                              Alignment.center,
                                                          child: Radio(
                                                            value: i,
                                                            groupValue:
                                                                _valueddress,
                                                            activeColor:
                                                                Colors.red,
                                                            onChanged: (value) {
                                                              setState(() {
                                                                _valueddress =
                                                                    i;

                                                                selectedAddressId =
                                                                    addresses[i]
                                                                        .id;
                                                                SelectedAddressText =
                                                                    addresses[i]
                                                                        .delivery_address;
                                                                addressCode =
                                                                    addresses[i]
                                                                        .address_code;
                                                                var index = CitiesCharge.indexWhere(
                                                                    (element) =>
                                                                        element
                                                                            .id ==
                                                                        addresses[i]
                                                                            .city_id);
                                                                shipping = double.parse(
                                                                    CitiesCharge[
                                                                            index]
                                                                        .delivery_price);
                                                              });
                                                            },
                                                          ),
                                                        ),
                                                        Expanded(
                                                            child: Container(
                                                                width:
                                                                    SizeConfig
                                                                            .widthMultiplier! *
                                                                        20,
                                                                decoration:
                                                                    BoxDecoration(
                                                                  // color: Colors.amber,
                                                                  borderRadius: BorderRadius.only(
                                                                      topRight: lang ==
                                                                              'en'
                                                                          ? Radius.circular(
                                                                              20)
                                                                          : Radius.circular(
                                                                              0),
                                                                      topLeft: lang ==
                                                                              'ar'
                                                                          ? Radius.circular(
                                                                              20)
                                                                          : Radius.circular(
                                                                              0),
                                                                      bottomRight: lang ==
                                                                              'en'
                                                                          ? Radius.circular(
                                                                              20)
                                                                          : Radius.circular(
                                                                              0),
                                                                      bottomLeft: lang ==
                                                                              'ar'
                                                                          ? Radius.circular(
                                                                              20)
                                                                          : Radius.circular(
                                                                              0)),
                                                                  border: Border
                                                                      .all(
                                                                    color: Color
                                                                        .fromARGB(
                                                                            255,
                                                                            185,
                                                                            185,
                                                                            185),
                                                                  ),
                                                                ),
                                                                child: Row(
                                                                    children: [
                                                                      Expanded(
                                                                        child: Container(

                                                                            ///here
                                                                            width: SizeConfig.widthMultiplier! * 55,
                                                                            child: Container(
                                                                                width: SizeConfig.widthMultiplier! * 35,
                                                                                height: SizeConfig.heightMultiplier! * 20,
                                                                                margin: EdgeInsets.all(10),
                                                                                alignment: Alignment.center,
                                                                                child: TextFormField(
                                                                                    readOnly: true,
                                                                                    //  controller: TextController,
                                                                                    style: TextStyle(color: Color(0xff707070), fontSize: SizeConfig.textMultiplier! * 1.5, fontWeight: FontWeight.normal),
                                                                                    decoration: new InputDecoration(
                                                                                      counterStyle: TextStyle(color: Color(0xff707070), fontSize: SizeConfig.textMultiplier! * 1.5, fontWeight: FontWeight.normal),
                                                                                      counterText: '',
                                                                                      border: InputBorder.none,
                                                                                      hintText: addresses[i].delivery_address,
                                                                                      hintStyle: TextStyle(color: Color(0xff707070), fontSize: SizeConfig.textMultiplier! * 1.5, fontWeight: FontWeight.normal),
                                                                                    ),
                                                                                    keyboardType: TextInputType.multiline,
                                                                                    maxLines: 15)
                                                                                // borderRadius: BorderRadius.circular(15),
                                                                                )),
                                                                      ),
                                                                    ])))
                                                      ]),
                                                ),
                                              );
                                            },
                                          ),
                                        )),
                                  if (_value != 1)
                                    Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        //Center Row contents horizontally,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          SizedBox(
                                            width:
                                                SizeConfig.heightMultiplier! *
                                                    4,
                                          ),
                                          Text(
                                            getLang(context, "Warehouse"),
                                            style: TextStyle(
                                                color: Colors.black,
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        2.2,
                                                fontWeight: FontWeight.normal,
                                                fontFamily: 'Arial'),
                                          ),
                                          Expanded(
                                            child: Container(
                                              height:
                                                  SizeConfig.heightMultiplier! *
                                                      7,
                                              margin: EdgeInsets.only(
                                                  left: SizeConfig
                                                          .widthMultiplier! *
                                                      2,
                                                  right: SizeConfig
                                                          .widthMultiplier! *
                                                      2),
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
                                              child: DropdownButton2(
                                                isExpanded: true,
                                                // dropdownWidth: 5,
                                                underline: SizedBox.shrink(),
                                                hint: Row(
                                                  children: [
                                                    SizedBox(
                                                      width: 4,
                                                    ),
                                                    Expanded(
                                                      child: Text(
                                                        getLang(
                                                            context, 'Select'),
                                                        style: TextStyle(
                                                            color: Color(
                                                                0xff707070),
                                                            fontSize: SizeConfig
                                                                    .textMultiplier! *
                                                                2,
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal),
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                      ),
                                                    ),
                                                  ],
                                                ),

                                                items: warehouse.map((item) {
                                                  return DropdownMenuItem<
                                                      String>(
                                                    value: item.id,
                                                    child: Text(
                                                      lang == 'en'
                                                          ? item.warehousename
                                                          : item.wharname,
                                                      style: TextStyle(
                                                        fontSize: SizeConfig
                                                                .textMultiplier! *
                                                            1.4,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color:
                                                            Color(0xff707070),
                                                      ),
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                    ),
                                                  );
                                                }).toList(),
                                                value: selectedValue,
                                                onChanged: (value) {
                                                  setState(() {
                                                    selectedValue =
                                                        value as String;
                                                  });
                                                },
                                                icon: RotatedBox(
                                                  quarterTurns: 1,
                                                  child: Icon(
                                                    Icons
                                                        .arrow_forward_ios_sharp,
                                                    size: SizeConfig
                                                            .imageSizeMultiplier! *
                                                        3,
                                                    color: Colors.black,
                                                  ),
                                                ),
                                                dropdownMaxHeight: 200,
                                                //  dropdownWidth: 200,
                                                dropdownPadding: null,
                                                dropdownDecoration:
                                                    BoxDecoration(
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
                                          )
                                        ]),
                                  SizedBox(
                                    height: SizeConfig.heightMultiplier! * 1.5,
                                  ),
                                  /*  Opacity(
                                      opacity: 0.9,
                                      child: Row(
                                          mainAxisAlignment: MainAxisAlignment
                                              .center, //Center Row contents horizontally,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Expanded(
                                                child: Container(
                                                    margin: EdgeInsets.only(
                                                      left: SizeConfig
                                                              .widthMultiplier! *
                                                          2,
                                                      right: SizeConfig
                                                              .widthMultiplier! *
                                                          2,
                                                    ),
                                                    padding: EdgeInsets.only(
                                                        bottom: SizeConfig
                                                                .heightMultiplier! *
                                                            2.5,
                                                        left: SizeConfig.widthMultiplier! *
                                                            5,
                                                        right: SizeConfig
                                                                .widthMultiplier! *
                                                            5),
                                                    decoration: BoxDecoration(
                                                      color: Colors.white,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              15),
                                                      border: Border.all(
                                                        color:
                                                            Color(0xff707070),
                                                      ),
                                                    ),
                                                    child: TextFormField(
                                                        controller:
                                                            DetailsAddress,
                                                        decoration:
                                                            new InputDecoration(
                                                          counterText: '0/400',
                                                          border:
                                                              InputBorder.none,
                                                          hintText: getLang(
                                                              context,
                                                              "Enter Details"),
                                                          hintStyle: TextStyle(
                                                              color: Color(
                                                                  0xff707070),
                                                              fontSize: SizeConfig
                                                                      .textMultiplier! *
                                                                  2,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .normal),
                                                        ),
                                                        keyboardType:
                                                            TextInputType
                                                                .multiline,
                                                        maxLines: 4)))
                                          ])),*/
                                  Spacer(),
                                ])))
                          ],
                        )
                      : Center(
                          child: CircularProgressIndicator(
                          valueColor: new AlwaysStoppedAnimation<Color>(
                              Colors.red), //choose your own color
                        )),
                ))));
  }
}
