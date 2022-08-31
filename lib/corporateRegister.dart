import 'dart:io';

import 'package:chips_choice_null_safety/chips_choice_null_safety.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mse/Dash.dart';
import 'package:mse/applocal.dart';
import 'package:mse/config.dart';
import 'package:mse/content/termCondition.dart';
import 'package:mse/main.dart';

class CorporateRegister extends StatefulWidget {
  String name1;
  String name2;
  String name3;
  String mobile;
  String address;
  CorporateRegister(
      {Key? key,
      required this.name1,
      required this.name2,
      required this.name3,
      required this.mobile,
      required this.address})
      : super(key: key);

  @override
  State<CorporateRegister> createState() => _CorporateRegisterState();
}

class _CorporateRegisterState extends State<CorporateRegister> {
  final _formKey = GlobalKey<FormState>();
  AutovalidateMode mode = AutovalidateMode.disabled;
  TextEditingController name1 = TextEditingController();
  TextEditingController name2 = TextEditingController();
  TextEditingController name3 = TextEditingController();
  TextEditingController address = TextEditingController();
  TextEditingController mobile = TextEditingController();
  //=============multiplee selection for crops
  var lang;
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
  //=========================
  List<String> products = [
    "Machinery",
    "Implements",
    "Spare Part",
    "Seeds",
    "Fertilisers & Pesticides",
    "Grain handling /CIMBRIA",
    "Tyers",
    "Agriculter services",
  ];
  List<String> productsAr = [
    "آلات",
    "تطبيقات",
    "قطع غيار",
    "بذور",
    "الأسمدة و المبيدات",
    "معالج الحبوب /CIMBRIA",
    "تايرز",
    "خدمات",
  ];
  List<String> selectedProducts = [];
  //========================
  bool _passwordVisible = false;
  bool _passwordVisible1 = false;
  String? selectedValue;
  List<String> items = [
    'Bahre',
    'Khartom',
  ];
  String? selectedArea;
  List<String> itemsArea = [
    'Manshia',
    'Bri',
  ];
  String? selectedSector;
  List<String> itemsSector = [
    'NO.400',
    'NO.600',
  ];
  String? selectedSer;
  List<String> service = ['service1', 'service2', 'service3'];
  var _Farmingtypevalue = 1;
  bool isCheck1 = false;
  bool isCheck2 = false;
  bool isCheck3 = false;
  bool isCheck4 = false;
  var _yesNovalue = 1;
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
    name1.text = widget.name1 + " " + widget.name2 + " " + widget.name3;
    //  name2.text = widget.name2;
    // name3.text = widget.name3;
    address.text = widget.address;
    mobile.text = widget.mobile;
    setState(() {
      lang = mySharedPreferences!.getString('lang');
      //  arabicLanguage = lang == 'ar' ? true : false;
      print("in first step${lang}");
    });
    print(address.text.length);
  }

  Widget build(BuildContext context) {
    return Form(
        key: _formKey,
        autovalidateMode: mode,
        child: Scaffold(
            bottomSheet: InkWell(
              child: Row(
                  mainAxisAlignment: MainAxisAlignment
                      .center, //Center Row contents horizontally,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      margin: EdgeInsets.symmetric(
                          vertical: SizeConfig.heightMultiplier! * 2),
                      height: SizeConfig.heightMultiplier! * 7,
                      width: SizeConfig.widthMultiplier! * 90,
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
                  ]),
              onTap: () {
                Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(
                        builder: (context) => TermCondition(
                              afterregister: true,
                            )),
                    (route) => false);
                /*  if (isActive) {
                setState(() {
                  mySharedPreferences?.setBool('login', true).then((value) =>
                      Navigator.of(context).push(
                          MaterialPageRoute(builder: (context) => Dash())));
                });
              }*/
              },
            ),
            resizeToAvoidBottomInset: true,
            body: SingleChildScrollView(
                physics: AlwaysScrollableScrollPhysics(),
                child: Container(
                    padding: EdgeInsets.symmetric(
                        horizontal: SizeConfig.widthMultiplier! * 4,
                        vertical: SizeConfig.heightMultiplier! * 4),
                    height: SizeConfig.heightMultiplier! * 285,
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
                                  // alignment: Alignment.centerLeft,
                                  child: Text(
                                    getLang(context,
                                        "Continuous registration as a Corporate"),
                                    style: TextStyle(
                                        color: Colors.red,
                                        fontSize:
                                            SizeConfig.textMultiplier! * 1.5,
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
                                  padding: EdgeInsets.only(left: 0),
                                  //  color: Colors.red,
                                  //   alignment: Alignment.centerLeft,
                                  child: Text(
                                    getLang(context, "Company Name"),
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize:
                                            SizeConfig.textMultiplier! * 2.2,
                                        fontWeight: FontWeight.bold,
                                        fontFamily: 'Arial'),
                                  ),
                                ),
                              ),
                            ],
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
                                      left: SizeConfig.widthMultiplier! * 2,
                                      right: SizeConfig.widthMultiplier! * 2),
                                  height: SizeConfig.heightMultiplier! * 5,
                                  child: TextFormField(
                                      //controller: mobile,
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontSize:
                                              SizeConfig.textMultiplier! * 2.2,
                                          fontWeight: FontWeight.normal,
                                          fontFamily: 'Arial'),
                                      decoration: InputDecoration(
                                        hintText:
                                            getLang(context, 'Company Name'),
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
                          //================registration number
                          Row(
                            mainAxisAlignment: MainAxisAlignment
                                .start, //Center Row contents horizontally,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(
                                child: Container(
                                  padding: EdgeInsets.only(left: 0),
                                  //  color: Colors.red,
                                  //  alignment: Alignment.centerLeft,
                                  child: Text(
                                    getLang(context, "Registartion Number"),
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize:
                                            SizeConfig.textMultiplier! * 2.2,
                                        fontWeight: FontWeight.bold,
                                        fontFamily: 'Arial'),
                                  ),
                                ),
                              ),
                            ],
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
                                      left: SizeConfig.widthMultiplier! * 2,
                                      right: SizeConfig.widthMultiplier! * 2),
                                  height: SizeConfig.heightMultiplier! * 5,
                                  child: TextFormField(
                                      // controller: mobile,
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontSize:
                                              SizeConfig.textMultiplier! * 2.2,
                                          fontWeight: FontWeight.normal,
                                          fontFamily: 'Arial'),
                                      decoration: InputDecoration(
                                        hintText: getLang(
                                            context, 'Enter the Reg. Number'),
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
                          //==============HR address
                          Row(
                            mainAxisAlignment: MainAxisAlignment
                                .start, //Center Row contents horizontally,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(
                                child: Container(
                                  padding: EdgeInsets.only(left: 0),
                                  //  color: Colors.red,
                                  //  alignment: Alignment.centerLeft,
                                  child: Text(
                                    getLang(context, "HR Address"),
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize:
                                            SizeConfig.textMultiplier! * 2.2,
                                        fontWeight: FontWeight.bold,
                                        fontFamily: 'Arial'),
                                  ),
                                ),
                              ),
                            ],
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
                                      left: SizeConfig.widthMultiplier! * 2,
                                      right: SizeConfig.widthMultiplier! * 2),
                                  height: SizeConfig.heightMultiplier! * 5,
                                  child: TextFormField(
                                      controller: address,
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontSize:
                                              SizeConfig.textMultiplier! * 2.2,
                                          fontWeight: FontWeight.normal,
                                          fontFamily: 'Arial'),
                                      decoration: InputDecoration(
                                        hintText:
                                            getLang(context, 'Enter Address'),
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
                          //===========================farm address
                          Row(
                              mainAxisAlignment: MainAxisAlignment
                                  .start, //Center Row contents horizontally,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                    child: Container(
                                  margin: EdgeInsets.symmetric(horizontal: 0),
                                  //  color: Colors.red,
                                  //alignment: Alignment.centerLeft,
                                  child: Text(
                                    getLang(
                                        context, "Farm / Operation Location"),
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize:
                                            SizeConfig.textMultiplier! * 2.2,
                                        fontWeight: FontWeight.bold,
                                        fontFamily: 'Arial'),
                                  ),
                                )),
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
                                    height: SizeConfig.heightMultiplier! * 7,
                                    margin: EdgeInsets.symmetric(
                                        horizontal:
                                            SizeConfig.widthMultiplier!),
                                    padding: EdgeInsets.only(
                                        left: SizeConfig.widthMultiplier! * 5,
                                        right: SizeConfig.widthMultiplier! * 5),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(12),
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
                                              getLang(context, 'Area'),
                                              style: TextStyle(
                                                  color: Color(0xff707070),
                                                  fontSize: SizeConfig
                                                          .textMultiplier! *
                                                      2,
                                                  fontWeight:
                                                      FontWeight.normal),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                        ],
                                      ),
                                      items: itemsArea
                                          .map((item) =>
                                              DropdownMenuItem<String>(
                                                value: item,
                                                child: Text(
                                                  item,
                                                  style: TextStyle(
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.bold,
                                                    color: Color(0xff707070),
                                                  ),
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              ))
                                          .toList(),
                                      value: selectedArea,
                                      onChanged: (value) {
                                        setState(() {
                                          selectedArea = value as String;
                                        });

                                        print(selectedValue);
                                      },
                                      icon: RotatedBox(
                                        quarterTurns: lang == "ar" ? 3 : 1,
                                        child: Icon(
                                          Icons.arrow_forward_ios_sharp,
                                          size:
                                              SizeConfig.imageSizeMultiplier! *
                                                  3,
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
                                      scrollbarRadius:
                                          const Radius.circular(40),
                                      scrollbarThickness: 6,
                                      scrollbarAlwaysShow: true,
                                      //  offset: const Offset(-20, 0),
                                    ),
                                  ),
                                ),
                                SizedBox(
                                    width: SizeConfig.widthMultiplier! * 1.6),
                                Expanded(
                                  child: InkWell(
                                    child: Container(
                                      height: SizeConfig.heightMultiplier! * 7,
                                      margin: EdgeInsets.symmetric(
                                          horizontal:
                                              SizeConfig.widthMultiplier!),
                                      padding: EdgeInsets.only(
                                          left: SizeConfig.widthMultiplier! * 5,
                                          right:
                                              SizeConfig.widthMultiplier! * 5),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(12),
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
                                                getLang(context, 'Sector'),
                                                style: TextStyle(
                                                    color: Color(0xff707070),
                                                    fontSize: SizeConfig
                                                            .textMultiplier! *
                                                        2,
                                                    fontWeight:
                                                        FontWeight.normal),
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                          ],
                                        ),
                                        items: itemsSector
                                            .map((item) =>
                                                DropdownMenuItem<String>(
                                                  value: item,
                                                  child: Text(
                                                    item,
                                                    style: TextStyle(
                                                      fontSize: 14,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: Color(0xff707070),
                                                    ),
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                ))
                                            .toList(),
                                        value: selectedSector,
                                        onChanged: (value) {
                                          setState(() {
                                            selectedSector = value as String;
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
                                )
                              ]),

                          SizedBox(
                            height: SizeConfig.heightMultiplier! * 2.5,
                          ),
                          //==================contact1
                          Row(
                              mainAxisAlignment: MainAxisAlignment
                                  .start, //Center Row contents horizontally,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                    child: Container(
                                  padding: EdgeInsets.only(left: 0),
                                  //  color: Colors.red,
                                  //alignment: Alignment.centerLeft,
                                  child: Text(
                                    getLang(context, "Contact Person 1 :") +
                                        " 1 :",
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize:
                                            SizeConfig.textMultiplier! * 2.2,
                                        fontWeight: FontWeight.bold,
                                        fontFamily: 'Arial'),
                                  ),
                                ))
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
                                    height: SizeConfig.heightMultiplier! * 8,
                                    width: SizeConfig.widthMultiplier! * 90,
                                    padding: EdgeInsets.only(
                                        left: SizeConfig.widthMultiplier! * 3,
                                        right: SizeConfig.widthMultiplier! * 3),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      border: Border.all(
                                          color: Color(
                                              0xffD5D3D3), // set border color
                                          width: 1.5), // set border width
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(
                                              10.0)), // set rounded corner radius
                                    ),
                                    child: TextFormField(
                                      textAlignVertical:
                                          TextAlignVertical.center,
                                      //  controller: name1,
                                      style: TextStyle(
                                        color: Color(0xffC1C1C1),
                                        fontSize:
                                            SizeConfig.textMultiplier! * 2,
                                      ),
                                      decoration: InputDecoration(
                                        hintStyle: TextStyle(
                                            color: Color(0xffC1C1C1),
                                            fontSize:
                                                SizeConfig.textMultiplier! * 2,
                                            fontFamily: "Arial"),
                                        border: InputBorder.none,
                                        hintText: getLang(context, "Full Name"),
                                      ),
                                    ),
                                  ),
                                )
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
                                  child: Container(
                                    height: SizeConfig.heightMultiplier! * 8,
                                    width: SizeConfig.widthMultiplier! * 90,
                                    padding: EdgeInsets.only(
                                        left: SizeConfig.widthMultiplier! * 3,
                                        right: SizeConfig.widthMultiplier! * 3),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      border: Border.all(
                                          color: Color(
                                              0xffD5D3D3), // set border color
                                          width: 1.5), // set border width
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(
                                              10.0)), // set rounded corner radius
                                    ),
                                    child: TextFormField(
                                      textAlignVertical:
                                          TextAlignVertical.center,
                                      //  controller: name1,
                                      style: TextStyle(
                                        color: Color(0xffC1C1C1),
                                        fontSize:
                                            SizeConfig.textMultiplier! * 2,
                                      ),
                                      decoration: InputDecoration(
                                        hintStyle: TextStyle(
                                            color: Color(0xffC1C1C1),
                                            fontSize:
                                                SizeConfig.textMultiplier! * 2,
                                            fontFamily: "Arial"),
                                        border: InputBorder.none,
                                        hintText:
                                            getLang(context, "Jop tittle"),
                                      ),
                                    ),
                                  ),
                                )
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
                                  child: Container(
                                    height: SizeConfig.heightMultiplier! * 8,
                                    width: SizeConfig.widthMultiplier! * 90,
                                    padding: EdgeInsets.only(
                                        left: SizeConfig.widthMultiplier! * 3,
                                        right: SizeConfig.widthMultiplier! * 3),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      border: Border.all(
                                          color: Color(
                                              0xffD5D3D3), // set border color
                                          width: 1.5), // set border width
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(
                                              10.0)), // set rounded corner radius
                                    ),
                                    child: TextFormField(
                                      textAlignVertical:
                                          TextAlignVertical.center,
                                      //  controller: name1,
                                      style: TextStyle(
                                        color: Color(0xffC1C1C1),
                                        fontSize:
                                            SizeConfig.textMultiplier! * 2,
                                      ),
                                      decoration: InputDecoration(
                                        hintStyle: TextStyle(
                                            color: Color(0xffC1C1C1),
                                            fontSize:
                                                SizeConfig.textMultiplier! * 2,
                                            fontFamily: "Arial"),
                                        border: InputBorder.none,
                                        hintText:
                                            getLang(context, "Contact No."),
                                      ),
                                    ),
                                  ),
                                )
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
                                  child: Container(
                                    height: SizeConfig.heightMultiplier! * 8,
                                    width: SizeConfig.widthMultiplier! * 90,
                                    padding: EdgeInsets.only(
                                        left: SizeConfig.widthMultiplier! * 3,
                                        right: SizeConfig.widthMultiplier! * 3),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      border: Border.all(
                                          color: Color(
                                              0xffD5D3D3), // set border color
                                          width: 1.5), // set border width
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(
                                              10.0)), // set rounded corner radius
                                    ),
                                    child: TextFormField(
                                      textAlignVertical:
                                          TextAlignVertical.center,
                                      //  controller: name1,
                                      style: TextStyle(
                                        color: Color(0xffC1C1C1),
                                        fontSize:
                                            SizeConfig.textMultiplier! * 2,
                                      ),
                                      decoration: InputDecoration(
                                        hintStyle: TextStyle(
                                            color: Color(0xffC1C1C1),
                                            fontSize:
                                                SizeConfig.textMultiplier! * 2,
                                            fontFamily: "Arial"),
                                        border: InputBorder.none,
                                        hintText:
                                            getLang(context, "Email Address"),
                                      ),
                                    ),
                                  ),
                                )
                              ]),
                          SizedBox(
                            height: SizeConfig.heightMultiplier! * 2.5,
                          ),
                          Container(
                            margin: const EdgeInsets.only(left: 15, right: 15),
                            child: Divider(
                              thickness: 1,
                            ),
                          ),
                          SizedBox(
                            height: SizeConfig.heightMultiplier! * 2.5,
                          ),
                          //====================contact 2
                          Row(
                              mainAxisAlignment: MainAxisAlignment
                                  .start, //Center Row contents horizontally,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                    child: Container(
                                  padding: EdgeInsets.only(left: 0),
                                  //  color: Colors.red,
                                  //alignment: Alignment.centerLeft,
                                  child: Text(
                                    getLang(context, "Contact Person 1 :") +
                                        "  2 :",
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize:
                                            SizeConfig.textMultiplier! * 2.2,
                                        fontWeight: FontWeight.bold,
                                        fontFamily: 'Arial'),
                                  ),
                                ))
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
                                    height: SizeConfig.heightMultiplier! * 8,
                                    width: SizeConfig.widthMultiplier! * 90,
                                    padding: EdgeInsets.only(
                                        left: SizeConfig.widthMultiplier! * 3,
                                        right: SizeConfig.widthMultiplier! * 3),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      border: Border.all(
                                          color: Color(
                                              0xffD5D3D3), // set border color
                                          width: 1.5), // set border width
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(
                                              10.0)), // set rounded corner radius
                                    ),
                                    child: TextFormField(
                                      textAlignVertical:
                                          TextAlignVertical.center,
                                      //  controller: name1,
                                      style: TextStyle(
                                        color: Color(0xffC1C1C1),
                                        fontSize:
                                            SizeConfig.textMultiplier! * 2,
                                      ),
                                      decoration: InputDecoration(
                                        hintStyle: TextStyle(
                                            color: Color(0xffC1C1C1),
                                            fontSize:
                                                SizeConfig.textMultiplier! * 2,
                                            fontFamily: "Arial"),
                                        border: InputBorder.none,
                                        hintText: getLang(context, "Full Name"),
                                      ),
                                    ),
                                  ),
                                )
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
                                  child: Container(
                                    height: SizeConfig.heightMultiplier! * 8,
                                    width: SizeConfig.widthMultiplier! * 90,
                                    padding: EdgeInsets.only(
                                        left: SizeConfig.widthMultiplier! * 3,
                                        right: SizeConfig.widthMultiplier! * 3),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      border: Border.all(
                                          color: Color(
                                              0xffD5D3D3), // set border color
                                          width: 1.5), // set border width
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(
                                              10.0)), // set rounded corner radius
                                    ),
                                    child: TextFormField(
                                      textAlignVertical:
                                          TextAlignVertical.center,
                                      //  controller: name1,
                                      style: TextStyle(
                                        color: Color(0xffC1C1C1),
                                        fontSize:
                                            SizeConfig.textMultiplier! * 2,
                                      ),
                                      decoration: InputDecoration(
                                        hintStyle: TextStyle(
                                            color: Color(0xffC1C1C1),
                                            fontSize:
                                                SizeConfig.textMultiplier! * 2,
                                            fontFamily: "Arial"),
                                        border: InputBorder.none,
                                        hintText:
                                            getLang(context, "Jop tittle"),
                                      ),
                                    ),
                                  ),
                                )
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
                                  child: Container(
                                    height: SizeConfig.heightMultiplier! * 8,
                                    width: SizeConfig.widthMultiplier! * 90,
                                    padding: EdgeInsets.only(
                                        left: SizeConfig.widthMultiplier! * 3,
                                        right: SizeConfig.widthMultiplier! * 3),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      border: Border.all(
                                          color: Color(
                                              0xffD5D3D3), // set border color
                                          width: 1.5), // set border width
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(
                                              10.0)), // set rounded corner radius
                                    ),
                                    child: TextFormField(
                                      textAlignVertical:
                                          TextAlignVertical.center,
                                      //  controller: name1,
                                      style: TextStyle(
                                        color: Color(0xffC1C1C1),
                                        fontSize:
                                            SizeConfig.textMultiplier! * 2,
                                      ),
                                      decoration: InputDecoration(
                                        hintStyle: TextStyle(
                                            color: Color(0xffC1C1C1),
                                            fontSize:
                                                SizeConfig.textMultiplier! * 2,
                                            fontFamily: "Arial"),
                                        border: InputBorder.none,
                                        hintText:
                                            getLang(context, "Contact No."),
                                      ),
                                    ),
                                  ),
                                )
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
                                  child: Container(
                                    height: SizeConfig.heightMultiplier! * 8,
                                    width: SizeConfig.widthMultiplier! * 90,
                                    padding: EdgeInsets.only(
                                        left: SizeConfig.widthMultiplier! * 3,
                                        right: SizeConfig.widthMultiplier! * 3),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      border: Border.all(
                                          color: Color(
                                              0xffD5D3D3), // set border color
                                          width: 1.5), // set border width
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(
                                              10.0)), // set rounded corner radius
                                    ),
                                    child: TextFormField(
                                      textAlignVertical:
                                          TextAlignVertical.center,
                                      //  controller: name1,
                                      style: TextStyle(
                                        color: Color(0xffC1C1C1),
                                        fontSize:
                                            SizeConfig.textMultiplier! * 2,
                                      ),
                                      decoration: InputDecoration(
                                        hintStyle: TextStyle(
                                            color: Color(0xffC1C1C1),
                                            fontSize:
                                                SizeConfig.textMultiplier! * 2,
                                            fontFamily: "Arial"),
                                        border: InputBorder.none,
                                        hintText:
                                            getLang(context, "Email Address"),
                                      ),
                                    ),
                                  ),
                                )
                              ]),
                          SizedBox(
                            height: SizeConfig.heightMultiplier! * 2.5,
                          ),
                          Container(
                            margin: const EdgeInsets.only(left: 15, right: 15),
                            child: Divider(
                              thickness: 1,
                            ),
                          ),
                          //====== crops farmed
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
                                        padding: EdgeInsets.only(left: 0),
                                        //  color: Colors.red,
                                        // alignment: Alignment.centerLeft,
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
                                                    " ${crops.length} ${getLang(context, "Crops available")}",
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
                              source: lang == "ar" ? cropsAr : crops,
                              value: (i, v) => v,
                              label: (i, v) => v,
                            ),
                            choiceStyle: C2ChoiceStyle(
                              color: Colors.red,
                            ),
                          ),

                          SizedBox(
                            height: SizeConfig.heightMultiplier! * 2.5,
                          ),
                          SizedBox(
                            height: SizeConfig.heightMultiplier! * 2.5,
                          ),
                          //========  "Have you previously been a customer of MSE?",
                          Row(
                              mainAxisAlignment: MainAxisAlignment
                                  .start, //Center Row contents horizontally,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                    child: Container(
                                  padding: EdgeInsets.only(left: 0),
                                  //  color: Colors.red,
                                  //alignment: Alignment.centerLeft,
                                  child: Text(
                                    getLang(context,
                                        "Have you previously been a customer of MSE?"),
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize:
                                            SizeConfig.textMultiplier! * 2.2,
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
                                        height: SizeConfig.widthMultiplier! * 8,
                                        width: SizeConfig.widthMultiplier! * 40,
                                        //color: Colors.red,
                                        margin: EdgeInsets.all(2),
                                        padding:
                                            EdgeInsets.symmetric(horizontal: 4),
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
                                                  padding: EdgeInsets.symmetric(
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
                                                        alignment:
                                                            Alignment.center,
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
                                                            onChanged: (value) {
                                                              setState(() {
                                                                _yesNovalue = 1;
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
                                                        alignment: lang == 'ar'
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
                                                          getLang(
                                                              context, "Yes"),
                                                          style: TextStyle(
                                                              color:
                                                                  Colors.black,
                                                              fontSize: SizeConfig
                                                                      .textMultiplier! *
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
                                              width:
                                                  SizeConfig.widthMultiplier! *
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
//color: Colors.white,
                                                  margin: EdgeInsets.all(2),
                                                  padding: EdgeInsets.symmetric(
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
                                                          onChanged: (value) {
                                                            setState(() {
                                                              _yesNovalue = 2;
                                                            });
                                                          },
                                                        ),
                                                      ),
                                                      SizedBox(
                                                          width: SizeConfig
                                                                  .widthMultiplier! *
                                                              2),
                                                      Container(
                                                        alignment: lang == 'ar'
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
                                                          getLang(
                                                              context, "No"),
                                                          style: TextStyle(
                                                              color:
                                                                  Colors.black,
                                                              fontSize: SizeConfig
                                                                      .textMultiplier! *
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
                          //++++++++++++++++++  "What MSE service/products are  you intrest in ?"
                          Row(
                              mainAxisAlignment: MainAxisAlignment
                                  .start, //Center Row contents horizontally,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                    child: Container(
                                  padding: EdgeInsets.only(left: 0),
                                  //  color: Colors.red,
                                  // alignment: Alignment.centerLeft,
                                  child: Text(
                                    getLang(context,
                                        "What MSE service/products are  you intrest in ?"),
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize:
                                            SizeConfig.textMultiplier! * 2.2,
                                        fontWeight: FontWeight.bold,
                                        fontFamily: 'Arial'),
                                  ),
                                ))
                              ]),

                          SizedBox(
                            height: SizeConfig.heightMultiplier!,
                          ),
                          SizedBox(height: SizeConfig.heightMultiplier!),
                          ChipsChoice<String>.multiple(
                            choiceActiveStyle: C2ChoiceStyle(
                              borderColor: Colors.red,
                              labelStyle: TextStyle(color: Colors.red),
                              color: Colors.red,
                            ),
                            value: selectedProducts,
                            onChanged: (val) =>
                                setState(() => selectedProducts = val),
                            choiceItems: C2Choice.listFrom<String, String>(
                              source: lang == "ar" ? productsAr : products,
                              value: (i, v) => v,
                              label: (i, v) => v,
                            ),
                            choiceStyle: C2ChoiceStyle(
                              color: Colors.red,
                            ),
                          ),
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
                                  padding: EdgeInsets.only(left: 0),
                                  //  color: Colors.red,
                                  //alignment: Alignment.centerLeft,
                                  child: Text(
                                    getLang(context, "Enter your password :"),
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize:
                                            SizeConfig.textMultiplier! * 2.2,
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
                                      right: SizeConfig.widthMultiplier! * 2),
                                  height: SizeConfig.heightMultiplier! * 7,
                                  child: TextFormField(
                                      //controller: mobile,
                                      obscureText: !_passwordVisible,
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontSize:
                                              SizeConfig.textMultiplier! * 2.2,
                                          fontWeight: FontWeight.normal,
                                          fontFamily: 'Arial'),
                                      decoration: InputDecoration(
                                        suffixIcon: IconButton(
                                          //  padding: const EdgeInsets.only(bottom: 30),
                                          icon: Icon(
                                              _passwordVisible
                                                  ? Icons.visibility_outlined
                                                  : Icons
                                                      .visibility_off_outlined,
                                              color: const Color(0xff868686),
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
                                        hintText: getLang(context, 'Password'),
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
                                      left: SizeConfig.widthMultiplier! * 2,
                                      right: SizeConfig.widthMultiplier! * 2),
                                  height: SizeConfig.heightMultiplier! * 7,
                                  child: TextFormField(
                                      //controller: mobile,
                                      obscureText: !_passwordVisible1,
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontSize:
                                              SizeConfig.textMultiplier! * 2.2,
                                          fontWeight: FontWeight.normal,
                                          fontFamily: 'Arial'),
                                      decoration: InputDecoration(
                                        suffixIcon: IconButton(
                                          //  padding: const EdgeInsets.only(bottom: 30),
                                          icon: Icon(
                                              _passwordVisible1
                                                  ? Icons.visibility_outlined
                                                  : Icons
                                                      .visibility_off_outlined,
                                              color: const Color(0xff868686),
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
                                        hintText: getLang(context, 'Password'),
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
                                  padding: EdgeInsets.only(
                                      left: SizeConfig.widthMultiplier! * 2.5),
                                  //  color: Colors.red,
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    getLang(context,
                                        "Upload your profile image(Optional)"),
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize:
                                            SizeConfig.textMultiplier! * 2.2,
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
                                              ]))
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
                        ])))));
  }
}
