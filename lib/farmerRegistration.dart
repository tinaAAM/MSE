import 'dart:convert';

import 'dart:io';
import 'package:chips_choice_null_safety/chips_choice_null_safety.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/services.dart' as rootBundle;

import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:mse/Dash.dart';
import 'package:mse/applocal.dart';
import 'package:mse/closedart.dart';
import 'package:mse/config.dart';
import 'package:mse/content/termCondition.dart';
import 'package:mse/lookupTable/Gender.dart';
import 'package:mse/main.dart';

class FarmerRegistration extends StatefulWidget {
  String name1;
  String name2;
  String name3;
  String mobile;
  String address;
  final String password;
  final String password_repeat;
  FarmerRegistration(
      {Key? key,
      required this.name1,
      required this.name2,
      required this.name3,
      required this.mobile,
      required this.address,
      required this.password,
      required this.password_repeat})
      : super(key: key);

  @override
  State<FarmerRegistration> createState() => _FarmerRegistrationState();
}

class _FarmerRegistrationState extends State<FarmerRegistration> {
  final _formKey = GlobalKey<FormState>();
  AutovalidateMode mode = AutovalidateMode.disabled;
  TextEditingController name1 = TextEditingController();
  TextEditingController name2 = TextEditingController();
  TextEditingController name3 = TextEditingController();
  TextEditingController address = TextEditingController();
  TextEditingController mobile = TextEditingController();
  TextEditingController password1 = TextEditingController();
  TextEditingController password2 = TextEditingController();
  String? selectedValue;
  // Map<String, dynamic>? genderMap ;
  List<Gender> genders = [];
  String? selectedEducation;
  List<String> educationEn = [
    'No formal education',
    'Elementary school completed',
    'Bachelor\'s degree'
  ];
  List<String> educationAr = [
    'لا تعليم رسمي',
    'إكمال المدرسة',
    'درجة البكالريوس'
  ];
  //=============multiplee selection for crops
  List<String> crops = [
    "Sorghum",
    "Millet",
    "Sesame",
    "Cotton",
    "Wheat",
    "Soybean",
    "Sunflower",
    "Tomatoes",
    "Potatoes",
    "Onions",
    "Garlic",
    "Peppers",
    "Sweet Potato",
    "Okra",
    "Green Salads",
    "Carrots",
    "Eggplant",
    "Cabbage",
    "Cauliflower",
  ];
  List<String> cropsAr = [
    "الذرة الرفيعة",
    "الدخن",
    "السمسم",
    "القطن",
    "القمح",
    "فول الصويا",
    "زهرة الشمس",
    "الطماطم",
    "البطاطس",
    "البصل",
    "الثوم",
    "الفلفل",
    "البطاطا الحلوة ",
    "الباميه ",
    "السلطة",
    "الجزر",
    "الباذنجان",
    "الملفوف(الكوبش)",
    "الزهره(القرنبيط ) "
  ];

  List<String> tags = [];
  //=====================

  var _yesNovalue = 1;
  var _Farmingtypevalue = 1;
  DateTime selectedDatePlanted = DateTime.now();
  TextEditingController _Datecontroller = TextEditingController();
  bool _passwordVisible = false;
  bool _passwordVisible1 = false;
  var dateFormat = DateFormat('dd/MM/yyyy');

  var lang;
  Future<Null> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: selectedDatePlanted,
        firstDate: DateTime(1970, 8),
        lastDate: DateTime(2101));
    if (picked != null && picked != selectedDatePlanted)
      setState(() {
        selectedDatePlanted = picked;
        _Datecontroller.text = dateFormat.format(selectedDatePlanted);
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

  @override
  void initState() {
    super.initState();
    name1.text = widget.name1;
    name2.text = widget.name2;
    name3.text = widget.name3;
    address.text = widget.address;
    mobile.text = widget.mobile;
    password1.text = widget.password;
    password2.text = widget.password_repeat;
    setState(() {
      lang = mySharedPreferences!.getString('lang');
      //  arabicLanguage = lang == 'ar' ? true : false;
      print("in first step${lang}");
    });
    print(lang);
    _readJson().then((result) {
      print(result);
      setState(() {
        for (var record in result) {
          genders.add(record);
        }
        print("result ${result.length}");
        print("machin ${genders.length}");
      });
    });

    print(_readJson());
  }

  Future<List<Gender>> _readJson() async {
    final String jsondata =
        await rootBundle.rootBundle.loadString('assets/data/gender.json');
    //read json file
    //final jsondata = await rootBundle.rootBundle.loadString('jsonfile/productlist.json');
    //decode json data as list
    final list = json.decode(jsondata) as List<dynamic>;

    //map json and initialize using DataModel
    return list.map((e) => Gender.fromJson(e)).toList();
  }

  Widget build(BuildContext context) {
    return Form(
        key: _formKey,
        autovalidateMode: mode,
        child: WillPopScope(
            onWillPop: new closeDart(context).onBackPressed,
            child: Scaffold(
                bottomSheet: Row(
                    mainAxisAlignment: MainAxisAlignment
                        .center, //Center Row contents horizontally,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      InkWell(
                        child: Container(
                          margin: EdgeInsets.symmetric(
                              vertical: SizeConfig.heightMultiplier! * 2),
                          height: SizeConfig.heightMultiplier! * 7,
                          width: SizeConfig.widthMultiplier! * 30,
                          decoration: BoxDecoration(
                            color: Color(0xffEA2127),
                            borderRadius: BorderRadius.circular(40),
                          ),
                          child: Center(
                            child: Text(
                              "${getLang(context, "Save")}",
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
                            mySharedPreferences?.setBool('login', true);
                            mySharedPreferences?.setString("user", name1.text);
                          });
                          Navigator.of(context).pushAndRemoveUntil(
                              MaterialPageRoute(
                                  builder: (context) => TermCondition(
                                        afterregister: true,
                                      )),
                              (route) => false);
                        },
                      ),
                      SizedBox(
                        width: SizeConfig.widthMultiplier!,
                      ),
                      InkWell(
                        child: Container(
                          margin: EdgeInsets.symmetric(
                              vertical: SizeConfig.heightMultiplier! * 2),
                          height: SizeConfig.heightMultiplier! * 7,
                          width: SizeConfig.widthMultiplier! * 50,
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
                          setState(() {
                            mySharedPreferences?.setBool('login', true);
                            mySharedPreferences?.setString("user", name1.text);
                          });
                          Navigator.of(context).pushAndRemoveUntil(
                              MaterialPageRoute(builder: (context) => Dash()),
                              (route) => false);
                        },
                      )
                    ]),
                resizeToAvoidBottomInset: true,
                body: SingleChildScrollView(
                    physics: AlwaysScrollableScrollPhysics(),
                    child: Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: SizeConfig.widthMultiplier! * 4,
                            vertical: SizeConfig.heightMultiplier! * 5),
                        height: SizeConfig.heightMultiplier! * 300,
                        width: SizeConfig.widthMultiplier! * 100,
                        //color: Colors.red,
                        child: Column(
                            mainAxisAlignment: MainAxisAlignment
                                .start, //Center Row contents horizontally,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Row(
                                  mainAxisAlignment: MainAxisAlignment
                                      .start, //Center Row contents horizontally,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                        child: Container(
                                      // padding: EdgeInsets.only(left: SizeConfig.widthMultiplier! * 3),
                                      //  color: Colors.red,
                                      //alignment: Alignment.centerLeft,
                                      child: Text(
                                        getLang(context, "Login information"),
                                        style: TextStyle(
                                            color: Colors.red,
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    1.5,
                                            fontWeight: FontWeight.bold,
                                            fontFamily: 'Arial'),
                                      ),
                                    ))
                                  ]),
                              SizedBox(
                                height: SizeConfig.heightMultiplier! * 1.5,
                              ),

                              Row(
                                  mainAxisAlignment: MainAxisAlignment
                                      .start, //Center Row contents horizontally,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                        child: Container(
                                      padding: EdgeInsets.only(
                                          left:
                                              SizeConfig.widthMultiplier! * 2.5,
                                          right: SizeConfig.widthMultiplier! *
                                              2.5),
                                      //  color: Colors.red,
                                      // alignment: Alignment.centerLeft,
                                      child: Text(
                                        getLang(context, "Mobile Number"),
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    2.2,
                                            fontWeight: FontWeight.bold,
                                            fontFamily: 'Arial'),
                                      ),
                                    ))
                                  ]),
                              Row(
                                  mainAxisAlignment: MainAxisAlignment
                                      .start, //Center Row contents horizontally,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                        child: Container(
                                      // color: Colors.amber,
                                      margin: EdgeInsets.only(
                                          left: SizeConfig.widthMultiplier! * 5,
                                          right:
                                              SizeConfig.widthMultiplier! * 5),
                                      height: SizeConfig.heightMultiplier! * 6,
                                      child: TextFormField(
                                          controller: mobile,
                                          readOnly: true,
                                          style: TextStyle(
                                              color: Colors.blueGrey,
                                              fontSize:
                                                  SizeConfig.textMultiplier! *
                                                      2.2,
                                              fontWeight: FontWeight.normal,
                                              fontFamily: 'Arial'),
                                          decoration: InputDecoration(
                                            hintText: '+249',
                                            hintStyle: TextStyle(
                                                color: Color(0xffDfDfDf),
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        2.2,
                                                fontWeight: FontWeight.normal,
                                                fontFamily: 'Arial'),
                                            enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                  color: Color(0xffDfDfDf)),
                                            ),
                                          )),
                                    )),
                                  ]),

                              //===============password
                              SizedBox(
                                height: SizeConfig.heightMultiplier! * 2.5,
                              ),
                              Row(
                                  mainAxisAlignment: MainAxisAlignment
                                      .start, //Center Row contents horizontally,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                        child: Container(
                                      padding: EdgeInsets.only(
                                          left: SizeConfig.widthMultiplier! *
                                              2.5),
                                      //  color: Colors.red,
                                      // alignment: Alignment.centerLeft,
                                      child: Text(
                                        getLang(
                                            context, "Enter your password :"),
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    2.2,
                                            fontWeight: FontWeight.bold,
                                            fontFamily: 'Arial'),
                                      ),
                                    ))
                                  ]),
                              Row(
                                  mainAxisAlignment: MainAxisAlignment
                                      .start, //Center Row contents horizontally,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                        child: Container(
                                      // color: Colors.amber,
                                      margin: EdgeInsets.only(
                                          left: SizeConfig.widthMultiplier! * 5,
                                          right:
                                              SizeConfig.widthMultiplier! * 5),
                                      height: SizeConfig.heightMultiplier! * 7,
                                      child: TextFormField(
                                          controller: password1,
                                          obscureText: !_passwordVisible,
                                          style: TextStyle(
                                              color: Colors.black,
                                              fontSize:
                                                  SizeConfig.textMultiplier! *
                                                      2.2,
                                              fontWeight: FontWeight.normal,
                                              fontFamily: 'Arial'),
                                          decoration: InputDecoration(
                                            suffixIcon: IconButton(
                                              //  padding: const EdgeInsets.only(bottom: 30),
                                              icon: Icon(
                                                  _passwordVisible
                                                      ? Icons
                                                          .visibility_outlined
                                                      : Icons
                                                          .visibility_off_outlined,
                                                  color:
                                                      const Color(0xff868686),
                                                  size: SizeConfig
                                                          .imageSizeMultiplier! *
                                                      5),
                                              onPressed: () {
                                                setState(() {
                                                  _passwordVisible =
                                                      !_passwordVisible;
                                                });
                                              },
                                            ),
                                            hintText:
                                                getLang(context, 'Password'),
                                            hintStyle: TextStyle(
                                                color: Color(0xffDfDfDf),
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        2.2,
                                                fontWeight: FontWeight.normal,
                                                fontFamily: 'Arial'),
                                            enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                  color: Color(0xffDfDfDf)),
                                            ),
                                          )),
                                    )),
                                  ]),
                              SizedBox(
                                height: SizeConfig.heightMultiplier!,
                              ),
                              Row(
                                  mainAxisAlignment: MainAxisAlignment
                                      .start, //Center Row contents horizontally,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                        child: Container(
                                      // color: Colors.amber,
                                      margin: EdgeInsets.only(
                                          left: SizeConfig.widthMultiplier! * 5,
                                          right:
                                              SizeConfig.widthMultiplier! * 5),
                                      height: SizeConfig.heightMultiplier! * 7,
                                      child: TextFormField(
                                          controller: password2,
                                          obscureText: !_passwordVisible1,
                                          style: TextStyle(
                                              color: Colors.black,
                                              fontSize:
                                                  SizeConfig.textMultiplier! *
                                                      2.2,
                                              fontWeight: FontWeight.normal,
                                              fontFamily: 'Arial'),
                                          decoration: InputDecoration(
                                            suffixIcon: IconButton(
                                              //  padding: const EdgeInsets.only(bottom: 30),
                                              icon: Icon(
                                                  _passwordVisible1
                                                      ? Icons
                                                          .visibility_outlined
                                                      : Icons
                                                          .visibility_off_outlined,
                                                  color:
                                                      const Color(0xff868686),
                                                  size: SizeConfig
                                                          .imageSizeMultiplier! *
                                                      5),
                                              onPressed: () {
                                                setState(() {
                                                  _passwordVisible1 =
                                                      !_passwordVisible1;
                                                });
                                              },
                                            ),
                                            hintText:
                                                getLang(context, "Password"),
                                            hintStyle: TextStyle(
                                                color: Color(0xffDfDfDf),
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        2.2,
                                                fontWeight: FontWeight.normal,
                                                fontFamily: 'Arial'),
                                            enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                  color: Color(0xffDfDfDf)),
                                            ),
                                          )),
                                    )),
                                  ]),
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
                                      // padding: EdgeInsets.only(left: SizeConfig.widthMultiplier! * 3),
                                      //  color: Colors.red,
                                      //alignment: Alignment.centerLeft,
                                      child: Text(
                                        getLang(context,
                                            "Continuous registration as a farmer"),
                                        style: TextStyle(
                                            color: Colors.red,
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    1.5,
                                            fontWeight: FontWeight.bold,
                                            fontFamily: 'Arial'),
                                      ),
                                    ))
                                  ]),
                              SizedBox(
                                height: SizeConfig.heightMultiplier! * 1.5,
                              ),
                              Row(
                                  mainAxisAlignment: MainAxisAlignment
                                      .start, //Center Row contents horizontally,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                        child: Container(
                                      // padding: EdgeInsets.only(left: SizeConfig.widthMultiplier! * 3),
                                      //  color: Colors.red,
                                      // alignment: Alignment.centerLeft,
                                      child: Text(
                                        getLang(context,
                                            "First Name / Second Name / Third / Last"),
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    2.2,
                                            fontWeight: FontWeight.bold,
                                            fontFamily: 'Arial'),
                                      ),
                                    ))
                                  ]),
                              Row(
                                  mainAxisAlignment: MainAxisAlignment
                                      .start, //Center Row contents horizontally,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                      child: Container(
                                        //color: Colors.amber,
                                        height:
                                            SizeConfig.heightMultiplier! * 8,
                                        margin: EdgeInsets.only(
                                            left:
                                                SizeConfig.widthMultiplier! * 5,
                                            right: SizeConfig.widthMultiplier! *
                                                5),
                                        child: TextFormField(
                                            controller: name1,
                                            style: TextStyle(
                                                color: Colors.blueGrey,
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        2.2,
                                                fontWeight: FontWeight.normal,
                                                fontFamily: 'Arial'),
                                            decoration: InputDecoration(
                                              hintText: getLang(
                                                  context, "First Name"),
                                              hintStyle: TextStyle(
                                                  color: Color(0xffDfDfDf),
                                                  fontSize: SizeConfig
                                                          .textMultiplier! *
                                                      2.2,
                                                  fontWeight: FontWeight.normal,
                                                  fontFamily: 'Arial'),
                                              enabledBorder:
                                                  UnderlineInputBorder(
                                                borderSide: BorderSide(
                                                    color: Color(0xffDfDfDf)),
                                              ),
                                            )),
                                      ),
                                      /*    SizedBox(
                                              width:
                                                  SizeConfig.widthMultiplier! *
                                                      2.5,
                                            ),
                                            Container(
                                              width:
                                                  SizeConfig.widthMultiplier! *
                                                      40,
                                              margin: EdgeInsets.symmetric(
                                                  horizontal: SizeConfig
                                                          .widthMultiplier! *
                                                      1.5),
                                              child: TextFormField(
                                                  controller: name2,
                                                  style: TextStyle(
                                                      color: Colors.black,
                                                      fontSize: SizeConfig
                                                              .textMultiplier! *
                                                          2.2,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                      fontFamily: 'Arial'),
                                                  decoration: InputDecoration(
                                                    hintText: getLang(
                                                        context, "Second Name"),
                                                    hintStyle: TextStyle(
                                                        color:
                                                            Color(0xffDfDfDf),
                                                        fontSize: SizeConfig
                                                                .textMultiplier! *
                                                            2.2,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        fontFamily: 'Arial'),
                                                    enabledBorder:
                                                        UnderlineInputBorder(
                                                      borderSide: BorderSide(
                                                          color: Color(
                                                              0xffDfDfDf)),
                                                    ),
                                                  )),
                                            ),*/
                                    ),
                                  ]),
                              Row(
                                  mainAxisAlignment: MainAxisAlignment
                                      .start, //Center Row contents horizontally,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                      child: Container(
                                        //color: Colors.amber,
                                        height:
                                            SizeConfig.heightMultiplier! * 8,
                                        margin: EdgeInsets.only(
                                            left:
                                                SizeConfig.widthMultiplier! * 5,
                                            right: SizeConfig.widthMultiplier! *
                                                5),
                                        child: TextFormField(
                                            controller: name2,
                                            style: TextStyle(
                                                color: Colors.blueGrey,
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        2.2,
                                                fontWeight: FontWeight.normal,
                                                fontFamily: 'Arial'),
                                            decoration: InputDecoration(
                                              hintText: getLang(
                                                  context, "Second Name"),
                                              hintStyle: TextStyle(
                                                  color: Color(0xffDfDfDf),
                                                  fontSize: SizeConfig
                                                          .textMultiplier! *
                                                      2.2,
                                                  fontWeight: FontWeight.normal,
                                                  fontFamily: 'Arial'),
                                              enabledBorder:
                                                  UnderlineInputBorder(
                                                borderSide: BorderSide(
                                                    color: Color(0xffDfDfDf)),
                                              ),
                                            )),
                                      ),
                                    )
                                  ]),
                              Row(
                                  mainAxisAlignment: MainAxisAlignment
                                      .start, //Center Row contents horizontally,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                      child: Container(
                                        margin: EdgeInsets.only(
                                            left:
                                                SizeConfig.widthMultiplier! * 5,
                                            right: SizeConfig.widthMultiplier! *
                                                5),
                                        height:
                                            SizeConfig.heightMultiplier! * 8,
                                        child: TextFormField(
                                            controller: name3,
                                            style: TextStyle(
                                                color: Colors.blueGrey,
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        2.2,
                                                fontWeight: FontWeight.normal,
                                                fontFamily: 'Arial'),
                                            decoration: InputDecoration(
                                              hintText: getLang(
                                                  context, "Third Name"),
                                              hintStyle: TextStyle(
                                                  color: Color(0xffDfDfDf),
                                                  fontSize: SizeConfig
                                                          .textMultiplier! *
                                                      2.2,
                                                  fontWeight: FontWeight.normal,
                                                  fontFamily: 'Arial'),
                                              enabledBorder:
                                                  UnderlineInputBorder(
                                                borderSide: BorderSide(
                                                    color: Color(0xffDfDfDf)),
                                              ),
                                            )),
                                      ),
                                    ),
                                  ]),

                              SizedBox(
                                height: SizeConfig.heightMultiplier! * 2,
                              ),
                              SizedBox(
                                height: SizeConfig.heightMultiplier! * 2.5,
                              ),
                              Row(
                                  mainAxisAlignment: MainAxisAlignment
                                      .start, //Center Row contents horizontally,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                        child: Container(
                                      padding: EdgeInsets.only(
                                          left:
                                              SizeConfig.widthMultiplier! * 2.5,
                                          right: SizeConfig.widthMultiplier! *
                                              2.5),
                                      //  color: Colors.red,
                                      //  alignment: Alignment.centerLeft,
                                      child: Text(
                                        getLang(context, "Residential Address"),
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    2.2,
                                            fontWeight: FontWeight.bold,
                                            fontFamily: 'Arial'),
                                      ),
                                    ))
                                  ]),
                              Row(
                                  mainAxisAlignment: MainAxisAlignment
                                      .start, //Center Row contents horizontally,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                        child: Container(
                                      // color: Colors.amber,
                                      margin: EdgeInsets.only(
                                          left: SizeConfig.widthMultiplier! * 5,
                                          right:
                                              SizeConfig.widthMultiplier! * 5),
                                      height: SizeConfig.heightMultiplier! * 8,
                                      child: TextFormField(
                                          controller: address,
                                          style: TextStyle(
                                              color: Colors.blueGrey,
                                              fontSize:
                                                  SizeConfig.textMultiplier! *
                                                      2.2,
                                              fontWeight: FontWeight.normal,
                                              fontFamily: 'Arial'),
                                          decoration: InputDecoration(
                                            hintText: address.text.length > 2
                                                ? address.text
                                                : getLang(context,
                                                    'type your address'),
                                            hintStyle: TextStyle(
                                                color: Color(0xffDfDfDf),
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        2.2,
                                                fontWeight: FontWeight.normal,
                                                fontFamily: 'Arial'),
                                            enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                  color: Color(0xffDfDfDf)),
                                            ),
                                          )),
                                    )),
                                  ]),
                              Row(
                                  mainAxisAlignment: MainAxisAlignment
                                      .start, //Center Row contents horizontally,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                        child: Container(
                                      // color: Colors.amber,
                                      margin: EdgeInsets.only(
                                          left: SizeConfig.widthMultiplier! * 5,
                                          right:
                                              SizeConfig.widthMultiplier! * 5),
                                      height: SizeConfig.heightMultiplier! * 6,
                                      child: TextFormField(
                                          // controller: widget.name3,
                                          style: TextStyle(
                                              color: Colors.black,
                                              fontSize:
                                                  SizeConfig.textMultiplier! *
                                                      2.2,
                                              fontWeight: FontWeight.normal,
                                              fontFamily: 'Arial'),
                                          decoration: InputDecoration(
                                            /*  hintText:
                                            getLang(context, 'Address Line 2'),
                                        hintStyle: TextStyle(
                                            color: Color(0xffDfDfDf),
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    2.2,
                                            fontWeight: FontWeight.normal,
                                            fontFamily: 'Arial'),*/
                                            enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                  color: Color(0xffDfDfDf)),
                                            ),
                                          )),
                                    )),
                                  ]),
                              SizedBox(
                                height: SizeConfig.heightMultiplier! * 2.5,
                              ),
                              Row(
                                  mainAxisAlignment: MainAxisAlignment
                                      .start, //Center Row contents horizontally,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                        child: Container(
                                      margin: EdgeInsets.symmetric(
                                          horizontal:
                                              SizeConfig.widthMultiplier! * 2),
                                      //  color: Colors.red,
                                      //  alignment: Alignment.centerLeft,
                                      child: Text(
                                        getLang(context, "Gender"),
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    2.2,
                                            fontWeight: FontWeight.bold,
                                            fontFamily: 'Arial'),
                                      ),
                                    )),
                                    Expanded(
                                        child: Container(
                                      margin: EdgeInsets.symmetric(
                                          horizontal:
                                              SizeConfig.widthMultiplier! * 2),
                                      //  color: Colors.red,
                                      // alignment: Alignment.centerLeft,
                                      child: Text(
                                        getLang(context, "DOB"),
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    2.2,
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
                                      .start, //Center Row contents horizontally,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                      child: Container(
                                        height:
                                            SizeConfig.heightMultiplier! * 7,
                                        margin: EdgeInsets.symmetric(
                                            horizontal:
                                                SizeConfig.widthMultiplier!),
                                        padding: EdgeInsets.only(
                                            left:
                                                SizeConfig.widthMultiplier! * 5,
                                            right: SizeConfig.widthMultiplier! *
                                                5),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius:
                                              BorderRadius.circular(12),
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
                                                  getLang(context, "Gender"),
                                                  style: TextStyle(
                                                      color: Color(0xff707070),
                                                      fontSize: SizeConfig
                                                              .textMultiplier! *
                                                          2,
                                                      fontWeight:
                                                          FontWeight.normal),
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              ),
                                            ],
                                          ),
                                          items: genders
                                              .map((item) =>
                                                  DropdownMenuItem<String>(
                                                    value: lang == 'ar'
                                                        ? item.arabicName
                                                        : item.englishName,
                                                    child: Text(
                                                      lang == 'ar'
                                                          ? item.arabicName
                                                          : item.englishName,
                                                      style: TextStyle(
                                                        fontSize: 14,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color:
                                                            Color(0xff707070),
                                                      ),
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                    ),
                                                  ))
                                              .toList(),
                                          value: selectedValue,
                                          onChanged: (value) {
                                            setState(() {
                                              selectedValue = value as String;
                                            });

                                            print(selectedValue);
                                          },
                                          icon: RotatedBox(
                                            quarterTurns: lang == "ar" ? 3 : 1,
                                            child: Icon(
                                              Icons.arrow_forward_ios_sharp,
                                              size: SizeConfig
                                                      .imageSizeMultiplier! *
                                                  3,
                                              color: Colors.black,
                                            ),
                                          ),
                                          dropdownMaxHeight: 200,
                                          //  dropdownWidth: 200,
                                          dropdownPadding: null,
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
                                    ),
                                    SizedBox(
                                        width:
                                            SizeConfig.widthMultiplier! * 1.6),
                                    Expanded(
                                      child: InkWell(
                                        child: Container(
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    7,
                                            margin: EdgeInsets.symmetric(
                                                horizontal: SizeConfig
                                                    .widthMultiplier!),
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
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment
                                                  .start, //Center Row contents horizontally,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: [
                                                Expanded(
                                                  child: TextFormField(
                                                      style: TextStyle(
                                                          color: Colors.black,
                                                          fontSize: SizeConfig
                                                                  .textMultiplier! *
                                                              2.2,
                                                          fontWeight:
                                                              FontWeight.normal,
                                                          fontFamily: 'Arial'),
                                                      decoration:
                                                          InputDecoration(
                                                        contentPadding: EdgeInsets.only(
                                                            bottom: lang == "ar"
                                                                ? 0
                                                                : SizeConfig
                                                                        .heightMultiplier! *
                                                                    1.5
                                                            // HERE THE IMPORTANT PART
                                                            ),
                                                        hintText: getLang(
                                                            context,
                                                            "dd/mm/yyyy"),
                                                        hintStyle: TextStyle(
                                                            color: Color(
                                                                0xffDfDfDf),
                                                            fontSize: SizeConfig
                                                                    .textMultiplier! *
                                                                2,
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal,
                                                            fontFamily:
                                                                'Arial'),
                                                        focusedBorder:
                                                            UnderlineInputBorder(
                                                          borderSide:
                                                              BorderSide(
                                                                  color: Colors
                                                                      .red),
                                                        ),
                                                      )),
                                                ),
                                                Icon(
                                                  Icons.calendar_today_outlined,
                                                  size: SizeConfig
                                                          .imageSizeMultiplier! *
                                                      5,
                                                  color: Colors.black,
                                                ),
                                              ],
                                            )),
                                        onTap: () {
                                          _selectDate(context);
                                        },
                                      ),
                                    )
                                  ]),
                              SizedBox(
                                height: SizeConfig.heightMultiplier! * 2.5,
                              ),
                              Row(
                                  mainAxisAlignment: MainAxisAlignment
                                      .start, //Center Row contents horizontally,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                        child: Container(
                                      padding: EdgeInsets.only(
                                          left: SizeConfig.widthMultiplier! *
                                              2.5),
                                      //  color: Colors.red,
                                      // alignment: Alignment.centerLeft,
                                      child: Text(
                                        getLang(context, "Alternative Number"),
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    2.2,
                                            fontWeight: FontWeight.bold,
                                            fontFamily: 'Arial'),
                                      ),
                                    ))
                                  ]),
                              Row(
                                  mainAxisAlignment: MainAxisAlignment
                                      .start, //Center Row contents horizontally,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                        child: Container(
                                      // color: Colors.amber,
                                      margin: EdgeInsets.only(
                                          left: SizeConfig.widthMultiplier! * 2,
                                          right:
                                              SizeConfig.widthMultiplier! * 2),
                                      height: SizeConfig.heightMultiplier! * 6,
                                      child: TextFormField(
                                          // controller: widget.name3,
                                          style: TextStyle(
                                              color: Colors.black,
                                              fontSize:
                                                  SizeConfig.textMultiplier! *
                                                      2.2,
                                              fontWeight: FontWeight.normal,
                                              fontFamily: 'Arial'),
                                          decoration: InputDecoration(
                                            hintText: '+249',
                                            hintStyle: TextStyle(
                                                color: Color(0xffDfDfDf),
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        2.2,
                                                fontWeight: FontWeight.normal,
                                                fontFamily: 'Arial'),
                                            enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                  color: Color(0xffDfDfDf)),
                                            ),
                                          )),
                                    )),
                                  ]),
                              SizedBox(
                                height: SizeConfig.heightMultiplier! * 2.5,
                              ),
                              Row(
                                  mainAxisAlignment: MainAxisAlignment
                                      .start, //Center Row contents horizontally,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                        child: Container(
                                      padding: EdgeInsets.only(
                                          left: SizeConfig.widthMultiplier! *
                                              2.5),
                                      //  color: Colors.red,
                                      // alignment: Alignment.centerLeft,
                                      child: Text(
                                        getLang(context, "Educational Level"),
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    2.2,
                                            fontWeight: FontWeight.bold,
                                            fontFamily: 'Arial'),
                                      ),
                                    ))
                                  ]),
                              SizedBox(
                                height: SizeConfig.heightMultiplier! * 1.5,
                              ),
                              Row(
                                  mainAxisAlignment: MainAxisAlignment
                                      .start, //Center Row contents horizontally,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                      child: Container(
                                        height:
                                            SizeConfig.heightMultiplier! * 7,
                                        margin: EdgeInsets.only(
                                            right: SizeConfig.widthMultiplier! *
                                                3),
                                        padding: EdgeInsets.only(
                                            left:
                                                SizeConfig.widthMultiplier! * 5,
                                            right: SizeConfig.widthMultiplier! *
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
                                                          2,
                                                      fontWeight:
                                                          FontWeight.normal),
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              ),
                                            ],
                                          ),
                                          items: (lang == 'ar'
                                                  ? educationAr
                                                  : educationEn)
                                              .map((item) =>
                                                  DropdownMenuItem<String>(
                                                    value: item,
                                                    child: Text(
                                                      item,
                                                      style: TextStyle(
                                                        fontSize: 14,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color:
                                                            Color(0xff707070),
                                                      ),
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                    ),
                                                  ))
                                              .toList(),
                                          value: selectedEducation,
                                          onChanged: (value) {
                                            setState(() {
                                              selectedEducation =
                                                  value as String;
                                            });

                                            print(selectedEducation);
                                          },
                                          icon: RotatedBox(
                                            quarterTurns: lang == "ar" ? 3 : 1,
                                            child: Icon(
                                              Icons.arrow_forward_ios_sharp,
                                              size: SizeConfig
                                                      .imageSizeMultiplier! *
                                                  3,
                                              color: Colors.black,
                                            ),
                                          ),
                                          dropdownMaxHeight: 200,
                                          //  dropdownWidth: 200,
                                          dropdownPadding: null,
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
                                    ),
                                  ]),

                              SizedBox(
                                height: SizeConfig.heightMultiplier! * 2.5,
                              ),
                              Row(
                                  mainAxisAlignment: MainAxisAlignment
                                      .start, //Center Row contents horizontally,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                        child: Container(
                                      padding: EdgeInsets.only(
                                          left: SizeConfig.widthMultiplier! *
                                              2.5),
                                      //  color: Colors.red,
                                      // alignment: Alignment.centerLeft,
                                      child: Text(
                                        getLang(context, "City"),
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    2.2,
                                            fontWeight: FontWeight.bold,
                                            fontFamily: 'Arial'),
                                      ),
                                    ))
                                  ]),
                              Row(
                                  mainAxisAlignment: MainAxisAlignment
                                      .start, //Center Row contents horizontally,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                        child: Container(
                                      // color: Colors.amber,
                                      margin: EdgeInsets.only(
                                          left: SizeConfig.widthMultiplier! * 2,
                                          right:
                                              SizeConfig.widthMultiplier! * 2),
                                      height: SizeConfig.heightMultiplier! * 6,
                                      child: TextFormField(
                                          //controller: widget.name3,
                                          style: TextStyle(
                                              color: Colors.black,
                                              fontSize:
                                                  SizeConfig.textMultiplier! *
                                                      2.2,
                                              fontWeight: FontWeight.normal,
                                              fontFamily: 'Arial'),
                                          decoration: InputDecoration(
                                            hintText:
                                                getLang(context, 'Your City'),
                                            hintStyle: TextStyle(
                                                color: Color(0xffDfDfDf),
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        2.2,
                                                fontWeight: FontWeight.normal,
                                                fontFamily: 'Arial'),
                                            enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                  color: Color(0xffDfDfDf)),
                                            ),
                                          )),
                                    )),
                                  ]),
                              SizedBox(
                                height: SizeConfig.heightMultiplier! * 2.5,
                              ),
                              Row(
                                  mainAxisAlignment: MainAxisAlignment
                                      .start, //Center Row contents horizontally,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                        child: Container(
                                      padding: EdgeInsets.only(
                                          left: SizeConfig.widthMultiplier! *
                                              2.5),
                                      //  color: Colors.red,
                                      //  alignment: Alignment.centerLeft,
                                      child: Text(
                                        getLang(context, "State"),
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    2.2,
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
                                      .start, //Center Row contents horizontally,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                      child: Container(
                                        height:
                                            SizeConfig.heightMultiplier! * 7,
                                        margin: EdgeInsets.only(
                                            right: SizeConfig.widthMultiplier! *
                                                3),
                                        padding: EdgeInsets.only(
                                            left:
                                                SizeConfig.widthMultiplier! * 5,
                                            right: SizeConfig.widthMultiplier! *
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
                                                      fontSize: SizeConfig
                                                              .textMultiplier! *
                                                          2,
                                                      fontWeight:
                                                          FontWeight.normal),
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              ),
                                            ],
                                          ),
                                          items: null,
                                          value: selectedEducation,
                                          onChanged: (value) {
                                            setState(() {
                                              selectedEducation =
                                                  value as String;
                                            });

                                            print(selectedEducation);
                                          },
                                          icon: RotatedBox(
                                            quarterTurns: lang == 'ar' ? 3 : 1,
                                            child: Icon(
                                              Icons.arrow_forward_ios_sharp,
                                              size: SizeConfig
                                                      .imageSizeMultiplier! *
                                                  3,
                                              color: Colors.black,
                                            ),
                                          ),
                                          dropdownMaxHeight: 200,
                                          //  dropdownWidth: 200,
                                          dropdownPadding: null,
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
                                    ),
                                  ]),
                              SizedBox(
                                height: SizeConfig.heightMultiplier! * 2.5,
                              ),
                              Row(
                                  mainAxisAlignment: MainAxisAlignment
                                      .start, //Center Row contents horizontally,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                        child: Container(
                                      padding: EdgeInsets.only(
                                          left: SizeConfig.widthMultiplier! *
                                              2.5),
                                      //  color: Colors.red,
                                      // alignment: Alignment.centerLeft,
                                      child: RichText(
                                        text: TextSpan(
                                          text:
                                              getLang(context, "Email Address"),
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
                                                  " ( ${getLang(context, "optional")})",
                                              style: TextStyle(
                                                  color: Colors.red,
                                                  fontSize: SizeConfig
                                                          .textMultiplier! *
                                                      2,
                                                  fontWeight: FontWeight.bold,
                                                  fontFamily: "Arial"),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ))
                                  ]),
                              Row(
                                  mainAxisAlignment: MainAxisAlignment
                                      .start, //Center Row contents horizontally,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                        child: Container(
                                      // color: Colors.amber,
                                      margin: EdgeInsets.only(
                                          left: SizeConfig.widthMultiplier! * 2,
                                          right:
                                              SizeConfig.widthMultiplier! * 2),
                                      height: SizeConfig.heightMultiplier! * 6,
                                      child: TextFormField(
                                          // controller: address,
                                          style: TextStyle(
                                              color: Colors.black,
                                              fontSize:
                                                  SizeConfig.textMultiplier! *
                                                      2.2,
                                              fontWeight: FontWeight.normal,
                                              fontFamily: 'Arial'),
                                          decoration: InputDecoration(
                                            hintText: getLang(
                                                context, 'Enter your mail'),
                                            hintStyle: TextStyle(
                                                color: Color(0xffDfDfDf),
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        2.2,
                                                fontWeight: FontWeight.normal,
                                                fontFamily: 'Arial'),
                                            enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                  color: Color(0xffDfDfDf)),
                                            ),
                                          )),
                                    )),
                                  ]),
                              SizedBox(
                                height: SizeConfig.heightMultiplier! * 2.5,
                              ),
                              Row(
                                  mainAxisAlignment: MainAxisAlignment
                                      .start, //Center Row contents horizontally,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                        child: Container(
                                      padding: EdgeInsets.only(
                                          left: SizeConfig.widthMultiplier! *
                                              2.5),
                                      //  color: Colors.red,
                                      //alignment: Alignment.centerLeft,
                                      child: Text(
                                        getLang(context, "Farm Size"),
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    2.2,
                                            fontWeight: FontWeight.bold,
                                            fontFamily: 'Arial'),
                                      ),
                                    ))
                                  ]),
                              Row(
                                  mainAxisAlignment: MainAxisAlignment
                                      .start, //Center Row contents horizontally,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                        child: Container(
                                      // color: Colors.amber,
                                      margin: EdgeInsets.only(
                                          left: SizeConfig.widthMultiplier! * 2,
                                          right:
                                              SizeConfig.widthMultiplier! * 2),
                                      height: SizeConfig.heightMultiplier! * 6,
                                      child: TextFormField(
                                          //  controller: widget.name3,
                                          style: TextStyle(
                                              color: Colors.black,
                                              fontSize:
                                                  SizeConfig.textMultiplier! *
                                                      2.2,
                                              fontWeight: FontWeight.normal,
                                              fontFamily: 'Arial'),
                                          decoration: InputDecoration(
                                            hintText: getLang(
                                                context, 'Enter the Number'),
                                            hintStyle: TextStyle(
                                                color: Color(0xffDfDfDf),
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        2.2,
                                                fontWeight: FontWeight.normal,
                                                fontFamily: 'Arial'),
                                            enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                  color: Color(0xffDfDfDf)),
                                            ),
                                          )),
                                    )),
                                  ]),
                              SizedBox(
                                height: SizeConfig.heightMultiplier! * 2.5,
                              ),
                              Row(
                                  mainAxisAlignment: MainAxisAlignment
                                      .start, //Center Row contents horizontally,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                        child: Container(
                                      padding: EdgeInsets.only(
                                          left: SizeConfig.widthMultiplier! *
                                              2.5),
                                      //  color: Colors.red,
                                      //alignment: Alignment.centerLeft,
                                      child: Text(
                                        getLang(context, "Farm Location"),
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    2.2,
                                            fontWeight: FontWeight.bold,
                                            fontFamily: 'Arial'),
                                      ),
                                    ))
                                  ]),
                              Row(
                                  mainAxisAlignment: MainAxisAlignment
                                      .start, //Center Row contents horizontally,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                        child: Container(
                                            //color: Colors.amber,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    6,
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment
                                                  .start, //Center Row contents horizontally,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: [
                                                Container(
                                                  width: SizeConfig
                                                          .widthMultiplier! *
                                                      40,
                                                  margin: EdgeInsets.symmetric(
                                                      horizontal: SizeConfig
                                                              .widthMultiplier! *
                                                          1.5),
                                                  child: TextFormField(
                                                      //  controller: widget.name1,
                                                      style: TextStyle(
                                                          color: Colors.black,
                                                          fontSize: SizeConfig
                                                                  .textMultiplier! *
                                                              2.2,
                                                          fontWeight:
                                                              FontWeight.normal,
                                                          fontFamily: 'Arial'),
                                                      decoration:
                                                          InputDecoration(
                                                        hintText: getLang(
                                                            context, 'Area'),
                                                        hintStyle: TextStyle(
                                                            color: Color(
                                                                0xffDfDfDf),
                                                            fontSize: SizeConfig
                                                                    .textMultiplier! *
                                                                2.2,
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal,
                                                            fontFamily:
                                                                'Arial'),
                                                        enabledBorder:
                                                            UnderlineInputBorder(
                                                          borderSide: BorderSide(
                                                              color: Color(
                                                                  0xffDfDfDf)),
                                                        ),
                                                      )),
                                                ),
                                                SizedBox(
                                                  width: SizeConfig
                                                          .widthMultiplier! *
                                                      2.5,
                                                ),
                                                Container(
                                                  width: SizeConfig
                                                          .widthMultiplier! *
                                                      40,
                                                  margin: EdgeInsets.symmetric(
                                                      horizontal: SizeConfig
                                                              .widthMultiplier! *
                                                          1.5),
                                                  child: TextFormField(
                                                      // controller: widget.name2,
                                                      style: TextStyle(
                                                          color: Colors.black,
                                                          fontSize: SizeConfig
                                                                  .textMultiplier! *
                                                              2.2,
                                                          fontWeight:
                                                              FontWeight.normal,
                                                          fontFamily: 'Arial'),
                                                      decoration:
                                                          InputDecoration(
                                                        hintText: getLang(
                                                            context, 'State'),
                                                        hintStyle: TextStyle(
                                                            color: Color(
                                                                0xffDfDfDf),
                                                            fontSize: SizeConfig
                                                                    .textMultiplier! *
                                                                2.2,
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal,
                                                            fontFamily:
                                                                'Arial'),
                                                        enabledBorder:
                                                            UnderlineInputBorder(
                                                          borderSide: BorderSide(
                                                              color: Color(
                                                                  0xffDfDfDf)),
                                                        ),
                                                      )),
                                                ),
                                              ],
                                            ))),
                                  ]),
                              SizedBox(
                                height: SizeConfig.heightMultiplier! * 2.5,
                              ),
                              Row(
                                  mainAxisAlignment: MainAxisAlignment
                                      .start, //Center Row contents horizontally,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                        child: Container(
                                            padding: EdgeInsets.only(
                                                left: SizeConfig
                                                        .widthMultiplier! *
                                                    2.5),
                                            //  color: Colors.red,
                                            //alignment: Alignment.centerLeft,
                                            child: RichText(
                                              text: TextSpan(
                                                text: getLang(
                                                    context, "Crops Farmed"),
                                                style: TextStyle(
                                                    color: Colors.black,
                                                    fontSize: SizeConfig
                                                            .textMultiplier! *
                                                        2.2,
                                                    fontWeight: FontWeight.bold,
                                                    fontFamily: 'Arial'),
                                                children: <TextSpan>[
                                                  TextSpan(
                                                    text:
                                                        " ${crops.length} ${getLang(context, "Crops available")}",
                                                    style: TextStyle(
                                                        color: Colors.red,
                                                        fontSize: SizeConfig
                                                                .textMultiplier! *
                                                            2,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontFamily: "Arial"),
                                                  ),
                                                ],
                                              ),
                                            )))
                                  ]),
                              SizedBox(height: SizeConfig.heightMultiplier!),
                              ChipsChoice<String>.multiple(
                                choiceActiveStyle: C2ChoiceStyle(
                                  borderColor: Colors.red,
                                  labelStyle: TextStyle(color: Colors.red),
                                  color: Colors.red,
                                ),
                                value: tags,
                                onChanged: (val) => setState(() => tags = val),
                                choiceItems: C2Choice.listFrom<String, String>(
                                  source: (lang == 'ar' ? cropsAr : crops),
                                  value: (i, v) => v,
                                  label: (i, v) => v,
                                ),
                                choiceStyle: C2ChoiceStyle(
                                    labelStyle: TextStyle(
                                        fontSize:
                                            SizeConfig.textMultiplier! * 1.2),
                                    color: Colors.red),
                              ),

                              SizedBox(
                                height: SizeConfig.heightMultiplier! * 2.5,
                              ),
                              Row(
                                  mainAxisAlignment: MainAxisAlignment
                                      .start, //Center Row contents horizontally,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                        child: Container(
                                      padding: EdgeInsets.only(
                                          left: SizeConfig.widthMultiplier! *
                                              2.5),
                                      //  color: Colors.red,
                                      // alignment: Alignment.centerLeft,
                                      child: Text(
                                        getLang(context, "Farming type"),
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    2.2,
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
                                      .start, //Center Row contents horizontally,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                        child: Container(
                                            height:
                                                SizeConfig.widthMultiplier! * 8,
                                            width: SizeConfig.widthMultiplier! *
                                                40,
                                            //color: Colors.red,
                                            margin: EdgeInsets.all(2),
                                            padding: EdgeInsets.symmetric(
                                                horizontal: 4),
                                            alignment: Alignment.center,
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment
                                                  .start, //Center Row contents horizontally,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: [
                                                InkWell(
                                                    child: Container(
                                                      width: SizeConfig
                                                              .widthMultiplier! *
                                                          40,
                                                      height: SizeConfig
                                                              .heightMultiplier! *
                                                          8,
                                                      //   color: Colors.white,
                                                      margin: EdgeInsets.all(2),
                                                      padding:
                                                          EdgeInsets.symmetric(
                                                              horizontal: 4),
                                                      child: Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .start, //Center Row contents horizontally,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .center,
                                                        children: [
                                                          Align(
                                                            alignment: Alignment
                                                                .center,
                                                            child: Container(
                                                              width: SizeConfig
                                                                      .widthMultiplier! *
                                                                  3,
                                                              height: SizeConfig
                                                                      .heightMultiplier! *
                                                                  5,
                                                              child: Radio(
                                                                value: 1,
                                                                groupValue:
                                                                    _Farmingtypevalue,
                                                                activeColor:
                                                                    Colors.red,
                                                                onChanged:
                                                                    (value) {
                                                                  setState(() {
                                                                    _Farmingtypevalue =
                                                                        1;
                                                                  });
                                                                },
                                                              ),
                                                            ),
                                                          ),
                                                          SizedBox(
                                                              width: SizeConfig
                                                                      .widthMultiplier! *
                                                                  2),
                                                          Container(
                                                            alignment: lang ==
                                                                    'ar'
                                                                ? Alignment
                                                                    .centerRight
                                                                : Alignment
                                                                    .centerLeft,
                                                            //  alignment: Alignment
                                                            //   .centerLeft,
                                                            width: SizeConfig
                                                                    .widthMultiplier! *
                                                                20,
                                                            height: SizeConfig
                                                                    .heightMultiplier! *
                                                                5,
                                                            child: Text(
                                                              getLang(context,
                                                                  "Rainfed"),
                                                              style: TextStyle(
                                                                  color: Colors
                                                                      .black,
                                                                  fontSize:
                                                                      SizeConfig.textMultiplier! *
                                                                          2,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .normal,
                                                                  fontFamily:
                                                                      'Arial'),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    onTap: () {
                                                      setState(() {
                                                        _Farmingtypevalue = 1;
                                                      });
                                                    }),
                                                SizedBox(
                                                  width: SizeConfig
                                                          .widthMultiplier! *
                                                      2.5,
                                                ),
                                                InkWell(
                                                    child: Container(
                                                      width: SizeConfig
                                                              .widthMultiplier! *
                                                          40,
                                                      height: SizeConfig
                                                              .heightMultiplier! *
                                                          8,
                                                      //  color: Colors.white,
                                                      margin: EdgeInsets.all(2),
                                                      padding:
                                                          EdgeInsets.symmetric(
                                                              horizontal: 4),
                                                      child: Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .start, //Center Row contents horizontally,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .center,
                                                        children: [
                                                          Container(
                                                            width: SizeConfig
                                                                    .widthMultiplier! *
                                                                3,
                                                            height: SizeConfig
                                                                    .heightMultiplier! *
                                                                5,
                                                            child: Radio(
                                                              activeColor:
                                                                  Colors.red,
                                                              value: 2,
                                                              groupValue:
                                                                  _Farmingtypevalue,
                                                              onChanged:
                                                                  (value) {
                                                                setState(() {
                                                                  _Farmingtypevalue =
                                                                      2;
                                                                });
                                                              },
                                                            ),
                                                          ),
                                                          SizedBox(
                                                              width: SizeConfig
                                                                      .widthMultiplier! *
                                                                  2),
                                                          Container(
                                                            alignment: lang ==
                                                                    'ar'
                                                                ? Alignment
                                                                    .centerRight
                                                                : Alignment
                                                                    .centerLeft,
                                                            width: SizeConfig
                                                                    .widthMultiplier! *
                                                                20,
                                                            height: SizeConfig
                                                                    .heightMultiplier! *
                                                                5,
                                                            child: Text(
                                                              getLang(context,
                                                                  "Irrigated"),
                                                              style: TextStyle(
                                                                  color: Colors
                                                                      .black,
                                                                  fontSize:
                                                                      SizeConfig.textMultiplier! *
                                                                          2,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .normal,
                                                                  fontFamily:
                                                                      'Arial'),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    onTap: () {
                                                      setState(() {
                                                        _Farmingtypevalue = 2;
                                                      });
                                                    }),
                                              ],
                                            )))
                                  ]),
                              SizedBox(
                                height: SizeConfig.heightMultiplier! * 2.5,
                              ),
                              Row(
                                  mainAxisAlignment: MainAxisAlignment
                                      .start, //Center Row contents horizontally,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                        child: Container(
                                      padding: EdgeInsets.only(
                                          left: SizeConfig.widthMultiplier! *
                                              2.5),
                                      //  color: Colors.red,
                                      // alignment: Alignment.centerLeft,
                                      child: Text(
                                        getLang(context,
                                            "Are you a member of a farmer\’s association/union?"),
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    2.2,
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
                                      .start, //Center Row contents horizontally,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                        child: Container(
                                            height:
                                                SizeConfig.widthMultiplier! * 8,
                                            width: SizeConfig.widthMultiplier! *
                                                40,
                                            //color: Colors.red,
                                            margin: EdgeInsets.all(2),
                                            padding: EdgeInsets.symmetric(
                                                horizontal: 4),
                                            alignment: Alignment.center,
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment
                                                  .start, //Center Row contents horizontally,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: [
                                                InkWell(
                                                    child: Container(
                                                      width: SizeConfig
                                                              .widthMultiplier! *
                                                          40,
                                                      height: SizeConfig
                                                              .heightMultiplier! *
                                                          8,
                                                      //  color: Colors.white,
                                                      margin: EdgeInsets.all(2),
                                                      padding:
                                                          EdgeInsets.symmetric(
                                                              horizontal: 4),
                                                      child: Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .start, //Center Row contents horizontally,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .center,
                                                        children: [
                                                          Align(
                                                            alignment: Alignment
                                                                .center,
                                                            child: Container(
                                                              width: SizeConfig
                                                                      .widthMultiplier! *
                                                                  3,
                                                              height: SizeConfig
                                                                      .heightMultiplier! *
                                                                  5,
                                                              child: Radio(
                                                                value: 1,
                                                                groupValue:
                                                                    _yesNovalue,
                                                                activeColor:
                                                                    Colors.red,
                                                                onChanged:
                                                                    (value) {
                                                                  setState(() {
                                                                    _yesNovalue =
                                                                        1;
                                                                  });
                                                                },
                                                              ),
                                                            ),
                                                          ),
                                                          SizedBox(
                                                              width: SizeConfig
                                                                      .widthMultiplier! *
                                                                  2),
                                                          Container(
                                                            alignment: lang ==
                                                                    'ar'
                                                                ? Alignment
                                                                    .centerRight
                                                                : Alignment
                                                                    .centerLeft,
                                                            width: SizeConfig
                                                                    .widthMultiplier! *
                                                                20,
                                                            height: SizeConfig
                                                                    .heightMultiplier! *
                                                                5,
                                                            child: Text(
                                                              getLang(context,
                                                                  "Yes"),
                                                              style: TextStyle(
                                                                  color: Colors
                                                                      .black,
                                                                  fontSize:
                                                                      SizeConfig.textMultiplier! *
                                                                          2,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .normal,
                                                                  fontFamily:
                                                                      'Arial'),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    onTap: () {
                                                      setState(() {
                                                        _yesNovalue = 1;
                                                      });
                                                    }),
                                                SizedBox(
                                                  width: SizeConfig
                                                          .widthMultiplier! *
                                                      2.5,
                                                ),
                                                InkWell(
                                                    child: Container(
                                                      width: SizeConfig
                                                              .widthMultiplier! *
                                                          40,
                                                      height: SizeConfig
                                                              .heightMultiplier! *
                                                          8,
                                                      //  color: Colors.yellow,
                                                      margin: EdgeInsets.all(2),
                                                      padding:
                                                          EdgeInsets.symmetric(
                                                              horizontal: 4),
                                                      child: Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .start, //Center Row contents horizontally,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .center,
                                                        children: [
                                                          Container(
                                                            width: SizeConfig
                                                                    .widthMultiplier! *
                                                                3,
                                                            height: SizeConfig
                                                                    .heightMultiplier! *
                                                                5,
                                                            child: Radio(
                                                              activeColor:
                                                                  Colors.red,
                                                              value: 2,
                                                              groupValue:
                                                                  _yesNovalue,
                                                              onChanged:
                                                                  (value) {
                                                                setState(() {
                                                                  _yesNovalue =
                                                                      2;
                                                                });
                                                              },
                                                            ),
                                                          ),
                                                          SizedBox(
                                                              width: SizeConfig
                                                                      .widthMultiplier! *
                                                                  2),
                                                          Container(
                                                            //  color: Colors.red,
                                                            alignment: lang ==
                                                                    'ar'
                                                                ? Alignment
                                                                    .centerRight
                                                                : Alignment
                                                                    .centerLeft,
                                                            padding:
                                                                EdgeInsets.zero,
                                                            width: SizeConfig
                                                                    .widthMultiplier! *
                                                                20,
                                                            height: SizeConfig
                                                                    .heightMultiplier! *
                                                                5,
                                                            child: Text(
                                                              getLang(context,
                                                                  "No"),
                                                              style: TextStyle(
                                                                  color: Colors
                                                                      .black,
                                                                  fontSize:
                                                                      SizeConfig.textMultiplier! *
                                                                          2,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .normal,
                                                                  fontFamily:
                                                                      'Arial'),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    onTap: () {
                                                      setState(() {
                                                        _yesNovalue = 2;
                                                      });
                                                    }),
                                              ],
                                            )))
                                  ]),
                              SizedBox(
                                height: SizeConfig.heightMultiplier! * 2.5,
                              ),
                              Row(
                                  mainAxisAlignment: MainAxisAlignment
                                      .start, //Center Row contents horizontally,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                        child: Container(
                                      padding: EdgeInsets.only(
                                          left: SizeConfig.widthMultiplier! *
                                              2.5),
                                      //  color: Colors.red,
                                      //   alignment: lang == 'ar'
                                      //  ? Alignment.centerRight
                                      // : Alignment.centerLeft,
                                      child: Text(
                                        getLang(context,
                                            "Name of association / Union (Open answer)"),
                                        style: TextStyle(
                                            color: _yesNovalue == 1
                                                ? Colors.black
                                                : Colors.black.withOpacity(0.5),
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    2.2,
                                            fontWeight: FontWeight.bold,
                                            fontFamily: 'Arial'),
                                      ),
                                    ))
                                  ]),
                              Row(
                                  mainAxisAlignment: MainAxisAlignment
                                      .start, //Center Row contents horizontally,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                        child: Container(
                                      // color: Colors.amber,
                                      margin: EdgeInsets.only(
                                          left: SizeConfig.widthMultiplier! * 2,
                                          right:
                                              SizeConfig.widthMultiplier! * 2),
                                      height: SizeConfig.heightMultiplier! * 6,
                                      child: TextFormField(
                                          //   controller: widget.name3,
                                          readOnly:
                                              _yesNovalue == 1 ? false : true,
                                          style: TextStyle(
                                              color: Colors.black,
                                              fontSize:
                                                  SizeConfig.textMultiplier! *
                                                      2.2,
                                              fontWeight: FontWeight.normal,
                                              fontFamily: 'Arial'),
                                          decoration: InputDecoration(
                                            hintText:
                                                getLang(context, 'Type here'),
                                            hintStyle: TextStyle(
                                                color: Color(0xffDfDfDf),
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        2.2,
                                                fontWeight: FontWeight.normal,
                                                fontFamily: 'Arial'),
                                            enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                  color: Color(0xffDfDfDf)),
                                            ),
                                          )),
                                    )),
                                  ]),
                              Row(
                                  mainAxisAlignment: MainAxisAlignment
                                      .start, //Center Row contents horizontally,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                        child: Container(
                                      // color: Colors.amber,
                                      margin: EdgeInsets.only(
                                          left: SizeConfig.widthMultiplier! * 2,
                                          right:
                                              SizeConfig.widthMultiplier! * 2),
                                      height: SizeConfig.heightMultiplier! * 6,
                                      child: TextFormField(
                                          //  controller: widget.name3,
                                          readOnly:
                                              _yesNovalue == 1 ? false : true,
                                          style: TextStyle(
                                              color: Colors.black,
                                              fontSize:
                                                  SizeConfig.textMultiplier! *
                                                      2.2,
                                              fontWeight: FontWeight.normal,
                                              fontFamily: 'Arial'),
                                          decoration: InputDecoration(
                                            enabledBorder: UnderlineInputBorder(
                                              borderSide: BorderSide(
                                                  color: Color(0xffDfDfDf)),
                                            ),
                                          )),
                                    )),
                                  ]),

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
                                          left: SizeConfig.widthMultiplier! *
                                              2.5),
                                      //  color: Colors.red,
                                      // alignment: Alignment.centerLeft,
                                      child: Text(
                                        getLang(context,
                                            "Upload your profile image(Optional)"),
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    2.2,
                                            fontWeight: FontWeight.bold,
                                            fontFamily: 'Arial'),
                                      ),
                                    ))
                                  ]),
                              SizedBox(
                                height: SizeConfig.heightMultiplier! * 3,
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
                                          width:
                                              SizeConfig.widthMultiplier! * 30,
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
                                                // cameraOn
                                                //  ? Demo()
                                                //  :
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
                                                SizeConfig.heightMultiplier! *
                                                    15,
                                            width: SizeConfig.widthMultiplier! *
                                                30,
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
                                                ]))
                                      ]
                                    : [
                                        Container(
                                          margin: EdgeInsets.only(
                                              top:
                                                  SizeConfig.heightMultiplier! *
                                                      2,
                                              left:
                                                  SizeConfig.widthMultiplier! *
                                                      2.5,
                                              right:
                                                  SizeConfig.widthMultiplier! *
                                                      2.5),
                                          height:
                                              SizeConfig.heightMultiplier! * 25,
                                          width:
                                              SizeConfig.widthMultiplier! * 55,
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
                                              top:
                                                  SizeConfig.heightMultiplier! *
                                                      2,
                                              left: SizeConfig.widthMultiplier!,
                                              right:
                                                  SizeConfig.widthMultiplier! *
                                                      2.5),
                                          height:
                                              SizeConfig.heightMultiplier! * 30,
                                          width:
                                              SizeConfig.widthMultiplier! * 20,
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
                                                height: SizeConfig
                                                        .heightMultiplier! *
                                                    8,
                                                width: SizeConfig
                                                        .widthMultiplier! *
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
                                                        CrossAxisAlignment
                                                            .center,
                                                    children: [
                                                      Center(
                                                          child: IconButton(
                                                        padding:
                                                            EdgeInsets.zero,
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
                                                height: SizeConfig
                                                    .heightMultiplier!,
                                              ),
                                              Container(
                                                height: SizeConfig
                                                        .heightMultiplier! *
                                                    8,
                                                width: SizeConfig
                                                        .widthMultiplier! *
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
                                                        CrossAxisAlignment
                                                            .center,
                                                    children: [
                                                      Center(
                                                          child: IconButton(
                                                        padding:
                                                            EdgeInsets.zero,
                                                        icon: Icon(
                                                            Icons.add_box,
                                                            color: Colors.red,
                                                            size: SizeConfig
                                                                    .imageSizeMultiplier! *
                                                                6),
                                                        onPressed: getIamgG,
                                                      ))
                                                    ]),
                                              ),
                                              SizedBox(
                                                height: SizeConfig
                                                    .heightMultiplier!,
                                              ),
                                              Container(
                                                height: SizeConfig
                                                        .heightMultiplier! *
                                                    8,
                                                width: SizeConfig
                                                        .widthMultiplier! *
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
                                                        CrossAxisAlignment
                                                            .center,
                                                    children: [
                                                      Center(
                                                          child: IconButton(
                                                        padding:
                                                            EdgeInsets.zero,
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
                                      ],
                              ),
                            ]))))));
  }
}
