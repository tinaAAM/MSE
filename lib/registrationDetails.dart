import 'dart:io';

import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:mse/applocal.dart';
import 'package:mse/config.dart';
import 'package:mse/registerCon.dart';

class registrationDetails extends StatefulWidget {
  String selectedValue;
  String name1;
  String name2;
  String name3;
  String mobile;
  String address;
  registrationDetails(
      {Key? key,
      required this.selectedValue,
      required this.name1,
      required this.name2,
      required this.name3,
      required this.mobile,
      required this.address})
      : super(key: key);

  @override
  State<registrationDetails> createState() => _registrationDetailsState();
}

class _registrationDetailsState extends State<registrationDetails> {
  final _formKey = GlobalKey<FormState>();
  AutovalidateMode mode = AutovalidateMode.disabled;
  @override
  void initState() {
    super.initState();
    print(widget.selectedValue.contains("Farmer"));
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      autovalidateMode: mode,
      child: Scaffold(
        bottomSheet: InkWell(
          child: Row(
              mainAxisAlignment:
                  MainAxisAlignment.center, //Center Row contents horizontally,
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
          child: Column(
            mainAxisAlignment:
                MainAxisAlignment.start, //Center Column contents vertically,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              (widget.selectedValue.contains("Farmer"))
                  ? Farmer(
                      name1: widget.name1,
                      name2: widget.name2,
                      name3: widget.name3,
                      mobile: widget.mobile,
                      address: widget.address)
                  : (widget.selectedValue == "Union/Assoc"
                      ? Union(
                          name1: widget.name1,
                          name2: widget.name2,
                          name3: widget.name3,
                          mobile: widget.mobile,
                          address: widget.address)
                      : (widget.selectedValue == 'Corporate'
                          ? Corporate()
                          : (widget.selectedValue == 'NGO\'s'
                              ? NGO()
                              : (widget.selectedValue == 'Retailer'
                                  ? Retailer()
                                  : (widget.selectedValue == 'Government'
                                      ? Government()
                                      : Container())))))
            ],
          ),
        ),
      ),
    );
  }
}

class Government extends StatefulWidget {
  const Government({Key? key}) : super(key: key);

  @override
  State<Government> createState() => _GovernmentState();
}

class _GovernmentState extends State<Government> {
  var _yesNovalue = 1;
  bool isCheck1 = false;
  bool isCheck2 = false;
  bool isCheck3 = false;
  bool isCheck4 = false;
  var _yesNovalueMSE = 1;
  bool _passwordVisible = false;
  bool _passwordVisible1 = false;
  @override
  Widget build(BuildContext context) {
    return Container(
        padding: EdgeInsets.symmetric(
            horizontal: SizeConfig.widthMultiplier! * 4,
            vertical: SizeConfig.heightMultiplier! * 3),
        height: SizeConfig.heightMultiplier! * 220,
        width: SizeConfig.widthMultiplier! * 100,
        //color: Colors.red,
        child: Column(
            mainAxisAlignment:
                MainAxisAlignment.start, //Center Row contents horizontally,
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
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Entity Name",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                      height: SizeConfig.heightMultiplier! * 5,
                      child: TextField(
                          //controller: mobile,
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: SizeConfig.textMultiplier! * 2.2,
                              fontWeight: FontWeight.normal,
                              fontFamily: 'Arial'),
                          decoration: InputDecoration(
                            hintText: 'Entity Name',
                            hintStyle: TextStyle(
                                color: Color(0xffDfDfDf),
                                fontSize: SizeConfig.textMultiplier! * 2.2,
                                fontWeight: FontWeight.normal,
                                fontFamily: 'Arial'),
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Color(0xffDfDfDf)),
                            ),
                          )),
                    )),
                  ]),
              SizedBox(
                height: SizeConfig.heightMultiplier! * 2.5,
              ),
              //================HR Address
              Row(
                mainAxisAlignment:
                    MainAxisAlignment.start, //Center Row contents horizontally,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Container(
                      // padding: EdgeInsets.only(left: SizeConfig.widthMultiplier! * 3),
                      //  color: Colors.red,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "HR Address",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                      child: TextField(
                          // controller: mobile,
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: SizeConfig.textMultiplier! * 2.2,
                              fontWeight: FontWeight.normal,
                              fontFamily: 'Arial'),
                          decoration: InputDecoration(
                            hintText: 'Enter Address',
                            hintStyle: TextStyle(
                                color: Color(0xffDfDfDf),
                                fontSize: SizeConfig.textMultiplier! * 2.2,
                                fontWeight: FontWeight.normal,
                                fontFamily: 'Arial'),
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Color(0xffDfDfDf)),
                            ),
                          )),
                    )),
                  ]),
              SizedBox(
                height: SizeConfig.heightMultiplier! * 2.5,
              ),
              //================Branch Address
              Row(
                mainAxisAlignment:
                    MainAxisAlignment.start, //Center Row contents horizontally,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Container(
                      // padding: EdgeInsets.only(left: SizeConfig.widthMultiplier! * 3),
                      //  color: Colors.red,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Branch Address",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                      child: TextField(
                          // controller: mobile,
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: SizeConfig.textMultiplier! * 2.2,
                              fontWeight: FontWeight.normal,
                              fontFamily: 'Arial'),
                          decoration: InputDecoration(
                            hintText: 'Enter Address',
                            hintStyle: TextStyle(
                                color: Color(0xffDfDfDf),
                                fontSize: SizeConfig.textMultiplier! * 2.2,
                                fontWeight: FontWeight.normal,
                                fontFamily: 'Arial'),
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Color(0xffDfDfDf)),
                            ),
                          )),
                    )),
                  ]),
              SizedBox(
                height: SizeConfig.heightMultiplier! * 2.5,
              ),
              //========================contact1
              Row(
                  mainAxisAlignment: MainAxisAlignment
                      .start, //Center Row contents horizontally,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                        child: Container(
                      padding: EdgeInsets.only(left: 0),
                      //  color: Colors.red,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Contact Person 1 :",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                              color: Color(0xffD5D3D3), // set border color
                              width: 1.5), // set border width
                          borderRadius: const BorderRadius.all(Radius.circular(
                              10.0)), // set rounded corner radius
                        ),
                        child: TextField(
                          textAlignVertical: TextAlignVertical.center,
                          //  controller: name1,
                          style: TextStyle(
                            color: Color(0xffC1C1C1),
                            fontSize: SizeConfig.textMultiplier! * 2,
                          ),
                          decoration: InputDecoration(
                            hintStyle: TextStyle(
                                color: Color(0xffC1C1C1),
                                fontSize: SizeConfig.textMultiplier! * 2,
                                fontFamily: "Arial"),
                            border: InputBorder.none,
                            hintText: "Full Name",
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
                              color: Color(0xffD5D3D3), // set border color
                              width: 1.5), // set border width
                          borderRadius: const BorderRadius.all(Radius.circular(
                              10.0)), // set rounded corner radius
                        ),
                        child: TextField(
                          textAlignVertical: TextAlignVertical.center,
                          //  controller: name1,
                          style: TextStyle(
                            color: Color(0xffC1C1C1),
                            fontSize: SizeConfig.textMultiplier! * 2,
                          ),
                          decoration: InputDecoration(
                            hintStyle: TextStyle(
                                color: Color(0xffC1C1C1),
                                fontSize: SizeConfig.textMultiplier! * 2,
                                fontFamily: "Arial"),
                            border: InputBorder.none,
                            hintText: "Jop tittle",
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
                              color: Color(0xffD5D3D3), // set border color
                              width: 1.5), // set border width
                          borderRadius: const BorderRadius.all(Radius.circular(
                              10.0)), // set rounded corner radius
                        ),
                        child: TextField(
                          textAlignVertical: TextAlignVertical.center,
                          //  controller: name1,
                          style: TextStyle(
                            color: Color(0xffC1C1C1),
                            fontSize: SizeConfig.textMultiplier! * 2,
                          ),
                          decoration: InputDecoration(
                            hintStyle: TextStyle(
                                color: Color(0xffC1C1C1),
                                fontSize: SizeConfig.textMultiplier! * 2,
                                fontFamily: "Arial"),
                            border: InputBorder.none,
                            hintText: "Contact No.",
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
                              color: Color(0xffD5D3D3), // set border color
                              width: 1.5), // set border width
                          borderRadius: const BorderRadius.all(Radius.circular(
                              10.0)), // set rounded corner radius
                        ),
                        child: TextField(
                          textAlignVertical: TextAlignVertical.center,
                          //  controller: name1,
                          style: TextStyle(
                            color: Color(0xffC1C1C1),
                            fontSize: SizeConfig.textMultiplier! * 2,
                          ),
                          decoration: InputDecoration(
                            hintStyle: TextStyle(
                                color: Color(0xffC1C1C1),
                                fontSize: SizeConfig.textMultiplier! * 2,
                                fontFamily: "Arial"),
                            border: InputBorder.none,
                            hintText: "Email Address",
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
              //==============contact 2
              Row(
                  mainAxisAlignment: MainAxisAlignment
                      .start, //Center Row contents horizontally,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                        child: Container(
                      padding: EdgeInsets.only(left: 0),
                      //  color: Colors.red,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Contact Person 2 :",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                              color: Color(0xffD5D3D3), // set border color
                              width: 1.5), // set border width
                          borderRadius: const BorderRadius.all(Radius.circular(
                              10.0)), // set rounded corner radius
                        ),
                        child: TextField(
                          textAlignVertical: TextAlignVertical.center,
                          //  controller: name1,
                          style: TextStyle(
                            color: Color(0xffC1C1C1),
                            fontSize: SizeConfig.textMultiplier! * 2,
                          ),
                          decoration: InputDecoration(
                            hintStyle: TextStyle(
                                color: Color(0xffC1C1C1),
                                fontSize: SizeConfig.textMultiplier! * 2,
                                fontFamily: "Arial"),
                            border: InputBorder.none,
                            hintText: "Full Name",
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
                              color: Color(0xffD5D3D3), // set border color
                              width: 1.5), // set border width
                          borderRadius: const BorderRadius.all(Radius.circular(
                              10.0)), // set rounded corner radius
                        ),
                        child: TextField(
                          textAlignVertical: TextAlignVertical.center,
                          //  controller: name1,
                          style: TextStyle(
                            color: Color(0xffC1C1C1),
                            fontSize: SizeConfig.textMultiplier! * 2,
                          ),
                          decoration: InputDecoration(
                            hintStyle: TextStyle(
                                color: Color(0xffC1C1C1),
                                fontSize: SizeConfig.textMultiplier! * 2,
                                fontFamily: "Arial"),
                            border: InputBorder.none,
                            hintText: "Jop tittle",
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
                              color: Color(0xffD5D3D3), // set border color
                              width: 1.5), // set border width
                          borderRadius: const BorderRadius.all(Radius.circular(
                              10.0)), // set rounded corner radius
                        ),
                        child: TextField(
                          textAlignVertical: TextAlignVertical.center,
                          //  controller: name1,
                          style: TextStyle(
                            color: Color(0xffC1C1C1),
                            fontSize: SizeConfig.textMultiplier! * 2,
                          ),
                          decoration: InputDecoration(
                            hintStyle: TextStyle(
                                color: Color(0xffC1C1C1),
                                fontSize: SizeConfig.textMultiplier! * 2,
                                fontFamily: "Arial"),
                            border: InputBorder.none,
                            hintText: "Contact No.",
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
                              color: Color(0xffD5D3D3), // set border color
                              width: 1.5), // set border width
                          borderRadius: const BorderRadius.all(Radius.circular(
                              10.0)), // set rounded corner radius
                        ),
                        child: TextField(
                          textAlignVertical: TextAlignVertical.center,
                          //  controller: name1,
                          style: TextStyle(
                            color: Color(0xffC1C1C1),
                            fontSize: SizeConfig.textMultiplier! * 2,
                          ),
                          decoration: InputDecoration(
                            hintStyle: TextStyle(
                                color: Color(0xffC1C1C1),
                                fontSize: SizeConfig.textMultiplier! * 2,
                                fontFamily: "Arial"),
                            border: InputBorder.none,
                            hintText: "Email Address",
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
              //====================="Do you work with farmers unions?"
              Row(
                  mainAxisAlignment: MainAxisAlignment
                      .start, //Center Row contents horizontally,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                        child: Container(
                      padding: EdgeInsets.only(left: 0),
                      //  color: Colors.red,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Do you work with farmers unions?",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                            padding: EdgeInsets.symmetric(horizontal: 4),
                            alignment: Alignment.center,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment
                                  .start, //Center Row contents horizontally,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                InkWell(
                                    child: Container(
                                      width: SizeConfig.widthMultiplier! * 40,
                                      height: SizeConfig.heightMultiplier! * 8,
                                      //  color: Colors.white,
                                      margin: EdgeInsets.all(2),
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 4),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment
                                            .start, //Center Row contents horizontally,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Align(
                                            alignment: Alignment.center,
                                            child: Container(
                                              width:
                                                  SizeConfig.widthMultiplier! *
                                                      3,
                                              height:
                                                  SizeConfig.heightMultiplier! *
                                                      5,
                                              child: Radio(
                                                value: 1,
                                                groupValue: _yesNovalue,
                                                activeColor: Colors.red,
                                                onChanged: (value) {
                                                  setState(() {
                                                    _yesNovalue = 1;
                                                  });
                                                },
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                              width:
                                                  SizeConfig.widthMultiplier! *
                                                      2),
                                          Container(
                                            alignment: Alignment.centerLeft,
                                            width: SizeConfig.widthMultiplier! *
                                                20,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    5,
                                            child: Text(
                                              "Yes",
                                              style: TextStyle(
                                                  color: Colors.black,
                                                  fontSize: SizeConfig
                                                          .textMultiplier! *
                                                      2,
                                                  fontWeight: FontWeight.normal,
                                                  fontFamily: 'Arial'),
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
                                  width: SizeConfig.widthMultiplier! * 2.5,
                                ),
                                InkWell(
                                    child: Container(
                                      width: SizeConfig.widthMultiplier! * 40,
                                      height: SizeConfig.heightMultiplier! * 8,
//color: Colors.white,
                                      margin: EdgeInsets.all(2),
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 4),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment
                                            .start, //Center Row contents horizontally,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Container(
                                            width:
                                                SizeConfig.widthMultiplier! * 3,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    5,
                                            child: Radio(
                                              activeColor: Colors.red,
                                              value: 2,
                                              groupValue: _yesNovalue,
                                              onChanged: (value) {
                                                setState(() {
                                                  _yesNovalue = 2;
                                                });
                                              },
                                            ),
                                          ),
                                          SizedBox(
                                              width:
                                                  SizeConfig.widthMultiplier! *
                                                      2),
                                          Container(
                                            alignment: Alignment.centerLeft,
                                            width: SizeConfig.widthMultiplier! *
                                                20,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    5,
                                            child: Text(
                                              "No",
                                              style: TextStyle(
                                                  color: Colors.black,
                                                  fontSize: SizeConfig
                                                          .textMultiplier! *
                                                      2,
                                                  fontWeight: FontWeight.normal,
                                                  fontFamily: 'Arial'),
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
              //==========================  "What MSE service/products are  you intrest in ?"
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
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "What MSE service/products are  you intrest in ?",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                        //color: Colors.amber,
                        height: SizeConfig.heightMultiplier! * 8,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment
                              .start, //Center Row contents horizontally,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            InkWell(
                              child: Container(
                                  width: SizeConfig.widthMultiplier! * 40,
                                  height: SizeConfig.heightMultiplier! * 8,
                                  //  color: Colors.red,
                                  margin: EdgeInsets.all(2),
                                  padding: EdgeInsets.symmetric(horizontal: 4),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment
                                        .start, //Center Row contents horizontally,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Container(
                                        height:
                                            SizeConfig.heightMultiplier! * 5,
                                        width: SizeConfig.widthMultiplier! * 9,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            border: Border.all(
                                              color: Color(0xff707070),
                                            ),
                                            color: Colors.white),
                                        child: isCheck1
                                            ? Center(
                                                child: Icon(Icons.check),
                                              )
                                            : Center(),
                                      ),
                                      SizedBox(
                                          width: SizeConfig.widthMultiplier! *
                                              1.2),
                                      Text(
                                        "Choice 1",
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    2.2,
                                            fontWeight: FontWeight.normal,
                                            fontFamily: 'Arial'),
                                      ),
                                    ],
                                  )),
                              onTap: () {
                                setState(() {
                                  isCheck1 = !isCheck1;
                                });
                              },
                            ),
                            SizedBox(
                              width: SizeConfig.widthMultiplier! * 2.5,
                            ),
                            InkWell(
                              child: Container(
                                  width: SizeConfig.widthMultiplier! * 40,
                                  height: SizeConfig.heightMultiplier! * 8,
                                  //  color: Colors.red,
                                  margin: EdgeInsets.all(2),
                                  padding: EdgeInsets.symmetric(horizontal: 4),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment
                                        .start, //Center Row contents horizontally,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Container(
                                        height:
                                            SizeConfig.heightMultiplier! * 5,
                                        width: SizeConfig.widthMultiplier! * 9,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            border: Border.all(
                                              color: Color(0xff707070),
                                            ),
                                            color: Colors.white),
                                        child: isCheck2
                                            ? Center(
                                                child: Icon(Icons.check),
                                              )
                                            : Center(),
                                      ),
                                      SizedBox(
                                          width: SizeConfig.widthMultiplier! *
                                              1.2),
                                      Text(
                                        "Choice 2",
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    2.2,
                                            fontWeight: FontWeight.normal,
                                            fontFamily: 'Arial'),
                                      ),
                                    ],
                                  )),
                              onTap: () {
                                setState(() {
                                  isCheck2 = !isCheck2;
                                });
                              },
                            ),
                          ],
                        ),
                      ),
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
                        height: SizeConfig.heightMultiplier! * 8,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment
                              .start, //Center Row contents horizontally,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            InkWell(
                              child: Container(
                                  width: SizeConfig.widthMultiplier! * 40,
                                  height: SizeConfig.heightMultiplier! * 8,
                                  //  color: Colors.red,
                                  margin: EdgeInsets.all(2),
                                  padding: EdgeInsets.symmetric(horizontal: 4),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment
                                        .start, //Center Row contents horizontally,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Container(
                                        height:
                                            SizeConfig.heightMultiplier! * 5,
                                        width: SizeConfig.widthMultiplier! * 9,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            border: Border.all(
                                              color: Color(0xff707070),
                                            ),
                                            color: Colors.white),
                                        child: isCheck3
                                            ? Center(
                                                child: Icon(Icons.check),
                                              )
                                            : Center(),
                                      ),
                                      SizedBox(
                                          width: SizeConfig.widthMultiplier! *
                                              1.2),
                                      Text(
                                        "Choice 3",
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    2.2,
                                            fontWeight: FontWeight.normal,
                                            fontFamily: 'Arial'),
                                      ),
                                    ],
                                  )),
                              onTap: () {
                                setState(() {
                                  isCheck3 = !isCheck3;
                                });
                              },
                            ),
                            SizedBox(
                              width: SizeConfig.widthMultiplier! * 2.5,
                            ),
                            InkWell(
                              child: Container(
                                  width: SizeConfig.widthMultiplier! * 40,
                                  height: SizeConfig.heightMultiplier! * 8,
                                  //  color: Colors.red,
                                  margin: EdgeInsets.all(2),
                                  padding: EdgeInsets.symmetric(horizontal: 4),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment
                                        .start, //Center Row contents horizontally,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Container(
                                        height:
                                            SizeConfig.heightMultiplier! * 5,
                                        width: SizeConfig.widthMultiplier! * 9,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            border: Border.all(
                                              color: Color(0xff707070),
                                            ),
                                            color: Colors.white),
                                        child: isCheck4
                                            ? Center(
                                                child: Icon(Icons.check),
                                              )
                                            : Center(),
                                      ),
                                      SizedBox(
                                          width: SizeConfig.widthMultiplier! *
                                              1.2),
                                      Text(
                                        "Choice 4",
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    2.2,
                                            fontWeight: FontWeight.normal,
                                            fontFamily: 'Arial'),
                                      ),
                                    ],
                                  )),
                              onTap: () {
                                setState(() {
                                  isCheck4 = !isCheck4;
                                });
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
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
                      padding: EdgeInsets.only(left: 0),
                      //  color: Colors.red,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Enter your password :",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                      child: TextField(
                          //controller: mobile,
                          obscureText: !_passwordVisible,
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: SizeConfig.textMultiplier! * 2.2,
                              fontWeight: FontWeight.normal,
                              fontFamily: 'Arial'),
                          decoration: InputDecoration(
                            suffixIcon: IconButton(
                              //  padding: const EdgeInsets.only(bottom: 30),
                              icon: Icon(
                                  _passwordVisible
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined,
                                  color: const Color(0xff868686),
                                  size: SizeConfig.imageSizeMultiplier! * 5),
                              onPressed: () {
                                setState(() {
                                  _passwordVisible = !_passwordVisible;
                                });
                              },
                            ),
                            hintText: 'Password',
                            hintStyle: TextStyle(
                                color: Color(0xffDfDfDf),
                                fontSize: SizeConfig.textMultiplier! * 2.2,
                                fontWeight: FontWeight.normal,
                                fontFamily: 'Arial'),
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Color(0xffDfDfDf)),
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
                      child: TextField(
                          //controller: mobile,
                          obscureText: !_passwordVisible1,
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: SizeConfig.textMultiplier! * 2.2,
                              fontWeight: FontWeight.normal,
                              fontFamily: 'Arial'),
                          decoration: InputDecoration(
                            suffixIcon: IconButton(
                              //  padding: const EdgeInsets.only(bottom: 30),
                              icon: Icon(
                                  _passwordVisible1
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined,
                                  color: const Color(0xff868686),
                                  size: SizeConfig.imageSizeMultiplier! * 5),
                              onPressed: () {
                                setState(() {
                                  _passwordVisible1 = !_passwordVisible1;
                                });
                              },
                            ),
                            hintText: 'Password',
                            hintStyle: TextStyle(
                                color: Color(0xffDfDfDf),
                                fontSize: SizeConfig.textMultiplier! * 2.2,
                                fontWeight: FontWeight.normal,
                                fontFamily: 'Arial'),
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Color(0xffDfDfDf)),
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
                        "Upload your profile image(Optional)",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                  children: [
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
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            // cameraOn
                            //  ? Demo()
                            //  :
                            Center(
                                child: IconButton(
                              icon: Icon(Icons.camera_alt_outlined,
                                  color: Colors.red,
                                  size: SizeConfig.imageSizeMultiplier! * 8),
                              onPressed: () async {
                                setState(() {
                                  // cameraOn = true;
                                });
                              },
                            ))
                          ]),
                    ),
                    SizedBox(width: SizeConfig.widthMultiplier! * 1.5),
                    Container(
                        height: SizeConfig.heightMultiplier! * 15,
                        width: SizeConfig.widthMultiplier! * 30,
                        decoration: BoxDecoration(
                          color: Colors.red[100],
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Column(
                            mainAxisAlignment: MainAxisAlignment
                                .center, //Center Row contents horizontally,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Center(
                                  child: IconButton(
                                icon: Icon(Icons.add_box,
                                    color: Colors.red,
                                    size: SizeConfig.imageSizeMultiplier! * 6),
                                onPressed: () {},
                              ))
                            ]))
                  ]),
            ]));
  }
}

class Retailer extends StatefulWidget {
  const Retailer({Key? key}) : super(key: key);

  @override
  State<Retailer> createState() => _RetailerState();
}

class _RetailerState extends State<Retailer> {
  var _yesNovalue = 1;
  var _yesNovalueStock = 1;
  bool isCheck1 = false;
  bool isCheck2 = false;
  bool isCheck3 = false;
  bool isCheck4 = false;
  bool _passwordVisible = false;
  bool _passwordVisible1 = false;
  String? selectedLocation;
  List<String> itemsLocation = [
    'Manshia',
    'Bri',
  ];

  int charLength = 0;
  _onChanged(String value) {
    setState(() {
      charLength = value.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        padding: EdgeInsets.symmetric(
            horizontal: SizeConfig.widthMultiplier! * 4,
            vertical: SizeConfig.heightMultiplier! * 3),
        height: SizeConfig.heightMultiplier! * 288,
        width: SizeConfig.widthMultiplier! * 100,
        //color: Colors.red,
        child: Column(
            mainAxisAlignment:
                MainAxisAlignment.start, //Center Row contents horizontally,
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
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Store Name",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                      height: SizeConfig.heightMultiplier! * 5,
                      child: TextField(
                          //controller: mobile,
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: SizeConfig.textMultiplier! * 2.2,
                              fontWeight: FontWeight.normal,
                              fontFamily: 'Arial'),
                          decoration: InputDecoration(
                            hintText: 'Store Name',
                            hintStyle: TextStyle(
                                color: Color(0xffDfDfDf),
                                fontSize: SizeConfig.textMultiplier! * 2.2,
                                fontWeight: FontWeight.normal,
                                fontFamily: 'Arial'),
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Color(0xffDfDfDf)),
                            ),
                          )),
                    )),
                  ]),
              SizedBox(
                height: SizeConfig.heightMultiplier! * 2.5,
              ),
              //================registration number
              Row(
                mainAxisAlignment:
                    MainAxisAlignment.start, //Center Row contents horizontally,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Container(
                      // padding: EdgeInsets.only(left: SizeConfig.widthMultiplier! * 3),
                      //  color: Colors.red,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Registration No.",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                      child: TextField(
                          // controller: mobile,
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: SizeConfig.textMultiplier! * 2.2,
                              fontWeight: FontWeight.normal,
                              fontFamily: 'Arial'),
                          decoration: InputDecoration(
                            hintText: 'Reg. No.',
                            hintStyle: TextStyle(
                                color: Color(0xffDfDfDf),
                                fontSize: SizeConfig.textMultiplier! * 2.2,
                                fontWeight: FontWeight.normal,
                                fontFamily: 'Arial'),
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Color(0xffDfDfDf)),
                            ),
                          )),
                    )),
                  ]),
              //======================location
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
                      margin: EdgeInsets.symmetric(horizontal: 0),
                      //  color: Colors.red,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Stor Location / Address",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                        height: SizeConfig.heightMultiplier! * 8,
                        margin: EdgeInsets.symmetric(
                            horizontal: SizeConfig.widthMultiplier!),
                        padding: EdgeInsets.only(
                            left: SizeConfig.widthMultiplier! * 5,
                            right: SizeConfig.widthMultiplier! * 5),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: Color(0xffc1c1c1),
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
                                  'Location',
                                  style: TextStyle(
                                      color: Color(0xffc1c1c1),
                                      fontSize: SizeConfig.textMultiplier! * 2,
                                      fontWeight: FontWeight.normal),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                          items: itemsLocation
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
                          value: selectedLocation,
                          onChanged: (value) {
                            setState(() {
                              selectedLocation = value as String;
                            });

                            print(selectedLocation);
                          },
                          icon: RotatedBox(
                            quarterTurns: 1,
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
                    ),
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
                              color: Color(0xffD5D3D3), // set border color
                              width: 1.5), // set border width
                          borderRadius: const BorderRadius.all(Radius.circular(
                              10.0)), // set rounded corner radius
                        ),
                        child: TextField(
                          textAlignVertical: TextAlignVertical.center,
                          //  controller: name1,
                          style: TextStyle(
                            color: Color(0xffC1C1C1),
                            fontSize: SizeConfig.textMultiplier! * 2,
                          ),
                          decoration: InputDecoration(
                            hintStyle: TextStyle(
                                color: Color(0xffC1C1C1),
                                fontSize: SizeConfig.textMultiplier! * 2,
                                fontFamily: "Arial"),
                            border: InputBorder.none,
                            hintText: "Address",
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
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Stor's Owner Contact Information :",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                              color: Color(0xffD5D3D3), // set border color
                              width: 1.5), // set border width
                          borderRadius: const BorderRadius.all(Radius.circular(
                              10.0)), // set rounded corner radius
                        ),
                        child: TextField(
                          textAlignVertical: TextAlignVertical.center,
                          //  controller: name1,
                          style: TextStyle(
                            color: Color(0xffC1C1C1),
                            fontSize: SizeConfig.textMultiplier! * 2,
                          ),
                          decoration: InputDecoration(
                            hintStyle: TextStyle(
                                color: Color(0xffC1C1C1),
                                fontSize: SizeConfig.textMultiplier! * 2,
                                fontFamily: "Arial"),
                            border: InputBorder.none,
                            hintText: "Owner Name",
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
                              color: Color(0xffD5D3D3), // set border color
                              width: 1.5), // set border width
                          borderRadius: const BorderRadius.all(Radius.circular(
                              10.0)), // set rounded corner radius
                        ),
                        child: TextField(
                          textAlignVertical: TextAlignVertical.center,
                          //  controller: name1,
                          style: TextStyle(
                            color: Color(0xffC1C1C1),
                            fontSize: SizeConfig.textMultiplier! * 2,
                          ),
                          decoration: InputDecoration(
                            hintStyle: TextStyle(
                                color: Color(0xffC1C1C1),
                                fontSize: SizeConfig.textMultiplier! * 2,
                                fontFamily: "Arial"),
                            border: InputBorder.none,
                            hintText: "Contact No.",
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
                              color: Color(0xffD5D3D3), // set border color
                              width: 1.5), // set border width
                          borderRadius: const BorderRadius.all(Radius.circular(
                              10.0)), // set rounded corner radius
                        ),
                        child: TextField(
                          textAlignVertical: TextAlignVertical.center,
                          //  controller: name1,
                          style: TextStyle(
                            color: Color(0xffC1C1C1),
                            fontSize: SizeConfig.textMultiplier! * 2,
                          ),
                          decoration: InputDecoration(
                            hintStyle: TextStyle(
                                color: Color(0xffC1C1C1),
                                fontSize: SizeConfig.textMultiplier! * 2,
                                fontFamily: "Arial"),
                            border: InputBorder.none,
                            hintText: "Email Address",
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
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Contact Person 2 :",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                              color: Color(0xffD5D3D3), // set border color
                              width: 1.5), // set border width
                          borderRadius: const BorderRadius.all(Radius.circular(
                              10.0)), // set rounded corner radius
                        ),
                        child: TextField(
                          textAlignVertical: TextAlignVertical.center,
                          //  controller: name1,
                          style: TextStyle(
                            color: Color(0xffC1C1C1),
                            fontSize: SizeConfig.textMultiplier! * 2,
                          ),
                          decoration: InputDecoration(
                            hintStyle: TextStyle(
                                color: Color(0xffC1C1C1),
                                fontSize: SizeConfig.textMultiplier! * 2,
                                fontFamily: "Arial"),
                            border: InputBorder.none,
                            hintText: "Full Name",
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
                              color: Color(0xffD5D3D3), // set border color
                              width: 1.5), // set border width
                          borderRadius: const BorderRadius.all(Radius.circular(
                              10.0)), // set rounded corner radius
                        ),
                        child: TextField(
                          textAlignVertical: TextAlignVertical.center,
                          //  controller: name1,
                          style: TextStyle(
                            color: Color(0xffC1C1C1),
                            fontSize: SizeConfig.textMultiplier! * 2,
                          ),
                          decoration: InputDecoration(
                            hintStyle: TextStyle(
                                color: Color(0xffC1C1C1),
                                fontSize: SizeConfig.textMultiplier! * 2,
                                fontFamily: "Arial"),
                            border: InputBorder.none,
                            hintText: "Jop tittle",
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
                              color: Color(0xffD5D3D3), // set border color
                              width: 1.5), // set border width
                          borderRadius: const BorderRadius.all(Radius.circular(
                              10.0)), // set rounded corner radius
                        ),
                        child: TextField(
                          textAlignVertical: TextAlignVertical.center,
                          //  controller: name1,
                          style: TextStyle(
                            color: Color(0xffC1C1C1),
                            fontSize: SizeConfig.textMultiplier! * 2,
                          ),
                          decoration: InputDecoration(
                            hintStyle: TextStyle(
                                color: Color(0xffC1C1C1),
                                fontSize: SizeConfig.textMultiplier! * 2,
                                fontFamily: "Arial"),
                            border: InputBorder.none,
                            hintText: "Contact No.",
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
                              color: Color(0xffD5D3D3), // set border color
                              width: 1.5), // set border width
                          borderRadius: const BorderRadius.all(Radius.circular(
                              10.0)), // set rounded corner radius
                        ),
                        child: TextField(
                          textAlignVertical: TextAlignVertical.center,
                          //  controller: name1,
                          style: TextStyle(
                            color: Color(0xffC1C1C1),
                            fontSize: SizeConfig.textMultiplier! * 2,
                          ),
                          decoration: InputDecoration(
                            hintStyle: TextStyle(
                                color: Color(0xffC1C1C1),
                                fontSize: SizeConfig.textMultiplier! * 2,
                                fontFamily: "Arial"),
                            border: InputBorder.none,
                            hintText: "Email Address",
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
              //====================== "What  products or services do you provide"
              Row(
                mainAxisAlignment:
                    MainAxisAlignment.start, //Center Row contents horizontally,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.only(left: 0),
                      //  color: Colors.red,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "What  products or services do you provide?",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Arial'),
                      ),
                    ),
                  ),
                ],
              ),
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
                              right: SizeConfig.widthMultiplier! * 2.5,
                            ),
                            padding: EdgeInsets.only(
                                bottom: SizeConfig.heightMultiplier! * 2.5,
                                left: SizeConfig.widthMultiplier! * 5,
                                right: SizeConfig.widthMultiplier! * 5),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(
                                color: Color(0xffe2e2e2),
                              ),
                            ),
                            child: TextFormField(
                                maxLength: 400,
                                onChanged: _onChanged,
                                decoration: new InputDecoration(
                                  counterText: '${charLength}/400',
                                  border: InputBorder.none,
                                  hintText: "Your goals/objectives",
                                  hintStyle: TextStyle(
                                      color: Color(0xffE2e2e2),
                                      fontSize: SizeConfig.textMultiplier! * 2,
                                      fontWeight: FontWeight.normal),
                                ),
                                keyboardType: TextInputType.multiline,
                                maxLines: 4)))
                  ]),
              SizedBox(
                height: SizeConfig.heightMultiplier! * 2.5,
              ),
              //========  "Are you stocking any competitor products currently?",
              Row(
                  mainAxisAlignment: MainAxisAlignment
                      .start, //Center Row contents horizontally,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                        child: Container(
                      padding: EdgeInsets.only(left: 0),
                      //  color: Colors.red,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Are you stocking any competitor products currently?",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                            padding: EdgeInsets.symmetric(horizontal: 4),
                            alignment: Alignment.center,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment
                                  .start, //Center Row contents horizontally,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                InkWell(
                                    child: Container(
                                      width: SizeConfig.widthMultiplier! * 40,
                                      height: SizeConfig.heightMultiplier! * 8,
                                      //  color: Colors.white,
                                      margin: EdgeInsets.all(2),
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 4),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment
                                            .start, //Center Row contents horizontally,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Align(
                                            alignment: Alignment.center,
                                            child: Container(
                                              width:
                                                  SizeConfig.widthMultiplier! *
                                                      3,
                                              height:
                                                  SizeConfig.heightMultiplier! *
                                                      5,
                                              child: Radio(
                                                value: 1,
                                                groupValue: _yesNovalueStock,
                                                activeColor: Colors.red,
                                                onChanged: (value) {
                                                  setState(() {
                                                    _yesNovalueStock = 1;
                                                  });
                                                },
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                              width:
                                                  SizeConfig.widthMultiplier! *
                                                      2),
                                          Container(
                                            alignment: Alignment.centerLeft,
                                            width: SizeConfig.widthMultiplier! *
                                                20,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    5,
                                            child: Text(
                                              "Yes",
                                              style: TextStyle(
                                                  color: Colors.black,
                                                  fontSize: SizeConfig
                                                          .textMultiplier! *
                                                      2,
                                                  fontWeight: FontWeight.normal,
                                                  fontFamily: 'Arial'),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    onTap: () {
                                      setState(() {
                                        _yesNovalueStock = 1;
                                      });
                                    }),
                                SizedBox(
                                  width: SizeConfig.widthMultiplier! * 2.5,
                                ),
                                InkWell(
                                    child: Container(
                                      width: SizeConfig.widthMultiplier! * 40,
                                      height: SizeConfig.heightMultiplier! * 8,
//color: Colors.white,
                                      margin: EdgeInsets.all(2),
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 4),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment
                                            .start, //Center Row contents horizontally,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Container(
                                            width:
                                                SizeConfig.widthMultiplier! * 3,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    5,
                                            child: Radio(
                                              activeColor: Colors.red,
                                              value: 2,
                                              groupValue: _yesNovalueStock,
                                              onChanged: (value) {
                                                setState(() {
                                                  _yesNovalueStock = 2;
                                                });
                                              },
                                            ),
                                          ),
                                          SizedBox(
                                              width:
                                                  SizeConfig.widthMultiplier! *
                                                      2),
                                          Container(
                                            alignment: Alignment.centerLeft,
                                            width: SizeConfig.widthMultiplier! *
                                                20,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    5,
                                            child: Text(
                                              "No",
                                              style: TextStyle(
                                                  color: Colors.black,
                                                  fontSize: SizeConfig
                                                          .textMultiplier! *
                                                      2,
                                                  fontWeight: FontWeight.normal,
                                                  fontFamily: 'Arial'),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    onTap: () {
                                      setState(() {
                                        _yesNovalueStock = 2;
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
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "What MSE service/products are  you intrest in ?",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                        //color: Colors.amber,
                        height: SizeConfig.heightMultiplier! * 8,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment
                              .start, //Center Row contents horizontally,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            InkWell(
                              child: Container(
                                  width: SizeConfig.widthMultiplier! * 40,
                                  height: SizeConfig.heightMultiplier! * 8,
                                  //  color: Colors.red,
                                  margin: EdgeInsets.all(2),
                                  padding: EdgeInsets.symmetric(horizontal: 4),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment
                                        .start, //Center Row contents horizontally,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Container(
                                        height:
                                            SizeConfig.heightMultiplier! * 5,
                                        width: SizeConfig.widthMultiplier! * 9,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            border: Border.all(
                                              color: Color(0xff707070),
                                            ),
                                            color: Colors.white),
                                        child: isCheck1
                                            ? Center(
                                                child: Icon(Icons.check),
                                              )
                                            : Center(),
                                      ),
                                      SizedBox(
                                          width: SizeConfig.widthMultiplier! *
                                              1.2),
                                      Text(
                                        "Choice 1",
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    2.2,
                                            fontWeight: FontWeight.normal,
                                            fontFamily: 'Arial'),
                                      ),
                                    ],
                                  )),
                              onTap: () {
                                setState(() {
                                  isCheck1 = !isCheck1;
                                });
                              },
                            ),
                            SizedBox(
                              width: SizeConfig.widthMultiplier! * 2.5,
                            ),
                            InkWell(
                              child: Container(
                                  width: SizeConfig.widthMultiplier! * 40,
                                  height: SizeConfig.heightMultiplier! * 8,
                                  //  color: Colors.red,
                                  margin: EdgeInsets.all(2),
                                  padding: EdgeInsets.symmetric(horizontal: 4),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment
                                        .start, //Center Row contents horizontally,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Container(
                                        height:
                                            SizeConfig.heightMultiplier! * 5,
                                        width: SizeConfig.widthMultiplier! * 9,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            border: Border.all(
                                              color: Color(0xff707070),
                                            ),
                                            color: Colors.white),
                                        child: isCheck2
                                            ? Center(
                                                child: Icon(Icons.check),
                                              )
                                            : Center(),
                                      ),
                                      SizedBox(
                                          width: SizeConfig.widthMultiplier! *
                                              1.2),
                                      Text(
                                        "Choice 2",
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    2.2,
                                            fontWeight: FontWeight.normal,
                                            fontFamily: 'Arial'),
                                      ),
                                    ],
                                  )),
                              onTap: () {
                                setState(() {
                                  isCheck2 = !isCheck2;
                                });
                              },
                            ),
                          ],
                        ),
                      ),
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
                        height: SizeConfig.heightMultiplier! * 8,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment
                              .start, //Center Row contents horizontally,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            InkWell(
                              child: Container(
                                  width: SizeConfig.widthMultiplier! * 40,
                                  height: SizeConfig.heightMultiplier! * 8,
                                  //  color: Colors.red,
                                  margin: EdgeInsets.all(2),
                                  padding: EdgeInsets.symmetric(horizontal: 4),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment
                                        .start, //Center Row contents horizontally,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Container(
                                        height:
                                            SizeConfig.heightMultiplier! * 5,
                                        width: SizeConfig.widthMultiplier! * 9,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            border: Border.all(
                                              color: Color(0xff707070),
                                            ),
                                            color: Colors.white),
                                        child: isCheck3
                                            ? Center(
                                                child: Icon(Icons.check),
                                              )
                                            : Center(),
                                      ),
                                      SizedBox(
                                          width: SizeConfig.widthMultiplier! *
                                              1.2),
                                      Text(
                                        "Choice 3",
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    2.2,
                                            fontWeight: FontWeight.normal,
                                            fontFamily: 'Arial'),
                                      ),
                                    ],
                                  )),
                              onTap: () {
                                setState(() {
                                  isCheck3 = !isCheck3;
                                });
                              },
                            ),
                            SizedBox(
                              width: SizeConfig.widthMultiplier! * 2.5,
                            ),
                            InkWell(
                              child: Container(
                                  width: SizeConfig.widthMultiplier! * 40,
                                  height: SizeConfig.heightMultiplier! * 8,
                                  //  color: Colors.red,
                                  margin: EdgeInsets.all(2),
                                  padding: EdgeInsets.symmetric(horizontal: 4),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment
                                        .start, //Center Row contents horizontally,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Container(
                                        height:
                                            SizeConfig.heightMultiplier! * 5,
                                        width: SizeConfig.widthMultiplier! * 9,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            border: Border.all(
                                              color: Color(0xff707070),
                                            ),
                                            color: Colors.white),
                                        child: isCheck4
                                            ? Center(
                                                child: Icon(Icons.check),
                                              )
                                            : Center(),
                                      ),
                                      SizedBox(
                                          width: SizeConfig.widthMultiplier! *
                                              1.2),
                                      Text(
                                        "Choice 4",
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    2.2,
                                            fontWeight: FontWeight.normal,
                                            fontFamily: 'Arial'),
                                      ),
                                    ],
                                  )),
                              onTap: () {
                                setState(() {
                                  isCheck4 = !isCheck4;
                                });
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ]),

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
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Have you previously been a customer of MSE?",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                            padding: EdgeInsets.symmetric(horizontal: 4),
                            alignment: Alignment.center,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment
                                  .start, //Center Row contents horizontally,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                InkWell(
                                    child: Container(
                                      width: SizeConfig.widthMultiplier! * 40,
                                      height: SizeConfig.heightMultiplier! * 8,
                                      //  color: Colors.white,
                                      margin: EdgeInsets.all(2),
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 4),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment
                                            .start, //Center Row contents horizontally,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Align(
                                            alignment: Alignment.center,
                                            child: Container(
                                              width:
                                                  SizeConfig.widthMultiplier! *
                                                      3,
                                              height:
                                                  SizeConfig.heightMultiplier! *
                                                      5,
                                              child: Radio(
                                                value: 1,
                                                groupValue: _yesNovalue,
                                                activeColor: Colors.red,
                                                onChanged: (value) {
                                                  setState(() {
                                                    _yesNovalue = 1;
                                                  });
                                                },
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                              width:
                                                  SizeConfig.widthMultiplier! *
                                                      2),
                                          Container(
                                            alignment: Alignment.centerLeft,
                                            width: SizeConfig.widthMultiplier! *
                                                20,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    5,
                                            child: Text(
                                              "Yes",
                                              style: TextStyle(
                                                  color: Colors.black,
                                                  fontSize: SizeConfig
                                                          .textMultiplier! *
                                                      2,
                                                  fontWeight: FontWeight.normal,
                                                  fontFamily: 'Arial'),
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
                                  width: SizeConfig.widthMultiplier! * 2.5,
                                ),
                                InkWell(
                                    child: Container(
                                      width: SizeConfig.widthMultiplier! * 40,
                                      height: SizeConfig.heightMultiplier! * 8,
//color: Colors.white,
                                      margin: EdgeInsets.all(2),
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 4),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment
                                            .start, //Center Row contents horizontally,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Container(
                                            width:
                                                SizeConfig.widthMultiplier! * 3,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    5,
                                            child: Radio(
                                              activeColor: Colors.red,
                                              value: 2,
                                              groupValue: _yesNovalue,
                                              onChanged: (value) {
                                                setState(() {
                                                  _yesNovalue = 2;
                                                });
                                              },
                                            ),
                                          ),
                                          SizedBox(
                                              width:
                                                  SizeConfig.widthMultiplier! *
                                                      2),
                                          Container(
                                            alignment: Alignment.centerLeft,
                                            width: SizeConfig.widthMultiplier! *
                                                20,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    5,
                                            child: Text(
                                              "No",
                                              style: TextStyle(
                                                  color: Colors.black,
                                                  fontSize: SizeConfig
                                                          .textMultiplier! *
                                                      2,
                                                  fontWeight: FontWeight.normal,
                                                  fontFamily: 'Arial'),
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
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Enter your password :",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                      child: TextField(
                          //controller: mobile,
                          obscureText: !_passwordVisible,
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: SizeConfig.textMultiplier! * 2.2,
                              fontWeight: FontWeight.normal,
                              fontFamily: 'Arial'),
                          decoration: InputDecoration(
                            suffixIcon: IconButton(
                              //  padding: const EdgeInsets.only(bottom: 30),
                              icon: Icon(
                                  _passwordVisible
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined,
                                  color: const Color(0xff868686),
                                  size: SizeConfig.imageSizeMultiplier! * 5),
                              onPressed: () {
                                setState(() {
                                  _passwordVisible = !_passwordVisible;
                                });
                              },
                            ),
                            hintText: 'Password',
                            hintStyle: TextStyle(
                                color: Color(0xffDfDfDf),
                                fontSize: SizeConfig.textMultiplier! * 2.2,
                                fontWeight: FontWeight.normal,
                                fontFamily: 'Arial'),
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Color(0xffDfDfDf)),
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
                      child: TextField(
                          //controller: mobile,
                          obscureText: !_passwordVisible1,
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: SizeConfig.textMultiplier! * 2.2,
                              fontWeight: FontWeight.normal,
                              fontFamily: 'Arial'),
                          decoration: InputDecoration(
                            suffixIcon: IconButton(
                              //  padding: const EdgeInsets.only(bottom: 30),
                              icon: Icon(
                                  _passwordVisible1
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined,
                                  color: const Color(0xff868686),
                                  size: SizeConfig.imageSizeMultiplier! * 5),
                              onPressed: () {
                                setState(() {
                                  _passwordVisible1 = !_passwordVisible1;
                                });
                              },
                            ),
                            hintText: 'Password',
                            hintStyle: TextStyle(
                                color: Color(0xffDfDfDf),
                                fontSize: SizeConfig.textMultiplier! * 2.2,
                                fontWeight: FontWeight.normal,
                                fontFamily: 'Arial'),
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Color(0xffDfDfDf)),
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
                        "Upload your profile image(Optional)",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                  children: [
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
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            // cameraOn
                            //  ? Demo()
                            //  :
                            Center(
                                child: IconButton(
                              icon: Icon(Icons.camera_alt_outlined,
                                  color: Colors.red,
                                  size: SizeConfig.imageSizeMultiplier! * 8),
                              onPressed: () async {
                                setState(() {
                                  // cameraOn = true;
                                });
                              },
                            ))
                          ]),
                    ),
                    SizedBox(width: SizeConfig.widthMultiplier! * 1.5),
                    Container(
                        height: SizeConfig.heightMultiplier! * 15,
                        width: SizeConfig.widthMultiplier! * 30,
                        decoration: BoxDecoration(
                          color: Colors.red[100],
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Column(
                            mainAxisAlignment: MainAxisAlignment
                                .center, //Center Row contents horizontally,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Center(
                                  child: IconButton(
                                icon: Icon(Icons.add_box,
                                    color: Colors.red,
                                    size: SizeConfig.imageSizeMultiplier! * 6),
                                onPressed: () {},
                              ))
                            ]))
                  ]),
            ]));
  }
}

class NGO extends StatefulWidget {
  const NGO({Key? key}) : super(key: key);

  @override
  State<NGO> createState() => _NGOState();
}

class _NGOState extends State<NGO> {
  var _yesNovalue = 1;
  String? selectedLocation;
  List<String> location = ['Buree', 'Madane', 'Manshia'];
  String? selectedSer;
  List<String> service = ['service1', 'service2', 'service3'];
  int charLength = 0;
  bool isCheck1 = false;
  bool isCheck2 = false;
  bool isCheck3 = false;
  bool isCheck4 = false;
  bool _passwordVisible = false;
  bool _passwordVisible1 = false;
  @override
  _onChanged(String value) {
    setState(() {
      charLength = value.length;
    });
  }

  int charLengthIntrest = 0;

  _onChangedIntrest(String value) {
    setState(() {
      charLength = value.length;
    });
  }

  Widget build(BuildContext context) {
    return Container(
        padding: EdgeInsets.symmetric(
            horizontal: SizeConfig.widthMultiplier! * 4,
            vertical: SizeConfig.heightMultiplier! * 3),
        height: SizeConfig.heightMultiplier! * 340,
        width: SizeConfig.widthMultiplier! * 100,
        //color: Colors.red,
        child: Column(
            mainAxisAlignment:
                MainAxisAlignment.start, //Center Row contents horizontally,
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
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "NGO",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                      height: SizeConfig.heightMultiplier! * 5,
                      child: TextField(
                          //controller: mobile,
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: SizeConfig.textMultiplier! * 2.2,
                              fontWeight: FontWeight.normal,
                              fontFamily: 'Arial'),
                          decoration: InputDecoration(
                            hintText: 'Union Name',
                            hintStyle: TextStyle(
                                color: Color(0xffDfDfDf),
                                fontSize: SizeConfig.textMultiplier! * 2.2,
                                fontWeight: FontWeight.normal,
                                fontFamily: 'Arial'),
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Color(0xffDfDfDf)),
                            ),
                          )),
                    )),
                  ]),

              SizedBox(
                height: SizeConfig.heightMultiplier! * 2.5,
              ),
              //================HR Address
              Row(
                mainAxisAlignment:
                    MainAxisAlignment.start, //Center Row contents horizontally,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Container(
                      // padding: EdgeInsets.only(left: SizeConfig.widthMultiplier! * 3),
                      //  color: Colors.red,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "HR Address",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                      child: TextField(
                          // controller: mobile,
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: SizeConfig.textMultiplier! * 2.2,
                              fontWeight: FontWeight.normal,
                              fontFamily: 'Arial'),
                          decoration: InputDecoration(
                            hintText: 'Enter Address',
                            hintStyle: TextStyle(
                                color: Color(0xffDfDfDf),
                                fontSize: SizeConfig.textMultiplier! * 2.2,
                                fontWeight: FontWeight.normal,
                                fontFamily: 'Arial'),
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Color(0xffDfDfDf)),
                            ),
                          )),
                    )),
                  ]),
              SizedBox(
                height: SizeConfig.heightMultiplier! * 2.5,
              ),
              //================registration number
              Row(
                mainAxisAlignment:
                    MainAxisAlignment.start, //Center Row contents horizontally,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Container(
                      // padding: EdgeInsets.only(left: SizeConfig.widthMultiplier! * 3),
                      //  color: Colors.red,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Registration No.",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                      child: TextField(
                          // controller: mobile,
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: SizeConfig.textMultiplier! * 2.2,
                              fontWeight: FontWeight.normal,
                              fontFamily: 'Arial'),
                          decoration: InputDecoration(
                            hintText: 'Reg. No.',
                            hintStyle: TextStyle(
                                color: Color(0xffDfDfDf),
                                fontSize: SizeConfig.textMultiplier! * 2.2,
                                fontWeight: FontWeight.normal,
                                fontFamily: 'Arial'),
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Color(0xffDfDfDf)),
                            ),
                          )),
                    )),
                  ]),
              SizedBox(
                height: SizeConfig.heightMultiplier! * 2.5,
              ),
              //===========================intrest in
              Row(
                  mainAxisAlignment: MainAxisAlignment
                      .start, //Center Row contents horizontally,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                        child: Container(
                      //  padding: EdgeInsets.only(
                      //     left: SizeConfig.widthMultiplier! * 2.5),
                      //  color: Colors.red,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "You are interesting in (optional)",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                              right: SizeConfig.widthMultiplier! * 2.5,
                            ),
                            padding: EdgeInsets.only(
                                bottom: SizeConfig.heightMultiplier! * 2.5,
                                left: SizeConfig.widthMultiplier! * 5,
                                right: SizeConfig.widthMultiplier! * 5),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(
                                color: Color(0xffe2e2e2),
                              ),
                            ),
                            child: TextFormField(
                                maxLength: 400,
                                onChanged: _onChangedIntrest,
                                decoration: new InputDecoration(
                                  counterText: '${charLengthIntrest}/400',
                                  border: InputBorder.none,
                                  hintText: "Issue or any other remarks",
                                  hintStyle: TextStyle(
                                      color: Color(0xffE2e2e2),
                                      fontSize: SizeConfig.textMultiplier! * 2,
                                      fontWeight: FontWeight.normal),
                                ),
                                keyboardType: TextInputType.multiline,
                                maxLines: 4)))
                  ]),

              SizedBox(
                height: SizeConfig.heightMultiplier! * 2.5,
              ),
              //========================contact1
              Row(
                  mainAxisAlignment: MainAxisAlignment
                      .start, //Center Row contents horizontally,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                        child: Container(
                      padding: EdgeInsets.only(left: 0),
                      //  color: Colors.red,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Contact Person 1 :",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                              color: Color(0xffD5D3D3), // set border color
                              width: 1.5), // set border width
                          borderRadius: const BorderRadius.all(Radius.circular(
                              10.0)), // set rounded corner radius
                        ),
                        child: TextField(
                          textAlignVertical: TextAlignVertical.center,
                          //  controller: name1,
                          style: TextStyle(
                            color: Color(0xffC1C1C1),
                            fontSize: SizeConfig.textMultiplier! * 2,
                          ),
                          decoration: InputDecoration(
                            hintStyle: TextStyle(
                                color: Color(0xffC1C1C1),
                                fontSize: SizeConfig.textMultiplier! * 2,
                                fontFamily: "Arial"),
                            border: InputBorder.none,
                            hintText: "Full Name",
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
                              color: Color(0xffD5D3D3), // set border color
                              width: 1.5), // set border width
                          borderRadius: const BorderRadius.all(Radius.circular(
                              10.0)), // set rounded corner radius
                        ),
                        child: TextField(
                          textAlignVertical: TextAlignVertical.center,
                          //  controller: name1,
                          style: TextStyle(
                            color: Color(0xffC1C1C1),
                            fontSize: SizeConfig.textMultiplier! * 2,
                          ),
                          decoration: InputDecoration(
                            hintStyle: TextStyle(
                                color: Color(0xffC1C1C1),
                                fontSize: SizeConfig.textMultiplier! * 2,
                                fontFamily: "Arial"),
                            border: InputBorder.none,
                            hintText: "Jop tittle",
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
                              color: Color(0xffD5D3D3), // set border color
                              width: 1.5), // set border width
                          borderRadius: const BorderRadius.all(Radius.circular(
                              10.0)), // set rounded corner radius
                        ),
                        child: TextField(
                          textAlignVertical: TextAlignVertical.center,
                          //  controller: name1,
                          style: TextStyle(
                            color: Color(0xffC1C1C1),
                            fontSize: SizeConfig.textMultiplier! * 2,
                          ),
                          decoration: InputDecoration(
                            hintStyle: TextStyle(
                                color: Color(0xffC1C1C1),
                                fontSize: SizeConfig.textMultiplier! * 2,
                                fontFamily: "Arial"),
                            border: InputBorder.none,
                            hintText: "Contact No.",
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
                              color: Color(0xffD5D3D3), // set border color
                              width: 1.5), // set border width
                          borderRadius: const BorderRadius.all(Radius.circular(
                              10.0)), // set rounded corner radius
                        ),
                        child: TextField(
                          textAlignVertical: TextAlignVertical.center,
                          //  controller: name1,
                          style: TextStyle(
                            color: Color(0xffC1C1C1),
                            fontSize: SizeConfig.textMultiplier! * 2,
                          ),
                          decoration: InputDecoration(
                            hintStyle: TextStyle(
                                color: Color(0xffC1C1C1),
                                fontSize: SizeConfig.textMultiplier! * 2,
                                fontFamily: "Arial"),
                            border: InputBorder.none,
                            hintText: "Email Address",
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
              //==============contact 2
              Row(
                  mainAxisAlignment: MainAxisAlignment
                      .start, //Center Row contents horizontally,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                        child: Container(
                      padding: EdgeInsets.only(left: 0),
                      //  color: Colors.red,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Contact Person 2 :",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                              color: Color(0xffD5D3D3), // set border color
                              width: 1.5), // set border width
                          borderRadius: const BorderRadius.all(Radius.circular(
                              10.0)), // set rounded corner radius
                        ),
                        child: TextField(
                          textAlignVertical: TextAlignVertical.center,
                          //  controller: name1,
                          style: TextStyle(
                            color: Color(0xffC1C1C1),
                            fontSize: SizeConfig.textMultiplier! * 2,
                          ),
                          decoration: InputDecoration(
                            hintStyle: TextStyle(
                                color: Color(0xffC1C1C1),
                                fontSize: SizeConfig.textMultiplier! * 2,
                                fontFamily: "Arial"),
                            border: InputBorder.none,
                            hintText: "Full Name",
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
                              color: Color(0xffD5D3D3), // set border color
                              width: 1.5), // set border width
                          borderRadius: const BorderRadius.all(Radius.circular(
                              10.0)), // set rounded corner radius
                        ),
                        child: TextField(
                          textAlignVertical: TextAlignVertical.center,
                          //  controller: name1,
                          style: TextStyle(
                            color: Color(0xffC1C1C1),
                            fontSize: SizeConfig.textMultiplier! * 2,
                          ),
                          decoration: InputDecoration(
                            hintStyle: TextStyle(
                                color: Color(0xffC1C1C1),
                                fontSize: SizeConfig.textMultiplier! * 2,
                                fontFamily: "Arial"),
                            border: InputBorder.none,
                            hintText: "Jop tittle",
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
                              color: Color(0xffD5D3D3), // set border color
                              width: 1.5), // set border width
                          borderRadius: const BorderRadius.all(Radius.circular(
                              10.0)), // set rounded corner radius
                        ),
                        child: TextField(
                          textAlignVertical: TextAlignVertical.center,
                          //  controller: name1,
                          style: TextStyle(
                            color: Color(0xffC1C1C1),
                            fontSize: SizeConfig.textMultiplier! * 2,
                          ),
                          decoration: InputDecoration(
                            hintStyle: TextStyle(
                                color: Color(0xffC1C1C1),
                                fontSize: SizeConfig.textMultiplier! * 2,
                                fontFamily: "Arial"),
                            border: InputBorder.none,
                            hintText: "Contact No.",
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
                              color: Color(0xffD5D3D3), // set border color
                              width: 1.5), // set border width
                          borderRadius: const BorderRadius.all(Radius.circular(
                              10.0)), // set rounded corner radius
                        ),
                        child: TextField(
                          textAlignVertical: TextAlignVertical.center,
                          //  controller: name1,
                          style: TextStyle(
                            color: Color(0xffC1C1C1),
                            fontSize: SizeConfig.textMultiplier! * 2,
                          ),
                          decoration: InputDecoration(
                            hintStyle: TextStyle(
                                color: Color(0xffC1C1C1),
                                fontSize: SizeConfig.textMultiplier! * 2,
                                fontFamily: "Arial"),
                            border: InputBorder.none,
                            hintText: "Email Address",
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
              //====================="Do you work with farmers unions?"
              Row(
                  mainAxisAlignment: MainAxisAlignment
                      .start, //Center Row contents horizontally,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                        child: Container(
                      padding: EdgeInsets.only(left: 0),
                      //  color: Colors.red,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Do you work with farmers unions?",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                            padding: EdgeInsets.symmetric(horizontal: 4),
                            alignment: Alignment.center,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment
                                  .start, //Center Row contents horizontally,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                InkWell(
                                    child: Container(
                                      width: SizeConfig.widthMultiplier! * 40,
                                      height: SizeConfig.heightMultiplier! * 8,
                                      //  color: Colors.white,
                                      margin: EdgeInsets.all(2),
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 4),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment
                                            .start, //Center Row contents horizontally,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Align(
                                            alignment: Alignment.center,
                                            child: Container(
                                              width:
                                                  SizeConfig.widthMultiplier! *
                                                      3,
                                              height:
                                                  SizeConfig.heightMultiplier! *
                                                      5,
                                              child: Radio(
                                                value: 1,
                                                groupValue: _yesNovalue,
                                                activeColor: Colors.red,
                                                onChanged: (value) {
                                                  setState(() {
                                                    _yesNovalue = 1;
                                                  });
                                                },
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                              width:
                                                  SizeConfig.widthMultiplier! *
                                                      2),
                                          Container(
                                            alignment: Alignment.centerLeft,
                                            width: SizeConfig.widthMultiplier! *
                                                20,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    5,
                                            child: Text(
                                              "Yes",
                                              style: TextStyle(
                                                  color: Colors.black,
                                                  fontSize: SizeConfig
                                                          .textMultiplier! *
                                                      2,
                                                  fontWeight: FontWeight.normal,
                                                  fontFamily: 'Arial'),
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
                                  width: SizeConfig.widthMultiplier! * 2.5,
                                ),
                                InkWell(
                                    child: Container(
                                      width: SizeConfig.widthMultiplier! * 40,
                                      height: SizeConfig.heightMultiplier! * 8,
//color: Colors.white,
                                      margin: EdgeInsets.all(2),
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 4),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment
                                            .start, //Center Row contents horizontally,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Container(
                                            width:
                                                SizeConfig.widthMultiplier! * 3,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    5,
                                            child: Radio(
                                              activeColor: Colors.red,
                                              value: 2,
                                              groupValue: _yesNovalue,
                                              onChanged: (value) {
                                                setState(() {
                                                  _yesNovalue = 2;
                                                });
                                              },
                                            ),
                                          ),
                                          SizedBox(
                                              width:
                                                  SizeConfig.widthMultiplier! *
                                                      2),
                                          Container(
                                            alignment: Alignment.centerLeft,
                                            width: SizeConfig.widthMultiplier! *
                                                20,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    5,
                                            child: Text(
                                              "No",
                                              style: TextStyle(
                                                  color: Colors.black,
                                                  fontSize: SizeConfig
                                                          .textMultiplier! *
                                                      2,
                                                  fontWeight: FontWeight.normal,
                                                  fontFamily: 'Arial'),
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
              //======= "Which Area of Sudan do you focus on ?"
              Row(
                  mainAxisAlignment: MainAxisAlignment
                      .start, //Center Row contents horizontally,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                        child: Container(
                      padding: EdgeInsets.only(left: 0),
                      //  color: Colors.red,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Which Area of Sudan do you focus on ?",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                        height: SizeConfig.heightMultiplier! * 7,
                        margin: EdgeInsets.only(
                            right: SizeConfig.widthMultiplier! * 3),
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
                                  'Select',
                                  style: TextStyle(
                                      color: Color(0xff707070),
                                      fontSize: SizeConfig.textMultiplier! * 2,
                                      fontWeight: FontWeight.normal),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                          items: location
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
                          value: selectedLocation,
                          onChanged: (value) {
                            setState(() {
                              selectedLocation = value as String;
                            });

                            print(selectedLocation);
                          },
                          icon: RotatedBox(
                            quarterTurns: 1,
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
                    ),
                  ]),

              SizedBox(
                height: SizeConfig.heightMultiplier! * 2.9,
              ),
              //================Are there any specific crops you are foucing on
              Row(
                mainAxisAlignment:
                    MainAxisAlignment.start, //Center Row contents horizontally,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.only(left: 0),
                      //  color: Colors.red,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Are there any specific crops you are foucing on?",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                      child: TextField(
                          //controller: mobile,
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: SizeConfig.textMultiplier! * 2.2,
                              fontWeight: FontWeight.normal,
                              fontFamily: 'Arial'),
                          decoration: InputDecoration(
                            hintText: 'Crops like',
                            hintStyle: TextStyle(
                                color: Color(0xffDfDfDf),
                                fontSize: SizeConfig.textMultiplier! * 2.2,
                                fontWeight: FontWeight.normal,
                                fontFamily: 'Arial'),
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Color(0xffDfDfDf)),
                            ),
                          )),
                    )),
                  ]),

              SizedBox(
                height: SizeConfig.heightMultiplier! * 2.9,
              ),
              //====================== "Brief on your goals/objectives :"
              Row(
                mainAxisAlignment:
                    MainAxisAlignment.start, //Center Row contents horizontally,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.only(left: 0),
                      //  color: Colors.red,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Brief on your goals/objectives :",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Arial'),
                      ),
                    ),
                  ),
                ],
              ),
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
                              right: SizeConfig.widthMultiplier! * 2.5,
                            ),
                            padding: EdgeInsets.only(
                                bottom: SizeConfig.heightMultiplier! * 2.5,
                                left: SizeConfig.widthMultiplier! * 5,
                                right: SizeConfig.widthMultiplier! * 5),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(
                                color: Color(0xffe2e2e2),
                              ),
                            ),
                            child: TextFormField(
                                maxLength: 400,
                                onChanged: _onChanged,
                                decoration: new InputDecoration(
                                  counterText: '${charLength}/400',
                                  border: InputBorder.none,
                                  hintText: "Your goals/objectives",
                                  hintStyle: TextStyle(
                                      color: Color(0xffE2e2e2),
                                      fontSize: SizeConfig.textMultiplier! * 2,
                                      fontWeight: FontWeight.normal),
                                ),
                                keyboardType: TextInputType.multiline,
                                maxLines: 4)))
                  ]),

              SizedBox(
                height: SizeConfig.heightMultiplier! * 2.5,
              ),
              //=========== "Have you previously been a customer of MSE?"
              Row(
                  mainAxisAlignment: MainAxisAlignment
                      .start, //Center Row contents horizontally,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                        child: Container(
                      padding: EdgeInsets.only(left: 0),
                      //  color: Colors.red,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Have you previously been a customer of MSE?",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                            padding: EdgeInsets.symmetric(horizontal: 4),
                            alignment: Alignment.center,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment
                                  .start, //Center Row contents horizontally,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                InkWell(
                                    child: Container(
                                      width: SizeConfig.widthMultiplier! * 40,
                                      height: SizeConfig.heightMultiplier! * 8,
                                      //  color: Colors.white,
                                      margin: EdgeInsets.all(2),
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 4),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment
                                            .start, //Center Row contents horizontally,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Align(
                                            alignment: Alignment.center,
                                            child: Container(
                                              width:
                                                  SizeConfig.widthMultiplier! *
                                                      3,
                                              height:
                                                  SizeConfig.heightMultiplier! *
                                                      5,
                                              child: Radio(
                                                value: 1,
                                                groupValue: _yesNovalue,
                                                activeColor: Colors.red,
                                                onChanged: (value) {
                                                  setState(() {
                                                    _yesNovalue = 1;
                                                  });
                                                },
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                              width:
                                                  SizeConfig.widthMultiplier! *
                                                      2),
                                          Container(
                                            alignment: Alignment.centerLeft,
                                            width: SizeConfig.widthMultiplier! *
                                                20,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    5,
                                            child: Text(
                                              "Yes",
                                              style: TextStyle(
                                                  color: Colors.black,
                                                  fontSize: SizeConfig
                                                          .textMultiplier! *
                                                      2,
                                                  fontWeight: FontWeight.normal,
                                                  fontFamily: 'Arial'),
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
                                  width: SizeConfig.widthMultiplier! * 2.5,
                                ),
                                InkWell(
                                    child: Container(
                                      width: SizeConfig.widthMultiplier! * 40,
                                      height: SizeConfig.heightMultiplier! * 8,
//color: Colors.white,
                                      margin: EdgeInsets.all(2),
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 4),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment
                                            .start, //Center Row contents horizontally,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Container(
                                            width:
                                                SizeConfig.widthMultiplier! * 3,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    5,
                                            child: Radio(
                                              activeColor: Colors.red,
                                              value: 2,
                                              groupValue: _yesNovalue,
                                              onChanged: (value) {
                                                setState(() {
                                                  _yesNovalue = 2;
                                                });
                                              },
                                            ),
                                          ),
                                          SizedBox(
                                              width:
                                                  SizeConfig.widthMultiplier! *
                                                      2),
                                          Container(
                                            alignment: Alignment.centerLeft,
                                            width: SizeConfig.widthMultiplier! *
                                                20,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    5,
                                            child: Text(
                                              "No",
                                              style: TextStyle(
                                                  color: Colors.black,
                                                  fontSize: SizeConfig
                                                          .textMultiplier! *
                                                      2,
                                                  fontWeight: FontWeight.normal,
                                                  fontFamily: 'Arial'),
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
              //==========================  "What MSE service/products are  you intrest in ?"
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
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "What MSE service/products are  you intrest in ?",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                        //color: Colors.amber,
                        height: SizeConfig.heightMultiplier! * 8,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment
                              .start, //Center Row contents horizontally,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            InkWell(
                              child: Container(
                                  width: SizeConfig.widthMultiplier! * 40,
                                  height: SizeConfig.heightMultiplier! * 8,
                                  //  color: Colors.red,
                                  margin: EdgeInsets.all(2),
                                  padding: EdgeInsets.symmetric(horizontal: 4),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment
                                        .start, //Center Row contents horizontally,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Container(
                                        height:
                                            SizeConfig.heightMultiplier! * 5,
                                        width: SizeConfig.widthMultiplier! * 9,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            border: Border.all(
                                              color: Color(0xff707070),
                                            ),
                                            color: Colors.white),
                                        child: isCheck1
                                            ? Center(
                                                child: Icon(Icons.check),
                                              )
                                            : Center(),
                                      ),
                                      SizedBox(
                                          width: SizeConfig.widthMultiplier! *
                                              1.2),
                                      Text(
                                        "Choice 1",
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    2.2,
                                            fontWeight: FontWeight.normal,
                                            fontFamily: 'Arial'),
                                      ),
                                    ],
                                  )),
                              onTap: () {
                                setState(() {
                                  isCheck1 = !isCheck1;
                                });
                              },
                            ),
                            SizedBox(
                              width: SizeConfig.widthMultiplier! * 2.5,
                            ),
                            InkWell(
                              child: Container(
                                  width: SizeConfig.widthMultiplier! * 40,
                                  height: SizeConfig.heightMultiplier! * 8,
                                  //  color: Colors.red,
                                  margin: EdgeInsets.all(2),
                                  padding: EdgeInsets.symmetric(horizontal: 4),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment
                                        .start, //Center Row contents horizontally,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Container(
                                        height:
                                            SizeConfig.heightMultiplier! * 5,
                                        width: SizeConfig.widthMultiplier! * 9,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            border: Border.all(
                                              color: Color(0xff707070),
                                            ),
                                            color: Colors.white),
                                        child: isCheck2
                                            ? Center(
                                                child: Icon(Icons.check),
                                              )
                                            : Center(),
                                      ),
                                      SizedBox(
                                          width: SizeConfig.widthMultiplier! *
                                              1.2),
                                      Text(
                                        "Choice 2",
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    2.2,
                                            fontWeight: FontWeight.normal,
                                            fontFamily: 'Arial'),
                                      ),
                                    ],
                                  )),
                              onTap: () {
                                setState(() {
                                  isCheck2 = !isCheck2;
                                });
                              },
                            ),
                          ],
                        ),
                      ),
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
                        height: SizeConfig.heightMultiplier! * 8,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment
                              .start, //Center Row contents horizontally,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            InkWell(
                              child: Container(
                                  width: SizeConfig.widthMultiplier! * 40,
                                  height: SizeConfig.heightMultiplier! * 8,
                                  //  color: Colors.red,
                                  margin: EdgeInsets.all(2),
                                  padding: EdgeInsets.symmetric(horizontal: 4),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment
                                        .start, //Center Row contents horizontally,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Container(
                                        height:
                                            SizeConfig.heightMultiplier! * 5,
                                        width: SizeConfig.widthMultiplier! * 9,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            border: Border.all(
                                              color: Color(0xff707070),
                                            ),
                                            color: Colors.white),
                                        child: isCheck3
                                            ? Center(
                                                child: Icon(Icons.check),
                                              )
                                            : Center(),
                                      ),
                                      SizedBox(
                                          width: SizeConfig.widthMultiplier! *
                                              1.2),
                                      Text(
                                        "Choice 3",
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    2.2,
                                            fontWeight: FontWeight.normal,
                                            fontFamily: 'Arial'),
                                      ),
                                    ],
                                  )),
                              onTap: () {
                                setState(() {
                                  isCheck3 = !isCheck3;
                                });
                              },
                            ),
                            SizedBox(
                              width: SizeConfig.widthMultiplier! * 2.5,
                            ),
                            InkWell(
                              child: Container(
                                  width: SizeConfig.widthMultiplier! * 40,
                                  height: SizeConfig.heightMultiplier! * 8,
                                  //  color: Colors.red,
                                  margin: EdgeInsets.all(2),
                                  padding: EdgeInsets.symmetric(horizontal: 4),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment
                                        .start, //Center Row contents horizontally,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Container(
                                        height:
                                            SizeConfig.heightMultiplier! * 5,
                                        width: SizeConfig.widthMultiplier! * 9,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            border: Border.all(
                                              color: Color(0xff707070),
                                            ),
                                            color: Colors.white),
                                        child: isCheck4
                                            ? Center(
                                                child: Icon(Icons.check),
                                              )
                                            : Center(),
                                      ),
                                      SizedBox(
                                          width: SizeConfig.widthMultiplier! *
                                              1.2),
                                      Text(
                                        "Choice 4",
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    2.2,
                                            fontWeight: FontWeight.normal,
                                            fontFamily: 'Arial'),
                                      ),
                                    ],
                                  )),
                              onTap: () {
                                setState(() {
                                  isCheck4 = !isCheck4;
                                });
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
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
                      padding: EdgeInsets.only(left: 0),
                      //  color: Colors.red,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Enter your password :",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                      child: TextField(
                          //controller: mobile,
                          obscureText: !_passwordVisible,
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: SizeConfig.textMultiplier! * 2.2,
                              fontWeight: FontWeight.normal,
                              fontFamily: 'Arial'),
                          decoration: InputDecoration(
                            suffixIcon: IconButton(
                              //  padding: const EdgeInsets.only(bottom: 30),
                              icon: Icon(
                                  _passwordVisible
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined,
                                  color: const Color(0xff868686),
                                  size: SizeConfig.imageSizeMultiplier! * 5),
                              onPressed: () {
                                setState(() {
                                  _passwordVisible = !_passwordVisible;
                                });
                              },
                            ),
                            hintText: 'Password',
                            hintStyle: TextStyle(
                                color: Color(0xffDfDfDf),
                                fontSize: SizeConfig.textMultiplier! * 2.2,
                                fontWeight: FontWeight.normal,
                                fontFamily: 'Arial'),
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Color(0xffDfDfDf)),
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
                      child: TextField(
                          //controller: mobile,
                          obscureText: !_passwordVisible1,
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: SizeConfig.textMultiplier! * 2.2,
                              fontWeight: FontWeight.normal,
                              fontFamily: 'Arial'),
                          decoration: InputDecoration(
                            suffixIcon: IconButton(
                              //  padding: const EdgeInsets.only(bottom: 30),
                              icon: Icon(
                                  _passwordVisible1
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined,
                                  color: const Color(0xff868686),
                                  size: SizeConfig.imageSizeMultiplier! * 5),
                              onPressed: () {
                                setState(() {
                                  _passwordVisible1 = !_passwordVisible1;
                                });
                              },
                            ),
                            hintText: 'Password',
                            hintStyle: TextStyle(
                                color: Color(0xffDfDfDf),
                                fontSize: SizeConfig.textMultiplier! * 2.2,
                                fontWeight: FontWeight.normal,
                                fontFamily: 'Arial'),
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Color(0xffDfDfDf)),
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
                        "Upload your profile image(Optional)",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                  children: [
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
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            // cameraOn
                            //  ? Demo()
                            //  :
                            Center(
                                child: IconButton(
                              icon: Icon(Icons.camera_alt_outlined,
                                  color: Colors.red,
                                  size: SizeConfig.imageSizeMultiplier! * 8),
                              onPressed: () async {
                                setState(() {
                                  // cameraOn = true;
                                });
                              },
                            ))
                          ]),
                    ),
                    SizedBox(width: SizeConfig.widthMultiplier! * 1.5),
                    Container(
                        height: SizeConfig.heightMultiplier! * 15,
                        width: SizeConfig.widthMultiplier! * 30,
                        decoration: BoxDecoration(
                          color: Colors.red[100],
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Column(
                            mainAxisAlignment: MainAxisAlignment
                                .center, //Center Row contents horizontally,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Center(
                                  child: IconButton(
                                icon: Icon(Icons.add_box,
                                    color: Colors.red,
                                    size: SizeConfig.imageSizeMultiplier! * 6),
                                onPressed: () {},
                              ))
                            ]))
                  ]),
            ]));
  }
}

class Corporate extends StatefulWidget {
  const Corporate({Key? key}) : super(key: key);

  @override
  State<Corporate> createState() => _CorporateState();
}

class _CorporateState extends State<Corporate> {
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
  @override
  Widget build(BuildContext context) {
    return Container(
        padding: EdgeInsets.symmetric(
            horizontal: SizeConfig.widthMultiplier! * 4,
            vertical: SizeConfig.heightMultiplier! * 3),
        height: SizeConfig.heightMultiplier! * 250,
        width: SizeConfig.widthMultiplier! * 100,
        //color: Colors.red,
        child: Column(
            mainAxisAlignment:
                MainAxisAlignment.start, //Center Row contents horizontally,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment:
                    MainAxisAlignment.start, //Center Row contents horizontally,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.only(left: 0),
                      //  color: Colors.red,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Company Name",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                      child: TextField(
                          //controller: mobile,
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: SizeConfig.textMultiplier! * 2.2,
                              fontWeight: FontWeight.normal,
                              fontFamily: 'Arial'),
                          decoration: InputDecoration(
                            hintText: 'Company Name',
                            hintStyle: TextStyle(
                                color: Color(0xffDfDfDf),
                                fontSize: SizeConfig.textMultiplier! * 2.2,
                                fontWeight: FontWeight.normal,
                                fontFamily: 'Arial'),
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Color(0xffDfDfDf)),
                            ),
                          )),
                    )),
                  ]),
              SizedBox(
                height: SizeConfig.heightMultiplier! * 2.5,
              ),
              //================registration number
              Row(
                mainAxisAlignment:
                    MainAxisAlignment.start, //Center Row contents horizontally,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.only(left: 0),
                      //  color: Colors.red,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Registartion Number",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                      child: TextField(
                          // controller: mobile,
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: SizeConfig.textMultiplier! * 2.2,
                              fontWeight: FontWeight.normal,
                              fontFamily: 'Arial'),
                          decoration: InputDecoration(
                            hintText: 'Enter the Reg. Number',
                            hintStyle: TextStyle(
                                color: Color(0xffDfDfDf),
                                fontSize: SizeConfig.textMultiplier! * 2.2,
                                fontWeight: FontWeight.normal,
                                fontFamily: 'Arial'),
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Color(0xffDfDfDf)),
                            ),
                          )),
                    )),
                  ]),
              SizedBox(
                height: SizeConfig.heightMultiplier! * 2.5,
              ),
              //==============HR address
              Row(
                mainAxisAlignment:
                    MainAxisAlignment.start, //Center Row contents horizontally,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.only(left: 0),
                      //  color: Colors.red,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "HR Address",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                      child: TextField(
                          // controller: mobile,
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: SizeConfig.textMultiplier! * 2.2,
                              fontWeight: FontWeight.normal,
                              fontFamily: 'Arial'),
                          decoration: InputDecoration(
                            hintText: 'Enter Address',
                            hintStyle: TextStyle(
                                color: Color(0xffDfDfDf),
                                fontSize: SizeConfig.textMultiplier! * 2.2,
                                fontWeight: FontWeight.normal,
                                fontFamily: 'Arial'),
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Color(0xffDfDfDf)),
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
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Farm / Operation Location",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                            horizontal: SizeConfig.widthMultiplier!),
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
                                  'Area',
                                  style: TextStyle(
                                      color: Color(0xff707070),
                                      fontSize: SizeConfig.textMultiplier! * 2,
                                      fontWeight: FontWeight.normal),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                          items: itemsArea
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
                          value: selectedArea,
                          onChanged: (value) {
                            setState(() {
                              selectedArea = value as String;
                            });

                            print(selectedValue);
                          },
                          icon: RotatedBox(
                            quarterTurns: 1,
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
                    ),
                    SizedBox(width: SizeConfig.widthMultiplier! * 1.6),
                    Expanded(
                      child: InkWell(
                        child: Container(
                          height: SizeConfig.heightMultiplier! * 7,
                          margin: EdgeInsets.symmetric(
                              horizontal: SizeConfig.widthMultiplier!),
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
                                    'Sector',
                                    style: TextStyle(
                                        color: Color(0xff707070),
                                        fontSize:
                                            SizeConfig.textMultiplier! * 2,
                                        fontWeight: FontWeight.normal),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                            items: itemsSector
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
                            value: selectedSector,
                            onChanged: (value) {
                              setState(() {
                                selectedSector = value as String;
                              });

                              print(selectedValue);
                            },
                            icon: RotatedBox(
                              quarterTurns: 1,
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
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Contact Person 1 :",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                              color: Color(0xffD5D3D3), // set border color
                              width: 1.5), // set border width
                          borderRadius: const BorderRadius.all(Radius.circular(
                              10.0)), // set rounded corner radius
                        ),
                        child: TextField(
                          textAlignVertical: TextAlignVertical.center,
                          //  controller: name1,
                          style: TextStyle(
                            color: Color(0xffC1C1C1),
                            fontSize: SizeConfig.textMultiplier! * 2,
                          ),
                          decoration: InputDecoration(
                            hintStyle: TextStyle(
                                color: Color(0xffC1C1C1),
                                fontSize: SizeConfig.textMultiplier! * 2,
                                fontFamily: "Arial"),
                            border: InputBorder.none,
                            hintText: "Full Name",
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
                              color: Color(0xffD5D3D3), // set border color
                              width: 1.5), // set border width
                          borderRadius: const BorderRadius.all(Radius.circular(
                              10.0)), // set rounded corner radius
                        ),
                        child: TextField(
                          textAlignVertical: TextAlignVertical.center,
                          //  controller: name1,
                          style: TextStyle(
                            color: Color(0xffC1C1C1),
                            fontSize: SizeConfig.textMultiplier! * 2,
                          ),
                          decoration: InputDecoration(
                            hintStyle: TextStyle(
                                color: Color(0xffC1C1C1),
                                fontSize: SizeConfig.textMultiplier! * 2,
                                fontFamily: "Arial"),
                            border: InputBorder.none,
                            hintText: "Jop tittle",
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
                              color: Color(0xffD5D3D3), // set border color
                              width: 1.5), // set border width
                          borderRadius: const BorderRadius.all(Radius.circular(
                              10.0)), // set rounded corner radius
                        ),
                        child: TextField(
                          textAlignVertical: TextAlignVertical.center,
                          //  controller: name1,
                          style: TextStyle(
                            color: Color(0xffC1C1C1),
                            fontSize: SizeConfig.textMultiplier! * 2,
                          ),
                          decoration: InputDecoration(
                            hintStyle: TextStyle(
                                color: Color(0xffC1C1C1),
                                fontSize: SizeConfig.textMultiplier! * 2,
                                fontFamily: "Arial"),
                            border: InputBorder.none,
                            hintText: "Contact No.",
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
                              color: Color(0xffD5D3D3), // set border color
                              width: 1.5), // set border width
                          borderRadius: const BorderRadius.all(Radius.circular(
                              10.0)), // set rounded corner radius
                        ),
                        child: TextField(
                          textAlignVertical: TextAlignVertical.center,
                          //  controller: name1,
                          style: TextStyle(
                            color: Color(0xffC1C1C1),
                            fontSize: SizeConfig.textMultiplier! * 2,
                          ),
                          decoration: InputDecoration(
                            hintStyle: TextStyle(
                                color: Color(0xffC1C1C1),
                                fontSize: SizeConfig.textMultiplier! * 2,
                                fontFamily: "Arial"),
                            border: InputBorder.none,
                            hintText: "Email Address",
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
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Contact Person 2 :",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                              color: Color(0xffD5D3D3), // set border color
                              width: 1.5), // set border width
                          borderRadius: const BorderRadius.all(Radius.circular(
                              10.0)), // set rounded corner radius
                        ),
                        child: TextField(
                          textAlignVertical: TextAlignVertical.center,
                          //  controller: name1,
                          style: TextStyle(
                            color: Color(0xffC1C1C1),
                            fontSize: SizeConfig.textMultiplier! * 2,
                          ),
                          decoration: InputDecoration(
                            hintStyle: TextStyle(
                                color: Color(0xffC1C1C1),
                                fontSize: SizeConfig.textMultiplier! * 2,
                                fontFamily: "Arial"),
                            border: InputBorder.none,
                            hintText: "Full Name",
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
                              color: Color(0xffD5D3D3), // set border color
                              width: 1.5), // set border width
                          borderRadius: const BorderRadius.all(Radius.circular(
                              10.0)), // set rounded corner radius
                        ),
                        child: TextField(
                          textAlignVertical: TextAlignVertical.center,
                          //  controller: name1,
                          style: TextStyle(
                            color: Color(0xffC1C1C1),
                            fontSize: SizeConfig.textMultiplier! * 2,
                          ),
                          decoration: InputDecoration(
                            hintStyle: TextStyle(
                                color: Color(0xffC1C1C1),
                                fontSize: SizeConfig.textMultiplier! * 2,
                                fontFamily: "Arial"),
                            border: InputBorder.none,
                            hintText: "Jop tittle",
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
                              color: Color(0xffD5D3D3), // set border color
                              width: 1.5), // set border width
                          borderRadius: const BorderRadius.all(Radius.circular(
                              10.0)), // set rounded corner radius
                        ),
                        child: TextField(
                          textAlignVertical: TextAlignVertical.center,
                          //  controller: name1,
                          style: TextStyle(
                            color: Color(0xffC1C1C1),
                            fontSize: SizeConfig.textMultiplier! * 2,
                          ),
                          decoration: InputDecoration(
                            hintStyle: TextStyle(
                                color: Color(0xffC1C1C1),
                                fontSize: SizeConfig.textMultiplier! * 2,
                                fontFamily: "Arial"),
                            border: InputBorder.none,
                            hintText: "Contact No.",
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
                              color: Color(0xffD5D3D3), // set border color
                              width: 1.5), // set border width
                          borderRadius: const BorderRadius.all(Radius.circular(
                              10.0)), // set rounded corner radius
                        ),
                        child: TextField(
                          textAlignVertical: TextAlignVertical.center,
                          //  controller: name1,
                          style: TextStyle(
                            color: Color(0xffC1C1C1),
                            fontSize: SizeConfig.textMultiplier! * 2,
                          ),
                          decoration: InputDecoration(
                            hintStyle: TextStyle(
                                color: Color(0xffC1C1C1),
                                fontSize: SizeConfig.textMultiplier! * 2,
                                fontFamily: "Arial"),
                            border: InputBorder.none,
                            hintText: "Email Address",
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
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Have you previously been a customer of MSE?",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                            padding: EdgeInsets.symmetric(horizontal: 4),
                            alignment: Alignment.center,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment
                                  .start, //Center Row contents horizontally,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                InkWell(
                                    child: Container(
                                      width: SizeConfig.widthMultiplier! * 40,
                                      height: SizeConfig.heightMultiplier! * 8,
                                      //  color: Colors.white,
                                      margin: EdgeInsets.all(2),
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 4),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment
                                            .start, //Center Row contents horizontally,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Align(
                                            alignment: Alignment.center,
                                            child: Container(
                                              width:
                                                  SizeConfig.widthMultiplier! *
                                                      3,
                                              height:
                                                  SizeConfig.heightMultiplier! *
                                                      5,
                                              child: Radio(
                                                value: 1,
                                                groupValue: _yesNovalue,
                                                activeColor: Colors.red,
                                                onChanged: (value) {
                                                  setState(() {
                                                    _yesNovalue = 1;
                                                  });
                                                },
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                              width:
                                                  SizeConfig.widthMultiplier! *
                                                      2),
                                          Container(
                                            alignment: Alignment.centerLeft,
                                            width: SizeConfig.widthMultiplier! *
                                                20,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    5,
                                            child: Text(
                                              "Yes",
                                              style: TextStyle(
                                                  color: Colors.black,
                                                  fontSize: SizeConfig
                                                          .textMultiplier! *
                                                      2,
                                                  fontWeight: FontWeight.normal,
                                                  fontFamily: 'Arial'),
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
                                  width: SizeConfig.widthMultiplier! * 2.5,
                                ),
                                InkWell(
                                    child: Container(
                                      width: SizeConfig.widthMultiplier! * 40,
                                      height: SizeConfig.heightMultiplier! * 8,
//color: Colors.white,
                                      margin: EdgeInsets.all(2),
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 4),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment
                                            .start, //Center Row contents horizontally,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Container(
                                            width:
                                                SizeConfig.widthMultiplier! * 3,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    5,
                                            child: Radio(
                                              activeColor: Colors.red,
                                              value: 2,
                                              groupValue: _yesNovalue,
                                              onChanged: (value) {
                                                setState(() {
                                                  _yesNovalue = 2;
                                                });
                                              },
                                            ),
                                          ),
                                          SizedBox(
                                              width:
                                                  SizeConfig.widthMultiplier! *
                                                      2),
                                          Container(
                                            alignment: Alignment.centerLeft,
                                            width: SizeConfig.widthMultiplier! *
                                                20,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    5,
                                            child: Text(
                                              "No",
                                              style: TextStyle(
                                                  color: Colors.black,
                                                  fontSize: SizeConfig
                                                          .textMultiplier! *
                                                      2,
                                                  fontWeight: FontWeight.normal,
                                                  fontFamily: 'Arial'),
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
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "What MSE service/products are  you intrest in ?",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                        //color: Colors.amber,
                        height: SizeConfig.heightMultiplier! * 8,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment
                              .start, //Center Row contents horizontally,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            InkWell(
                              child: Container(
                                  width: SizeConfig.widthMultiplier! * 40,
                                  height: SizeConfig.heightMultiplier! * 8,
                                  //  color: Colors.red,
                                  margin: EdgeInsets.all(2),
                                  padding: EdgeInsets.symmetric(horizontal: 4),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment
                                        .start, //Center Row contents horizontally,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Container(
                                        height:
                                            SizeConfig.heightMultiplier! * 5,
                                        width: SizeConfig.widthMultiplier! * 9,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            border: Border.all(
                                              color: Color(0xff707070),
                                            ),
                                            color: Colors.white),
                                        child: isCheck1
                                            ? Center(
                                                child: Icon(Icons.check),
                                              )
                                            : Center(),
                                      ),
                                      SizedBox(
                                          width: SizeConfig.widthMultiplier! *
                                              1.2),
                                      Text(
                                        "Choice 1",
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    2.2,
                                            fontWeight: FontWeight.normal,
                                            fontFamily: 'Arial'),
                                      ),
                                    ],
                                  )),
                              onTap: () {
                                setState(() {
                                  isCheck1 = !isCheck1;
                                });
                              },
                            ),
                            SizedBox(
                              width: SizeConfig.widthMultiplier! * 2.5,
                            ),
                            InkWell(
                              child: Container(
                                  width: SizeConfig.widthMultiplier! * 40,
                                  height: SizeConfig.heightMultiplier! * 8,
                                  //  color: Colors.red,
                                  margin: EdgeInsets.all(2),
                                  padding: EdgeInsets.symmetric(horizontal: 4),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment
                                        .start, //Center Row contents horizontally,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Container(
                                        height:
                                            SizeConfig.heightMultiplier! * 5,
                                        width: SizeConfig.widthMultiplier! * 9,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            border: Border.all(
                                              color: Color(0xff707070),
                                            ),
                                            color: Colors.white),
                                        child: isCheck2
                                            ? Center(
                                                child: Icon(Icons.check),
                                              )
                                            : Center(),
                                      ),
                                      SizedBox(
                                          width: SizeConfig.widthMultiplier! *
                                              1.2),
                                      Text(
                                        "Choice 2",
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    2.2,
                                            fontWeight: FontWeight.normal,
                                            fontFamily: 'Arial'),
                                      ),
                                    ],
                                  )),
                              onTap: () {
                                setState(() {
                                  isCheck2 = !isCheck2;
                                });
                              },
                            ),
                          ],
                        ),
                      ),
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
                        height: SizeConfig.heightMultiplier! * 8,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment
                              .start, //Center Row contents horizontally,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            InkWell(
                              child: Container(
                                  width: SizeConfig.widthMultiplier! * 40,
                                  height: SizeConfig.heightMultiplier! * 8,
                                  //  color: Colors.red,
                                  margin: EdgeInsets.all(2),
                                  padding: EdgeInsets.symmetric(horizontal: 4),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment
                                        .start, //Center Row contents horizontally,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Container(
                                        height:
                                            SizeConfig.heightMultiplier! * 5,
                                        width: SizeConfig.widthMultiplier! * 9,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            border: Border.all(
                                              color: Color(0xff707070),
                                            ),
                                            color: Colors.white),
                                        child: isCheck3
                                            ? Center(
                                                child: Icon(Icons.check),
                                              )
                                            : Center(),
                                      ),
                                      SizedBox(
                                          width: SizeConfig.widthMultiplier! *
                                              1.2),
                                      Text(
                                        "Choice 3",
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    2.2,
                                            fontWeight: FontWeight.normal,
                                            fontFamily: 'Arial'),
                                      ),
                                    ],
                                  )),
                              onTap: () {
                                setState(() {
                                  isCheck3 = !isCheck3;
                                });
                              },
                            ),
                            SizedBox(
                              width: SizeConfig.widthMultiplier! * 2.5,
                            ),
                            InkWell(
                              child: Container(
                                  width: SizeConfig.widthMultiplier! * 40,
                                  height: SizeConfig.heightMultiplier! * 8,
                                  //  color: Colors.red,
                                  margin: EdgeInsets.all(2),
                                  padding: EdgeInsets.symmetric(horizontal: 4),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment
                                        .start, //Center Row contents horizontally,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Container(
                                        height:
                                            SizeConfig.heightMultiplier! * 5,
                                        width: SizeConfig.widthMultiplier! * 9,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            border: Border.all(
                                              color: Color(0xff707070),
                                            ),
                                            color: Colors.white),
                                        child: isCheck4
                                            ? Center(
                                                child: Icon(Icons.check),
                                              )
                                            : Center(),
                                      ),
                                      SizedBox(
                                          width: SizeConfig.widthMultiplier! *
                                              1.2),
                                      Text(
                                        "Choice 4",
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    2.2,
                                            fontWeight: FontWeight.normal,
                                            fontFamily: 'Arial'),
                                      ),
                                    ],
                                  )),
                              onTap: () {
                                setState(() {
                                  isCheck4 = !isCheck4;
                                });
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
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
                      padding: EdgeInsets.only(left: 0),
                      //  color: Colors.red,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Enter your password :",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                      child: TextField(
                          //controller: mobile,
                          obscureText: !_passwordVisible,
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: SizeConfig.textMultiplier! * 2.2,
                              fontWeight: FontWeight.normal,
                              fontFamily: 'Arial'),
                          decoration: InputDecoration(
                            suffixIcon: IconButton(
                              //  padding: const EdgeInsets.only(bottom: 30),
                              icon: Icon(
                                  _passwordVisible
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined,
                                  color: const Color(0xff868686),
                                  size: SizeConfig.imageSizeMultiplier! * 5),
                              onPressed: () {
                                setState(() {
                                  _passwordVisible = !_passwordVisible;
                                });
                              },
                            ),
                            hintText: 'Password',
                            hintStyle: TextStyle(
                                color: Color(0xffDfDfDf),
                                fontSize: SizeConfig.textMultiplier! * 2.2,
                                fontWeight: FontWeight.normal,
                                fontFamily: 'Arial'),
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Color(0xffDfDfDf)),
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
                      child: TextField(
                          //controller: mobile,
                          obscureText: !_passwordVisible1,
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: SizeConfig.textMultiplier! * 2.2,
                              fontWeight: FontWeight.normal,
                              fontFamily: 'Arial'),
                          decoration: InputDecoration(
                            suffixIcon: IconButton(
                              //  padding: const EdgeInsets.only(bottom: 30),
                              icon: Icon(
                                  _passwordVisible1
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined,
                                  color: const Color(0xff868686),
                                  size: SizeConfig.imageSizeMultiplier! * 5),
                              onPressed: () {
                                setState(() {
                                  _passwordVisible1 = !_passwordVisible1;
                                });
                              },
                            ),
                            hintText: 'Password',
                            hintStyle: TextStyle(
                                color: Color(0xffDfDfDf),
                                fontSize: SizeConfig.textMultiplier! * 2.2,
                                fontWeight: FontWeight.normal,
                                fontFamily: 'Arial'),
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Color(0xffDfDfDf)),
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
                        "Upload your profile image(Optional)",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                  children: [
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
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            // cameraOn
                            //  ? Demo()
                            //  :
                            Center(
                                child: IconButton(
                              icon: Icon(Icons.camera_alt_outlined,
                                  color: Colors.red,
                                  size: SizeConfig.imageSizeMultiplier! * 8),
                              onPressed: () async {
                                setState(() {
                                  // cameraOn = true;
                                });
                              },
                            ))
                          ]),
                    ),
                    SizedBox(width: SizeConfig.widthMultiplier! * 1.5),
                    Container(
                        height: SizeConfig.heightMultiplier! * 15,
                        width: SizeConfig.widthMultiplier! * 30,
                        decoration: BoxDecoration(
                          color: Colors.red[100],
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Column(
                            mainAxisAlignment: MainAxisAlignment
                                .center, //Center Row contents horizontally,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Center(
                                  child: IconButton(
                                icon: Icon(Icons.add_box,
                                    color: Colors.red,
                                    size: SizeConfig.imageSizeMultiplier! * 6),
                                onPressed: () {},
                              ))
                            ]))
                  ]),
            ]));
  }
}

class Union extends StatefulWidget {
  String name1;
  String name2;
  String name3;
  String mobile;
  String address;
  Union(
      {Key? key,
      required this.name1,
      required this.name2,
      required this.name3,
      required this.mobile,
      required this.address})
      : super(key: key);

  @override
  State<Union> createState() => _UnionState();
}

class _UnionState extends State<Union> {
  TextEditingController name1 = TextEditingController();
  TextEditingController name2 = TextEditingController();
  TextEditingController name3 = TextEditingController();
  TextEditingController address = TextEditingController();
  TextEditingController mobile = TextEditingController();
  String? selectedValue;
  List<String> items = [
    'Bahre',
    'Khartom',
  ];
  String? selectedSer;
  List<String> service = ['service1', 'service2', 'service3'];
  var _Farmingtypevalue = 1;
  bool isCheck1 = false;
  bool isCheck2 = false;
  bool isCheck3 = false;
  bool isCheck4 = false;
  bool choice1 = false;
  bool choice2 = false;
  bool choice3 = false;
  bool choice4 = false;
  var _yesNovalue = 1;
  bool _passwordVisible = false;
  bool _passwordVisible1 = false;
  @override
  void initState() {
    super.initState();
    name1.text = widget.name1;
    name2.text = widget.name2;
    name3.text = widget.name3;
    address.text = widget.address;
    mobile.text = widget.mobile;
  }

  Widget build(BuildContext context) {
    return Container(
        padding: EdgeInsets.symmetric(
            horizontal: SizeConfig.widthMultiplier! * 4,
            vertical: SizeConfig.heightMultiplier! * 3),
        height: SizeConfig.heightMultiplier! * 290,
        width: SizeConfig.widthMultiplier! * 100,
        //color: Colors.red,
        child: Column(
            mainAxisAlignment:
                MainAxisAlignment.start, //Center Row contents horizontally,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              //=================name
              Row(
                mainAxisAlignment:
                    MainAxisAlignment.start, //Center Row contents horizontally,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Container(
                      // padding: EdgeInsets.only(left: SizeConfig.widthMultiplier! * 3),
                      //  color: Colors.red,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Union Name",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                      child: TextField(
                          //controller: mobile,
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: SizeConfig.textMultiplier! * 2.2,
                              fontWeight: FontWeight.normal,
                              fontFamily: 'Arial'),
                          decoration: InputDecoration(
                            hintText: 'Union Name',
                            hintStyle: TextStyle(
                                color: Color(0xffDfDfDf),
                                fontSize: SizeConfig.textMultiplier! * 2.2,
                                fontWeight: FontWeight.normal,
                                fontFamily: 'Arial'),
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Color(0xffDfDfDf)),
                            ),
                          )),
                    )),
                  ]),
              SizedBox(
                height: SizeConfig.heightMultiplier! * 2.5,
              ),
              //================registration number
              Row(
                mainAxisAlignment:
                    MainAxisAlignment.start, //Center Row contents horizontally,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.only(left: 0),
                      //  color: Colors.red,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Registartion Number",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                      child: TextField(
                          // controller: mobile,
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: SizeConfig.textMultiplier! * 2.2,
                              fontWeight: FontWeight.normal,
                              fontFamily: 'Arial'),
                          decoration: InputDecoration(
                            hintText: 'Enter the Reg. Number',
                            hintStyle: TextStyle(
                                color: Color(0xffDfDfDf),
                                fontSize: SizeConfig.textMultiplier! * 2.2,
                                fontWeight: FontWeight.normal,
                                fontFamily: 'Arial'),
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Color(0xffDfDfDf)),
                            ),
                          )),
                    )),
                  ]),
              SizedBox(
                height: SizeConfig.heightMultiplier! * 2.5,
              ),
              //================hr addreess
              Row(
                mainAxisAlignment:
                    MainAxisAlignment.start, //Center Row contents horizontally,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Container(
                      // padding: EdgeInsets.only(left: SizeConfig.widthMultiplier! * 3),
                      //  color: Colors.red,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "HR Address",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                      child: TextField(
                          // controller: mobile,
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: SizeConfig.textMultiplier! * 2.2,
                              fontWeight: FontWeight.normal,
                              fontFamily: 'Arial'),
                          decoration: InputDecoration(
                            hintText: 'Enter Address',
                            hintStyle: TextStyle(
                                color: Color(0xffDfDfDf),
                                fontSize: SizeConfig.textMultiplier! * 2.2,
                                fontWeight: FontWeight.normal,
                                fontFamily: 'Arial'),
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Color(0xffDfDfDf)),
                            ),
                          )),
                    )),
                  ]),
              SizedBox(
                height: SizeConfig.heightMultiplier! * 2.5,
              ),
              //=======farm location
              Row(
                  mainAxisAlignment: MainAxisAlignment
                      .start, //Center Row contents horizontally,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                        child: Container(
                      margin: EdgeInsets.symmetric(horizontal: 0),
                      //  color: Colors.red,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Farming Location",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Arial'),
                      ),
                    )),
                    Expanded(
                        child: Container(
                      margin: EdgeInsets.symmetric(
                          horizontal: SizeConfig.widthMultiplier! * 2),
                      //  color: Colors.red,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "No.of farmers",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                        height: SizeConfig.heightMultiplier! * 7,
                        margin: EdgeInsets.symmetric(horizontal: 0),
                        padding: EdgeInsets.only(
                            left: SizeConfig.widthMultiplier! * 5,
                            right: SizeConfig.widthMultiplier! * 5),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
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
                                  'Select',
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

                            print(selectedValue);
                          },
                          icon: RotatedBox(
                            quarterTurns: 1,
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
                    ),
                    SizedBox(width: SizeConfig.widthMultiplier! * 1.6),
                    Expanded(
                      child: InkWell(
                        child: Container(
                            height: SizeConfig.heightMultiplier! * 7,
                            margin: EdgeInsets.symmetric(
                                horizontal: SizeConfig.widthMultiplier!),
                            padding: EdgeInsets.only(
                                left: SizeConfig.widthMultiplier! * 5,
                                right: SizeConfig.widthMultiplier! * 5),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: Color(0xff707070),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment
                                  .start, //Center Row contents horizontally,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  'No. of farmer',
                                  style: TextStyle(
                                      color: Color(0xff707070),
                                      fontSize: SizeConfig.textMultiplier! * 2,
                                      fontWeight: FontWeight.normal,
                                      fontFamily: 'Arial'),
                                ),
                              ],
                            )),
                      ),
                    )
                  ]),
              //============================
              SizedBox(
                height: SizeConfig.heightMultiplier! * 2.5,
              ),
              //==================total area
              Row(
                  mainAxisAlignment: MainAxisAlignment
                      .start, //Center Row contents horizontally,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                        child: Container(
                      padding: EdgeInsets.only(left: 0),
                      //  color: Colors.red,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Total Area (Feddans)",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                      height: SizeConfig.heightMultiplier! * 6,
                      child: TextField(
                          //controller: widget.name3,
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: SizeConfig.textMultiplier! * 2.2,
                              fontWeight: FontWeight.normal,
                              fontFamily: 'Arial'),
                          decoration: InputDecoration(
                            hintText: 'Total area',
                            hintStyle: TextStyle(
                                color: Color(0xffDfDfDf),
                                fontSize: SizeConfig.textMultiplier! * 2.2,
                                fontWeight: FontWeight.normal,
                                fontFamily: 'Arial'),
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Color(0xffDfDfDf)),
                            ),
                          )),
                    )),
                  ]),
              SizedBox(
                height: SizeConfig.heightMultiplier! * 2.5,
              ),
              //=================contact 1
              Row(
                  mainAxisAlignment: MainAxisAlignment
                      .start, //Center Row contents horizontally,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                        child: Container(
                      padding: EdgeInsets.only(left: 0),
                      //  color: Colors.red,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Contact Person 1 :",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                              color: Color(0xffD5D3D3), // set border color
                              width: 1.5), // set border width
                          borderRadius: const BorderRadius.all(Radius.circular(
                              10.0)), // set rounded corner radius
                        ),
                        child: TextField(
                          textAlignVertical: TextAlignVertical.center,
                          controller: name1,
                          style: TextStyle(
                            color: Color(0xffC1C1C1),
                            fontSize: SizeConfig.textMultiplier! * 2,
                          ),
                          decoration: InputDecoration(
                            hintStyle: TextStyle(
                                color: Color(0xffC1C1C1),
                                fontSize: SizeConfig.textMultiplier! * 2,
                                fontFamily: "Arial"),
                            border: InputBorder.none,
                            hintText: "Full Name",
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
                              color: Color(0xffD5D3D3), // set border color
                              width: 1.5), // set border width
                          borderRadius: const BorderRadius.all(Radius.circular(
                              10.0)), // set rounded corner radius
                        ),
                        child: TextField(
                          textAlignVertical: TextAlignVertical.center,
                          //  controller: name1,
                          style: TextStyle(
                            color: Color(0xffC1C1C1),
                            fontSize: SizeConfig.textMultiplier! * 2,
                          ),
                          decoration: InputDecoration(
                            hintStyle: TextStyle(
                                color: Color(0xffC1C1C1),
                                fontSize: SizeConfig.textMultiplier! * 2,
                                fontFamily: "Arial"),
                            border: InputBorder.none,
                            hintText: "Jop tittle",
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
                              color: Color(0xffD5D3D3), // set border color
                              width: 1.5), // set border width
                          borderRadius: const BorderRadius.all(Radius.circular(
                              10.0)), // set rounded corner radius
                        ),
                        child: TextField(
                          textAlignVertical: TextAlignVertical.center,
                          //  controller: name1,
                          style: TextStyle(
                            color: Color(0xffC1C1C1),
                            fontSize: SizeConfig.textMultiplier! * 2,
                          ),
                          decoration: InputDecoration(
                            hintStyle: TextStyle(
                                color: Color(0xffC1C1C1),
                                fontSize: SizeConfig.textMultiplier! * 2,
                                fontFamily: "Arial"),
                            border: InputBorder.none,
                            hintText: "Contact No.",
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
                              color: Color(0xffD5D3D3), // set border color
                              width: 1.5), // set border width
                          borderRadius: const BorderRadius.all(Radius.circular(
                              10.0)), // set rounded corner radius
                        ),
                        child: TextField(
                          textAlignVertical: TextAlignVertical.center,
                          //  controller: name1,
                          style: TextStyle(
                            color: Color(0xffC1C1C1),
                            fontSize: SizeConfig.textMultiplier! * 2,
                          ),
                          decoration: InputDecoration(
                            hintStyle: TextStyle(
                                color: Color(0xffC1C1C1),
                                fontSize: SizeConfig.textMultiplier! * 2,
                                fontFamily: "Arial"),
                            border: InputBorder.none,
                            hintText: "Email Address",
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
              //==============contact2
              Row(
                  mainAxisAlignment: MainAxisAlignment
                      .start, //Center Row contents horizontally,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                        child: Container(
                      padding: EdgeInsets.only(left: 0),
                      //  color: Colors.red,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Contact Person 2 :",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                              color: Color(0xffD5D3D3), // set border color
                              width: 1.5), // set border width
                          borderRadius: const BorderRadius.all(Radius.circular(
                              10.0)), // set rounded corner radius
                        ),
                        child: TextField(
                          textAlignVertical: TextAlignVertical.center,
                          controller: name1,
                          style: TextStyle(
                            color: Color(0xffC1C1C1),
                            fontSize: SizeConfig.textMultiplier! * 2,
                          ),
                          decoration: InputDecoration(
                            hintStyle: TextStyle(
                                color: Color(0xffC1C1C1),
                                fontSize: SizeConfig.textMultiplier! * 2,
                                fontFamily: "Arial"),
                            border: InputBorder.none,
                            hintText: "Full Name",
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
                              color: Color(0xffD5D3D3), // set border color
                              width: 1.5), // set border width
                          borderRadius: const BorderRadius.all(Radius.circular(
                              10.0)), // set rounded corner radius
                        ),
                        child: TextField(
                          textAlignVertical: TextAlignVertical.center,
                          //  controller: name1,
                          style: TextStyle(
                            color: Color(0xffC1C1C1),
                            fontSize: SizeConfig.textMultiplier! * 2,
                          ),
                          decoration: InputDecoration(
                            hintStyle: TextStyle(
                                color: Color(0xffC1C1C1),
                                fontSize: SizeConfig.textMultiplier! * 2,
                                fontFamily: "Arial"),
                            border: InputBorder.none,
                            hintText: "Jop tittle",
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
                              color: Color(0xffD5D3D3), // set border color
                              width: 1.5), // set border width
                          borderRadius: const BorderRadius.all(Radius.circular(
                              10.0)), // set rounded corner radius
                        ),
                        child: TextField(
                          textAlignVertical: TextAlignVertical.center,
                          //  controller: name1,
                          style: TextStyle(
                            color: Color(0xffC1C1C1),
                            fontSize: SizeConfig.textMultiplier! * 2,
                          ),
                          decoration: InputDecoration(
                            hintStyle: TextStyle(
                                color: Color(0xffC1C1C1),
                                fontSize: SizeConfig.textMultiplier! * 2,
                                fontFamily: "Arial"),
                            border: InputBorder.none,
                            hintText: "Contact No.",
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
                              color: Color(0xffD5D3D3), // set border color
                              width: 1.5), // set border width
                          borderRadius: const BorderRadius.all(Radius.circular(
                              10.0)), // set rounded corner radius
                        ),
                        child: TextField(
                          textAlignVertical: TextAlignVertical.center,
                          //  controller: name1,
                          style: TextStyle(
                            color: Color(0xffC1C1C1),
                            fontSize: SizeConfig.textMultiplier! * 2,
                          ),
                          decoration: InputDecoration(
                            hintStyle: TextStyle(
                                color: Color(0xffC1C1C1),
                                fontSize: SizeConfig.textMultiplier! * 2,
                                fontFamily: "Arial"),
                            border: InputBorder.none,
                            hintText: "Email Address",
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
//=================farmming type
              Row(
                  mainAxisAlignment: MainAxisAlignment
                      .start, //Center Row contents horizontally,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                        child: Container(
                      padding: EdgeInsets.only(left: 0),
                      //  color: Colors.red,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Farming Type",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                            padding: EdgeInsets.symmetric(horizontal: 4),
                            alignment: Alignment.center,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment
                                  .start, //Center Row contents horizontally,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                InkWell(
                                    child: Container(
                                      width: SizeConfig.widthMultiplier! * 40,
                                      height: SizeConfig.heightMultiplier! * 8,
                                      //   color: Colors.white,
                                      margin: EdgeInsets.all(2),
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 4),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment
                                            .start, //Center Row contents horizontally,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Align(
                                            alignment: Alignment.center,
                                            child: Container(
                                              width:
                                                  SizeConfig.widthMultiplier! *
                                                      3,
                                              height:
                                                  SizeConfig.heightMultiplier! *
                                                      5,
                                              child: Radio(
                                                value: 1,
                                                groupValue: _Farmingtypevalue,
                                                activeColor: Colors.red,
                                                onChanged: (value) {
                                                  setState(() {
                                                    _Farmingtypevalue = 1;
                                                  });
                                                },
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                              width:
                                                  SizeConfig.widthMultiplier! *
                                                      2),
                                          Container(
                                            alignment: Alignment.centerLeft,
                                            width: SizeConfig.widthMultiplier! *
                                                20,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    5,
                                            child: Text(
                                              "Rainfed",
                                              style: TextStyle(
                                                  color: Colors.black,
                                                  fontSize: SizeConfig
                                                          .textMultiplier! *
                                                      2,
                                                  fontWeight: FontWeight.normal,
                                                  fontFamily: 'Arial'),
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
                                  width: SizeConfig.widthMultiplier! * 2.5,
                                ),
                                InkWell(
                                    child: Container(
                                      width: SizeConfig.widthMultiplier! * 40,
                                      height: SizeConfig.heightMultiplier! * 8,
                                      //  color: Colors.white,
                                      margin: EdgeInsets.all(2),
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 4),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment
                                            .start, //Center Row contents horizontally,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Container(
                                            width:
                                                SizeConfig.widthMultiplier! * 3,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    5,
                                            child: Radio(
                                              activeColor: Colors.red,
                                              value: 2,
                                              groupValue: _Farmingtypevalue,
                                              onChanged: (value) {
                                                setState(() {
                                                  _Farmingtypevalue = 2;
                                                });
                                              },
                                            ),
                                          ),
                                          SizedBox(
                                              width:
                                                  SizeConfig.widthMultiplier! *
                                                      2),
                                          Container(
                                            alignment: Alignment.centerLeft,
                                            width: SizeConfig.widthMultiplier! *
                                                20,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    5,
                                            child: Text(
                                              "Irrigated",
                                              style: TextStyle(
                                                  color: Colors.black,
                                                  fontSize: SizeConfig
                                                          .textMultiplier! *
                                                      2,
                                                  fontWeight: FontWeight.normal,
                                                  fontFamily: 'Arial'),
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
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Crops Farmed",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Arial'),
                      ),
                    ))
                  ]),
              SizedBox(height: SizeConfig.heightMultiplier!),
              Row(
                  mainAxisAlignment: MainAxisAlignment
                      .start, //Center Row contents horizontally,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Container(
                        //color: Colors.amber,
                        height: SizeConfig.heightMultiplier! * 8,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment
                              .start, //Center Row contents horizontally,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            InkWell(
                              child: Container(
                                  width: SizeConfig.widthMultiplier! * 40,
                                  height: SizeConfig.heightMultiplier! * 8,
                                  //  color: Colors.red,
                                  margin: EdgeInsets.all(2),
                                  padding: EdgeInsets.symmetric(horizontal: 4),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment
                                        .start, //Center Row contents horizontally,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Container(
                                        height:
                                            SizeConfig.heightMultiplier! * 5,
                                        width: SizeConfig.widthMultiplier! * 9,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            border: Border.all(
                                              color: Color(0xff707070),
                                            ),
                                            color: Colors.white),
                                        child: isCheck1
                                            ? Center(
                                                child: Icon(Icons.check),
                                              )
                                            : Center(),
                                      ),
                                      SizedBox(
                                          width: SizeConfig.widthMultiplier! *
                                              1.2),
                                      Text(
                                        "Crop1",
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    2.2,
                                            fontWeight: FontWeight.normal,
                                            fontFamily: 'Arial'),
                                      ),
                                    ],
                                  )),
                              onTap: () {
                                setState(() {
                                  isCheck1 = !isCheck1;
                                });
                              },
                            ),
                            SizedBox(
                              width: SizeConfig.widthMultiplier! * 2.5,
                            ),
                            InkWell(
                              child: Container(
                                  width: SizeConfig.widthMultiplier! * 40,
                                  height: SizeConfig.heightMultiplier! * 8,
                                  //  color: Colors.red,
                                  margin: EdgeInsets.all(2),
                                  padding: EdgeInsets.symmetric(horizontal: 4),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment
                                        .start, //Center Row contents horizontally,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Container(
                                        height:
                                            SizeConfig.heightMultiplier! * 5,
                                        width: SizeConfig.widthMultiplier! * 9,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            border: Border.all(
                                              color: Color(0xff707070),
                                            ),
                                            color: Colors.white),
                                        child: isCheck2
                                            ? Center(
                                                child: Icon(Icons.check),
                                              )
                                            : Center(),
                                      ),
                                      SizedBox(
                                          width: SizeConfig.widthMultiplier! *
                                              1.2),
                                      Text(
                                        "Crop2",
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    2.2,
                                            fontWeight: FontWeight.normal,
                                            fontFamily: 'Arial'),
                                      ),
                                    ],
                                  )),
                              onTap: () {
                                setState(() {
                                  isCheck2 = !isCheck2;
                                });
                              },
                            ),
                          ],
                        ),
                      ),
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
                        height: SizeConfig.heightMultiplier! * 8,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment
                              .start, //Center Row contents horizontally,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            InkWell(
                              child: Container(
                                  width: SizeConfig.widthMultiplier! * 40,
                                  height: SizeConfig.heightMultiplier! * 8,
                                  //  color: Colors.red,
                                  margin: EdgeInsets.all(2),
                                  padding: EdgeInsets.symmetric(horizontal: 4),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment
                                        .start, //Center Row contents horizontally,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Container(
                                        height:
                                            SizeConfig.heightMultiplier! * 5,
                                        width: SizeConfig.widthMultiplier! * 9,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            border: Border.all(
                                              color: Color(0xff707070),
                                            ),
                                            color: Colors.white),
                                        child: isCheck3
                                            ? Center(
                                                child: Icon(Icons.check),
                                              )
                                            : Center(),
                                      ),
                                      SizedBox(
                                          width: SizeConfig.widthMultiplier! *
                                              1.2),
                                      Text(
                                        "Crop3",
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    2.2,
                                            fontWeight: FontWeight.normal,
                                            fontFamily: 'Arial'),
                                      ),
                                    ],
                                  )),
                              onTap: () {
                                setState(() {
                                  isCheck3 = !isCheck3;
                                });
                              },
                            ),
                            SizedBox(
                              width: SizeConfig.widthMultiplier! * 2.5,
                            ),
                            InkWell(
                              child: Container(
                                  width: SizeConfig.widthMultiplier! * 40,
                                  height: SizeConfig.heightMultiplier! * 8,
                                  //  color: Colors.red,
                                  margin: EdgeInsets.all(2),
                                  padding: EdgeInsets.symmetric(horizontal: 4),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment
                                        .start, //Center Row contents horizontally,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Container(
                                        height:
                                            SizeConfig.heightMultiplier! * 5,
                                        width: SizeConfig.widthMultiplier! * 9,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            border: Border.all(
                                              color: Color(0xff707070),
                                            ),
                                            color: Colors.white),
                                        child: isCheck4
                                            ? Center(
                                                child: Icon(Icons.check),
                                              )
                                            : Center(),
                                      ),
                                      SizedBox(
                                          width: SizeConfig.widthMultiplier! *
                                              1.2),
                                      Text(
                                        "Crop4",
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    2.2,
                                            fontWeight: FontWeight.normal,
                                            fontFamily: 'Arial'),
                                      ),
                                    ],
                                  )),
                              onTap: () {
                                setState(() {
                                  isCheck4 = !isCheck4;
                                });
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ]),

              SizedBox(
                height: SizeConfig.heightMultiplier! * 2.5,
              ),
              //===============  "Have you previously been a customer of MSE?"
              Row(
                  mainAxisAlignment: MainAxisAlignment
                      .start, //Center Row contents horizontally,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                        child: Container(
                      padding: EdgeInsets.only(left: 0),
                      //  color: Colors.red,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Have you previously been a customer of MSE?",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                            padding: EdgeInsets.symmetric(horizontal: 4),
                            alignment: Alignment.center,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment
                                  .start, //Center Row contents horizontally,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                InkWell(
                                    child: Container(
                                      width: SizeConfig.widthMultiplier! * 40,
                                      height: SizeConfig.heightMultiplier! * 8,
                                      //  color: Colors.white,
                                      margin: EdgeInsets.all(2),
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 4),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment
                                            .start, //Center Row contents horizontally,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Align(
                                            alignment: Alignment.center,
                                            child: Container(
                                              width:
                                                  SizeConfig.widthMultiplier! *
                                                      3,
                                              height:
                                                  SizeConfig.heightMultiplier! *
                                                      5,
                                              child: Radio(
                                                value: 1,
                                                groupValue: _yesNovalue,
                                                activeColor: Colors.red,
                                                onChanged: (value) {
                                                  setState(() {
                                                    _yesNovalue = 1;
                                                  });
                                                },
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                              width:
                                                  SizeConfig.widthMultiplier! *
                                                      2),
                                          Container(
                                            alignment: Alignment.centerLeft,
                                            width: SizeConfig.widthMultiplier! *
                                                20,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    5,
                                            child: Text(
                                              "Yes",
                                              style: TextStyle(
                                                  color: Colors.black,
                                                  fontSize: SizeConfig
                                                          .textMultiplier! *
                                                      2,
                                                  fontWeight: FontWeight.normal,
                                                  fontFamily: 'Arial'),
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
                                  width: SizeConfig.widthMultiplier! * 2.5,
                                ),
                                InkWell(
                                    child: Container(
                                      width: SizeConfig.widthMultiplier! * 40,
                                      height: SizeConfig.heightMultiplier! * 8,
//color: Colors.white,
                                      margin: EdgeInsets.all(2),
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 4),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment
                                            .start, //Center Row contents horizontally,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Container(
                                            width:
                                                SizeConfig.widthMultiplier! * 3,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    5,
                                            child: Radio(
                                              activeColor: Colors.red,
                                              value: 2,
                                              groupValue: _yesNovalue,
                                              onChanged: (value) {
                                                setState(() {
                                                  _yesNovalue = 2;
                                                });
                                              },
                                            ),
                                          ),
                                          SizedBox(
                                              width:
                                                  SizeConfig.widthMultiplier! *
                                                      2),
                                          Container(
                                            alignment: Alignment.centerLeft,
                                            width: SizeConfig.widthMultiplier! *
                                                20,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    5,
                                            child: Text(
                                              "No",
                                              style: TextStyle(
                                                  color: Colors.black,
                                                  fontSize: SizeConfig
                                                          .textMultiplier! *
                                                      2,
                                                  fontWeight: FontWeight.normal,
                                                  fontFamily: 'Arial'),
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
              //==================="What MSE service/products are  you intrest in ?"
              Row(
                  mainAxisAlignment: MainAxisAlignment
                      .start, //Center Row contents horizontally,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                        child: Container(
                      padding: EdgeInsets.only(left: 0),
                      //  color: Colors.red,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "What MSE service/products are  you intrest in ?",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                        //color: Colors.amber,
                        height: SizeConfig.heightMultiplier! * 8,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment
                              .start, //Center Row contents horizontally,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            InkWell(
                              child: Container(
                                  width: SizeConfig.widthMultiplier! * 40,
                                  height: SizeConfig.heightMultiplier! * 8,
                                  //  color: Colors.red,
                                  margin: EdgeInsets.all(2),
                                  padding: EdgeInsets.symmetric(horizontal: 4),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment
                                        .start, //Center Row contents horizontally,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Container(
                                        height:
                                            SizeConfig.heightMultiplier! * 5,
                                        width: SizeConfig.widthMultiplier! * 9,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            border: Border.all(
                                              color: Color(0xff707070),
                                            ),
                                            color: Colors.white),
                                        child: choice1
                                            ? Center(
                                                child: Icon(Icons.check),
                                              )
                                            : Center(),
                                      ),
                                      SizedBox(
                                          width: SizeConfig.widthMultiplier! *
                                              1.2),
                                      Text(
                                        "Choice 1",
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    2.2,
                                            fontWeight: FontWeight.normal,
                                            fontFamily: 'Arial'),
                                      ),
                                    ],
                                  )),
                              onTap: () {
                                setState(() {
                                  choice1 = !choice1;
                                });
                              },
                            ),
                            SizedBox(
                              width: SizeConfig.widthMultiplier! * 2.5,
                            ),
                            InkWell(
                              child: Container(
                                  width: SizeConfig.widthMultiplier! * 40,
                                  height: SizeConfig.heightMultiplier! * 8,
                                  //  color: Colors.red,
                                  margin: EdgeInsets.all(2),
                                  padding: EdgeInsets.symmetric(horizontal: 4),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment
                                        .start, //Center Row contents horizontally,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Container(
                                        height:
                                            SizeConfig.heightMultiplier! * 5,
                                        width: SizeConfig.widthMultiplier! * 9,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            border: Border.all(
                                              color: Color(0xff707070),
                                            ),
                                            color: Colors.white),
                                        child: choice2
                                            ? Center(
                                                child: Icon(Icons.check),
                                              )
                                            : Center(),
                                      ),
                                      SizedBox(
                                          width: SizeConfig.widthMultiplier! *
                                              1.2),
                                      Text(
                                        "Choice 2",
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    2.2,
                                            fontWeight: FontWeight.normal,
                                            fontFamily: 'Arial'),
                                      ),
                                    ],
                                  )),
                              onTap: () {
                                setState(() {
                                  choice2 = !choice2;
                                });
                              },
                            ),
                          ],
                        ),
                      ),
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
                        height: SizeConfig.heightMultiplier! * 8,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment
                              .start, //Center Row contents horizontally,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            InkWell(
                              child: Container(
                                  width: SizeConfig.widthMultiplier! * 40,
                                  height: SizeConfig.heightMultiplier! * 8,
                                  //  color: Colors.red,
                                  margin: EdgeInsets.all(2),
                                  padding: EdgeInsets.symmetric(horizontal: 4),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment
                                        .start, //Center Row contents horizontally,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Container(
                                        height:
                                            SizeConfig.heightMultiplier! * 5,
                                        width: SizeConfig.widthMultiplier! * 9,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            border: Border.all(
                                              color: Color(0xff707070),
                                            ),
                                            color: Colors.white),
                                        child: choice3
                                            ? Center(
                                                child: Icon(Icons.check),
                                              )
                                            : Center(),
                                      ),
                                      SizedBox(
                                          width: SizeConfig.widthMultiplier! *
                                              1.2),
                                      Text(
                                        "Choice 3",
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    2.2,
                                            fontWeight: FontWeight.normal,
                                            fontFamily: 'Arial'),
                                      ),
                                    ],
                                  )),
                              onTap: () {
                                setState(() {
                                  choice3 = !choice3;
                                });
                              },
                            ),
                            SizedBox(
                              width: SizeConfig.widthMultiplier! * 2.5,
                            ),
                            InkWell(
                              child: Container(
                                  width: SizeConfig.widthMultiplier! * 40,
                                  height: SizeConfig.heightMultiplier! * 8,
                                  //  color: Colors.red,
                                  margin: EdgeInsets.all(2),
                                  padding: EdgeInsets.symmetric(horizontal: 4),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment
                                        .start, //Center Row contents horizontally,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Container(
                                        height:
                                            SizeConfig.heightMultiplier! * 5,
                                        width: SizeConfig.widthMultiplier! * 9,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            border: Border.all(
                                              color: Color(0xff707070),
                                            ),
                                            color: Colors.white),
                                        child: choice4
                                            ? Center(
                                                child: Icon(Icons.check),
                                              )
                                            : Center(),
                                      ),
                                      SizedBox(
                                          width: SizeConfig.widthMultiplier! *
                                              1.2),
                                      Text(
                                        "Choice 4",
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    2.2,
                                            fontWeight: FontWeight.normal,
                                            fontFamily: 'Arial'),
                                      ),
                                    ],
                                  )),
                              onTap: () {
                                setState(() {
                                  choice4 = !choice4;
                                });
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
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
                      padding: EdgeInsets.only(left: 0),
                      //  color: Colors.red,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Enter your password :",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                      child: TextField(
                          //controller: mobile,
                          obscureText: !_passwordVisible,
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: SizeConfig.textMultiplier! * 2.2,
                              fontWeight: FontWeight.normal,
                              fontFamily: 'Arial'),
                          decoration: InputDecoration(
                            suffixIcon: IconButton(
                              //  padding: const EdgeInsets.only(bottom: 30),
                              icon: Icon(
                                  _passwordVisible
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined,
                                  color: const Color(0xff868686),
                                  size: SizeConfig.imageSizeMultiplier! * 5),
                              onPressed: () {
                                setState(() {
                                  _passwordVisible = !_passwordVisible;
                                });
                              },
                            ),
                            hintText: 'Password',
                            hintStyle: TextStyle(
                                color: Color(0xffDfDfDf),
                                fontSize: SizeConfig.textMultiplier! * 2.2,
                                fontWeight: FontWeight.normal,
                                fontFamily: 'Arial'),
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Color(0xffDfDfDf)),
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
                      child: TextField(
                          //controller: mobile,
                          obscureText: !_passwordVisible1,
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: SizeConfig.textMultiplier! * 2.2,
                              fontWeight: FontWeight.normal,
                              fontFamily: 'Arial'),
                          decoration: InputDecoration(
                            suffixIcon: IconButton(
                              //  padding: const EdgeInsets.only(bottom: 30),
                              icon: Icon(
                                  _passwordVisible1
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined,
                                  color: const Color(0xff868686),
                                  size: SizeConfig.imageSizeMultiplier! * 5),
                              onPressed: () {
                                setState(() {
                                  _passwordVisible1 = !_passwordVisible1;
                                });
                              },
                            ),
                            hintText: 'Password',
                            hintStyle: TextStyle(
                                color: Color(0xffDfDfDf),
                                fontSize: SizeConfig.textMultiplier! * 2.2,
                                fontWeight: FontWeight.normal,
                                fontFamily: 'Arial'),
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Color(0xffDfDfDf)),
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
                      padding: EdgeInsets.only(left: 0),
                      //  color: Colors.red,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Upload your profile image(Optional)",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                  children: [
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
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            // cameraOn
                            //  ? Demo()
                            //  :
                            Center(
                                child: IconButton(
                              icon: Icon(Icons.camera_alt_outlined,
                                  color: Colors.red,
                                  size: SizeConfig.imageSizeMultiplier! * 8),
                              onPressed: () async {
                                setState(() {
                                  // cameraOn = true;
                                });
                              },
                            ))
                          ]),
                    ),
                    SizedBox(width: SizeConfig.widthMultiplier! * 1.5),
                    Container(
                        height: SizeConfig.heightMultiplier! * 15,
                        width: SizeConfig.widthMultiplier! * 30,
                        decoration: BoxDecoration(
                          color: Colors.red[100],
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Column(
                            mainAxisAlignment: MainAxisAlignment
                                .center, //Center Row contents horizontally,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Center(
                                  child: IconButton(
                                icon: Icon(Icons.add_box,
                                    color: Colors.red,
                                    size: SizeConfig.imageSizeMultiplier! * 6),
                                onPressed: () {},
                              ))
                            ]))
                  ]),
            ]));
  }
}

//===========================================================
class Farmer extends StatefulWidget {
  String name1;
  String name2;
  String name3;
  String mobile;
  String address;

  Farmer(
      {Key? key,
      required this.name1,
      required this.name2,
      required this.name3,
      required this.mobile,
      required this.address})
      : super(key: key);

  @override
  State<Farmer> createState() => _FarmerState();
}

class _FarmerState extends State<Farmer> {
  TextEditingController name1 = TextEditingController();
  TextEditingController name2 = TextEditingController();
  TextEditingController name3 = TextEditingController();
  TextEditingController address = TextEditingController();
  TextEditingController mobile = TextEditingController();
  String? selectedValue;
  List<String> items = [
    'Male',
    'Female',
  ];
  String? selectedEducation;
  List<String> education = [
    'No formal education',
    'Elementary school completed',
    'Bachelor\'s degree'
  ];
  bool isCheck1 = false;
  bool isCheck2 = false;
  bool isCheck3 = false;
  bool isCheck4 = false;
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
        firstDate: DateTime(2015, 8),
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
    print(address.text.length);
  }

  Widget build(BuildContext context) {
    return Container(
        padding: EdgeInsets.symmetric(
            horizontal: SizeConfig.widthMultiplier! * 4,
            vertical: SizeConfig.heightMultiplier! * 4),
        height: SizeConfig.heightMultiplier! * 270,
        width: SizeConfig.widthMultiplier! * 100,
        //color: Colors.red,
        child: Column(
            mainAxisAlignment:
                MainAxisAlignment.start, //Center Row contents horizontally,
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
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Continuous registration as a farmer",
                        style: TextStyle(
                            color: Colors.red,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "First Name / Second Name / Third / Last",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                            height: SizeConfig.heightMultiplier! * 8,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment
                                  .start, //Center Row contents horizontally,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Container(
                                  width: SizeConfig.widthMultiplier! * 40,
                                  margin: EdgeInsets.symmetric(
                                      horizontal:
                                          SizeConfig.widthMultiplier! * 1.5),
                                  child: TextFormField(
                                      controller: name1,
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontSize:
                                              SizeConfig.textMultiplier! * 2.2,
                                          fontWeight: FontWeight.normal,
                                          fontFamily: 'Arial'),
                                      decoration: InputDecoration(
                                        hintText: 'First Name',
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
                                ),
                                SizedBox(
                                  width: SizeConfig.widthMultiplier! * 2.5,
                                ),
                                Container(
                                  width: SizeConfig.widthMultiplier! * 40,
                                  margin: EdgeInsets.symmetric(
                                      horizontal:
                                          SizeConfig.widthMultiplier! * 1.5),
                                  child: TextFormField(
                                      controller: name2,
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontSize:
                                              SizeConfig.textMultiplier! * 2.2,
                                          fontWeight: FontWeight.normal,
                                          fontFamily: 'Arial'),
                                      decoration: InputDecoration(
                                        hintText: 'Second Name',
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
                                ),
                              ],
                            ))),
                  ]),
              Row(
                  mainAxisAlignment: MainAxisAlignment
                      .start, //Center Row contents horizontally,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                        child: Container(
                            // color: Colors.amber,
                            height: SizeConfig.heightMultiplier! * 8,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment
                                  .start, //Center Row contents horizontally,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Container(
                                  width: SizeConfig.widthMultiplier! * 40,
                                  margin: EdgeInsets.symmetric(
                                      horizontal:
                                          SizeConfig.widthMultiplier! * 1.5),
                                  child: TextFormField(
                                      controller: name3,
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontSize:
                                              SizeConfig.textMultiplier! * 2.2,
                                          fontWeight: FontWeight.normal,
                                          fontFamily: 'Arial'),
                                      decoration: InputDecoration(
                                        hintText: 'Third Name',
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
                                ),
                                SizedBox(
                                  width: SizeConfig.widthMultiplier! * 2.5,
                                ),
                                Container(
                                  width: SizeConfig.widthMultiplier! * 40,
                                  margin: EdgeInsets.symmetric(
                                      horizontal:
                                          SizeConfig.widthMultiplier! * 1.5),
                                  child: TextFormField(
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontSize:
                                              SizeConfig.textMultiplier! * 2.2,
                                          fontWeight: FontWeight.normal,
                                          fontFamily: 'Arial'),
                                      decoration: InputDecoration(
                                        hintText: 'Fourth Name',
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
                      margin: EdgeInsets.symmetric(
                          horizontal: SizeConfig.widthMultiplier! * 2),
                      //  color: Colors.red,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Gender",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Arial'),
                      ),
                    )),
                    Expanded(
                        child: Container(
                      margin: EdgeInsets.symmetric(
                          horizontal: SizeConfig.widthMultiplier! * 2),
                      //  color: Colors.red,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "DOB",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                        height: SizeConfig.heightMultiplier! * 7,
                        margin: EdgeInsets.symmetric(
                            horizontal: SizeConfig.widthMultiplier!),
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
                                  'Gender',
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

                            print(selectedValue);
                          },
                          icon: RotatedBox(
                            quarterTurns: 1,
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
                    ),
                    SizedBox(width: SizeConfig.widthMultiplier! * 1.6),
                    Expanded(
                      child: InkWell(
                        child: Container(
                            height: SizeConfig.heightMultiplier! * 7,
                            margin: EdgeInsets.symmetric(
                                horizontal: SizeConfig.widthMultiplier!),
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
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment
                                  .start, //Center Row contents horizontally,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  _Datecontroller.text.length == 0
                                      ? "Date"
                                      : _Datecontroller.text,
                                  style: TextStyle(
                                      color: Color(0xff707070),
                                      fontSize: SizeConfig.textMultiplier! * 2,
                                      fontWeight: FontWeight.normal,
                                      fontFamily: 'Arial'),
                                ),
                                Spacer(),
                                Icon(
                                  Icons.calendar_today_outlined,
                                  size: SizeConfig.imageSizeMultiplier! * 5,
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
                height: SizeConfig.heightMultiplier! * 2.2,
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
                        "Mobile Number",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                      height: SizeConfig.heightMultiplier! * 6,
                      child: TextFormField(
                          controller: mobile,
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: SizeConfig.textMultiplier! * 2.2,
                              fontWeight: FontWeight.normal,
                              fontFamily: 'Arial'),
                          decoration: InputDecoration(
                            hintText: '+249',
                            hintStyle: TextStyle(
                                color: Color(0xffDfDfDf),
                                fontSize: SizeConfig.textMultiplier! * 2.2,
                                fontWeight: FontWeight.normal,
                                fontFamily: 'Arial'),
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Color(0xffDfDfDf)),
                            ),
                          )),
                    )),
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
                      padding: EdgeInsets.only(
                          left: SizeConfig.widthMultiplier! * 2.5),
                      //  color: Colors.red,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Alternative Number",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                      height: SizeConfig.heightMultiplier! * 6,
                      child: TextFormField(
                          // controller: widget.name3,
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: SizeConfig.textMultiplier! * 2.2,
                              fontWeight: FontWeight.normal,
                              fontFamily: 'Arial'),
                          decoration: InputDecoration(
                            hintText: '+249',
                            hintStyle: TextStyle(
                                color: Color(0xffDfDfDf),
                                fontSize: SizeConfig.textMultiplier! * 2.2,
                                fontWeight: FontWeight.normal,
                                fontFamily: 'Arial'),
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Color(0xffDfDfDf)),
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
                          left: SizeConfig.widthMultiplier! * 2.5),
                      //  color: Colors.red,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Educational Level",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                        height: SizeConfig.heightMultiplier! * 7,
                        margin: EdgeInsets.only(
                            right: SizeConfig.widthMultiplier! * 3),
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
                                  'Select',
                                  style: TextStyle(
                                      color: Color(0xff707070),
                                      fontSize: SizeConfig.textMultiplier! * 2,
                                      fontWeight: FontWeight.normal),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                          items: education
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
                          value: selectedEducation,
                          onChanged: (value) {
                            setState(() {
                              selectedEducation = value as String;
                            });

                            print(selectedEducation);
                          },
                          icon: RotatedBox(
                            quarterTurns: 1,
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
                          left: SizeConfig.widthMultiplier! * 2.5),
                      //  color: Colors.red,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Residential Address",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                      height: SizeConfig.heightMultiplier! * 6,
                      child: TextFormField(
                          controller: address,
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: SizeConfig.textMultiplier! * 2.2,
                              fontWeight: FontWeight.normal,
                              fontFamily: 'Arial'),
                          decoration: InputDecoration(
                            hintText: address.text.length > 2
                                ? address.text
                                : 'Address Line 1',
                            hintStyle: TextStyle(
                                color: Color(0xffDfDfDf),
                                fontSize: SizeConfig.textMultiplier! * 2.2,
                                fontWeight: FontWeight.normal,
                                fontFamily: 'Arial'),
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Color(0xffDfDfDf)),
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
                          right: SizeConfig.widthMultiplier! * 2),
                      height: SizeConfig.heightMultiplier! * 6,
                      child: TextFormField(
                          // controller: widget.name3,
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: SizeConfig.textMultiplier! * 2.2,
                              fontWeight: FontWeight.normal,
                              fontFamily: 'Arial'),
                          decoration: InputDecoration(
                            hintText: 'Address Line 2',
                            hintStyle: TextStyle(
                                color: Color(0xffDfDfDf),
                                fontSize: SizeConfig.textMultiplier! * 2.2,
                                fontWeight: FontWeight.normal,
                                fontFamily: 'Arial'),
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Color(0xffDfDfDf)),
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
                          left: SizeConfig.widthMultiplier! * 2.5),
                      //  color: Colors.red,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "City",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                      height: SizeConfig.heightMultiplier! * 6,
                      child: TextFormField(
                          //controller: widget.name3,
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: SizeConfig.textMultiplier! * 2.2,
                              fontWeight: FontWeight.normal,
                              fontFamily: 'Arial'),
                          decoration: InputDecoration(
                            hintText: 'Your City',
                            hintStyle: TextStyle(
                                color: Color(0xffDfDfDf),
                                fontSize: SizeConfig.textMultiplier! * 2.2,
                                fontWeight: FontWeight.normal,
                                fontFamily: 'Arial'),
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Color(0xffDfDfDf)),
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
                          left: SizeConfig.widthMultiplier! * 2.5),
                      //  color: Colors.red,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "State",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                        height: SizeConfig.heightMultiplier! * 7,
                        margin: EdgeInsets.only(
                            right: SizeConfig.widthMultiplier! * 3),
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
                                  'Select',
                                  style: TextStyle(
                                      color: Color(0xff707070),
                                      fontSize: SizeConfig.textMultiplier! * 2,
                                      fontWeight: FontWeight.normal),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                          items: null,
                          value: selectedEducation,
                          onChanged: (value) {
                            setState(() {
                              selectedEducation = value as String;
                            });

                            print(selectedEducation);
                          },
                          icon: RotatedBox(
                            quarterTurns: 1,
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
                          left: SizeConfig.widthMultiplier! * 2.5),
                      //  color: Colors.red,
                      alignment: Alignment.centerLeft,
                      child: RichText(
                        text: TextSpan(
                          text: "Email ",
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: SizeConfig.textMultiplier! * 2.2,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Arial'),
                          children: <TextSpan>[
                            TextSpan(
                              text: "(optional)",
                              style: TextStyle(
                                  color: Colors.red,
                                  fontSize: SizeConfig.textMultiplier! * 2,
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
                          right: SizeConfig.widthMultiplier! * 2),
                      height: SizeConfig.heightMultiplier! * 6,
                      child: TextFormField(
                          // controller: address,
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: SizeConfig.textMultiplier! * 2.2,
                              fontWeight: FontWeight.normal,
                              fontFamily: 'Arial'),
                          decoration: InputDecoration(
                            hintText: 'Enter your mail',
                            hintStyle: TextStyle(
                                color: Color(0xffDfDfDf),
                                fontSize: SizeConfig.textMultiplier! * 2.2,
                                fontWeight: FontWeight.normal,
                                fontFamily: 'Arial'),
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Color(0xffDfDfDf)),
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
                          left: SizeConfig.widthMultiplier! * 2.5),
                      //  color: Colors.red,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Farm Size",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                      height: SizeConfig.heightMultiplier! * 6,
                      child: TextFormField(
                          //  controller: widget.name3,
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: SizeConfig.textMultiplier! * 2.2,
                              fontWeight: FontWeight.normal,
                              fontFamily: 'Arial'),
                          decoration: InputDecoration(
                            hintText: 'Enter the Number',
                            hintStyle: TextStyle(
                                color: Color(0xffDfDfDf),
                                fontSize: SizeConfig.textMultiplier! * 2.2,
                                fontWeight: FontWeight.normal,
                                fontFamily: 'Arial'),
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Color(0xffDfDfDf)),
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
                          left: SizeConfig.widthMultiplier! * 2.5),
                      //  color: Colors.red,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Farm Location",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                            height: SizeConfig.heightMultiplier! * 6,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment
                                  .start, //Center Row contents horizontally,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Container(
                                  width: SizeConfig.widthMultiplier! * 40,
                                  margin: EdgeInsets.symmetric(
                                      horizontal:
                                          SizeConfig.widthMultiplier! * 1.5),
                                  child: TextFormField(
                                      //  controller: widget.name1,
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontSize:
                                              SizeConfig.textMultiplier! * 2.2,
                                          fontWeight: FontWeight.normal,
                                          fontFamily: 'Arial'),
                                      decoration: InputDecoration(
                                        hintText: 'Area',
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
                                ),
                                SizedBox(
                                  width: SizeConfig.widthMultiplier! * 2.5,
                                ),
                                Container(
                                  width: SizeConfig.widthMultiplier! * 40,
                                  margin: EdgeInsets.symmetric(
                                      horizontal:
                                          SizeConfig.widthMultiplier! * 1.5),
                                  child: TextFormField(
                                      // controller: widget.name2,
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontSize:
                                              SizeConfig.textMultiplier! * 2.2,
                                          fontWeight: FontWeight.normal,
                                          fontFamily: 'Arial'),
                                      decoration: InputDecoration(
                                        hintText: 'State',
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
                          left: SizeConfig.widthMultiplier! * 2.5),
                      //  color: Colors.red,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Crops Farmed",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Arial'),
                      ),
                    ))
                  ]),
              SizedBox(height: SizeConfig.heightMultiplier!),
              Row(
                  mainAxisAlignment: MainAxisAlignment
                      .start, //Center Row contents horizontally,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Container(
                        //color: Colors.amber,
                        height: SizeConfig.heightMultiplier! * 8,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment
                              .start, //Center Row contents horizontally,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            InkWell(
                              child: Container(
                                  width: SizeConfig.widthMultiplier! * 40,
                                  height: SizeConfig.heightMultiplier! * 8,
                                  //  color: Colors.red,
                                  margin: EdgeInsets.all(2),
                                  padding: EdgeInsets.symmetric(horizontal: 4),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment
                                        .start, //Center Row contents horizontally,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Container(
                                        height:
                                            SizeConfig.heightMultiplier! * 5,
                                        width: SizeConfig.widthMultiplier! * 9,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            border: Border.all(
                                              color: Color(0xff707070),
                                            ),
                                            color: Colors.white),
                                        child: isCheck1
                                            ? Center(
                                                child: Icon(Icons.check),
                                              )
                                            : Center(),
                                      ),
                                      SizedBox(
                                          width: SizeConfig.widthMultiplier! *
                                              1.2),
                                      Text(
                                        "Crop1",
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    2.2,
                                            fontWeight: FontWeight.normal,
                                            fontFamily: 'Arial'),
                                      ),
                                    ],
                                  )),
                              onTap: () {
                                setState(() {
                                  isCheck1 = !isCheck1;
                                });
                              },
                            ),
                            SizedBox(
                              width: SizeConfig.widthMultiplier! * 2.5,
                            ),
                            InkWell(
                              child: Container(
                                  width: SizeConfig.widthMultiplier! * 40,
                                  height: SizeConfig.heightMultiplier! * 8,
                                  //  color: Colors.red,
                                  margin: EdgeInsets.all(2),
                                  padding: EdgeInsets.symmetric(horizontal: 4),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment
                                        .start, //Center Row contents horizontally,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Container(
                                        height:
                                            SizeConfig.heightMultiplier! * 5,
                                        width: SizeConfig.widthMultiplier! * 9,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            border: Border.all(
                                              color: Color(0xff707070),
                                            ),
                                            color: Colors.white),
                                        child: isCheck2
                                            ? Center(
                                                child: Icon(Icons.check),
                                              )
                                            : Center(),
                                      ),
                                      SizedBox(
                                          width: SizeConfig.widthMultiplier! *
                                              1.2),
                                      Text(
                                        "Crop2",
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    2.2,
                                            fontWeight: FontWeight.normal,
                                            fontFamily: 'Arial'),
                                      ),
                                    ],
                                  )),
                              onTap: () {
                                setState(() {
                                  isCheck2 = !isCheck2;
                                });
                              },
                            ),
                          ],
                        ),
                      ),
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
                        height: SizeConfig.heightMultiplier! * 8,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment
                              .start, //Center Row contents horizontally,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            InkWell(
                              child: Container(
                                  width: SizeConfig.widthMultiplier! * 40,
                                  height: SizeConfig.heightMultiplier! * 8,
                                  //  color: Colors.red,
                                  margin: EdgeInsets.all(2),
                                  padding: EdgeInsets.symmetric(horizontal: 4),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment
                                        .start, //Center Row contents horizontally,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Container(
                                        height:
                                            SizeConfig.heightMultiplier! * 5,
                                        width: SizeConfig.widthMultiplier! * 9,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            border: Border.all(
                                              color: Color(0xff707070),
                                            ),
                                            color: Colors.white),
                                        child: isCheck3
                                            ? Center(
                                                child: Icon(Icons.check),
                                              )
                                            : Center(),
                                      ),
                                      SizedBox(
                                          width: SizeConfig.widthMultiplier! *
                                              1.2),
                                      Text(
                                        "Crop3",
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    2.2,
                                            fontWeight: FontWeight.normal,
                                            fontFamily: 'Arial'),
                                      ),
                                    ],
                                  )),
                              onTap: () {
                                setState(() {
                                  isCheck3 = !isCheck3;
                                });
                              },
                            ),
                            SizedBox(
                              width: SizeConfig.widthMultiplier! * 2.5,
                            ),
                            InkWell(
                              child: Container(
                                  width: SizeConfig.widthMultiplier! * 40,
                                  height: SizeConfig.heightMultiplier! * 8,
                                  //  color: Colors.red,
                                  margin: EdgeInsets.all(2),
                                  padding: EdgeInsets.symmetric(horizontal: 4),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment
                                        .start, //Center Row contents horizontally,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Container(
                                        height:
                                            SizeConfig.heightMultiplier! * 5,
                                        width: SizeConfig.widthMultiplier! * 9,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            border: Border.all(
                                              color: Color(0xff707070),
                                            ),
                                            color: Colors.white),
                                        child: isCheck4
                                            ? Center(
                                                child: Icon(Icons.check),
                                              )
                                            : Center(),
                                      ),
                                      SizedBox(
                                          width: SizeConfig.widthMultiplier! *
                                              1.2),
                                      Text(
                                        "Crop4",
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    2.2,
                                            fontWeight: FontWeight.normal,
                                            fontFamily: 'Arial'),
                                      ),
                                    ],
                                  )),
                              onTap: () {
                                setState(() {
                                  isCheck4 = !isCheck4;
                                });
                              },
                            ),
                          ],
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
                          left: SizeConfig.widthMultiplier! * 2.5),
                      //  color: Colors.red,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Farming type",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                            padding: EdgeInsets.symmetric(horizontal: 4),
                            alignment: Alignment.center,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment
                                  .start, //Center Row contents horizontally,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                InkWell(
                                    child: Container(
                                      width: SizeConfig.widthMultiplier! * 40,
                                      height: SizeConfig.heightMultiplier! * 8,
                                      //   color: Colors.white,
                                      margin: EdgeInsets.all(2),
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 4),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment
                                            .start, //Center Row contents horizontally,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Align(
                                            alignment: Alignment.center,
                                            child: Container(
                                              width:
                                                  SizeConfig.widthMultiplier! *
                                                      3,
                                              height:
                                                  SizeConfig.heightMultiplier! *
                                                      5,
                                              child: Radio(
                                                value: 1,
                                                groupValue: _Farmingtypevalue,
                                                activeColor: Colors.red,
                                                onChanged: (value) {
                                                  setState(() {
                                                    _Farmingtypevalue = 1;
                                                  });
                                                },
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                              width:
                                                  SizeConfig.widthMultiplier! *
                                                      2),
                                          Container(
                                            alignment: Alignment.centerLeft,
                                            width: SizeConfig.widthMultiplier! *
                                                20,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    5,
                                            child: Text(
                                              "Rainfed",
                                              style: TextStyle(
                                                  color: Colors.black,
                                                  fontSize: SizeConfig
                                                          .textMultiplier! *
                                                      2,
                                                  fontWeight: FontWeight.normal,
                                                  fontFamily: 'Arial'),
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
                                  width: SizeConfig.widthMultiplier! * 2.5,
                                ),
                                InkWell(
                                    child: Container(
                                      width: SizeConfig.widthMultiplier! * 40,
                                      height: SizeConfig.heightMultiplier! * 8,
                                      //  color: Colors.white,
                                      margin: EdgeInsets.all(2),
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 4),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment
                                            .start, //Center Row contents horizontally,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Container(
                                            width:
                                                SizeConfig.widthMultiplier! * 3,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    5,
                                            child: Radio(
                                              activeColor: Colors.red,
                                              value: 2,
                                              groupValue: _Farmingtypevalue,
                                              onChanged: (value) {
                                                setState(() {
                                                  _Farmingtypevalue = 2;
                                                });
                                              },
                                            ),
                                          ),
                                          SizedBox(
                                              width:
                                                  SizeConfig.widthMultiplier! *
                                                      2),
                                          Container(
                                            alignment: Alignment.centerLeft,
                                            width: SizeConfig.widthMultiplier! *
                                                20,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    5,
                                            child: Text(
                                              "Irrigated",
                                              style: TextStyle(
                                                  color: Colors.black,
                                                  fontSize: SizeConfig
                                                          .textMultiplier! *
                                                      2,
                                                  fontWeight: FontWeight.normal,
                                                  fontFamily: 'Arial'),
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
                          left: SizeConfig.widthMultiplier! * 2.5),
                      //  color: Colors.red,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Are you a member of a farmer’s association/union?",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                            padding: EdgeInsets.symmetric(horizontal: 4),
                            alignment: Alignment.center,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment
                                  .start, //Center Row contents horizontally,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                InkWell(
                                    child: Container(
                                      width: SizeConfig.widthMultiplier! * 40,
                                      height: SizeConfig.heightMultiplier! * 8,
                                      //  color: Colors.white,
                                      margin: EdgeInsets.all(2),
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 4),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment
                                            .start, //Center Row contents horizontally,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Align(
                                            alignment: Alignment.center,
                                            child: Container(
                                              width:
                                                  SizeConfig.widthMultiplier! *
                                                      3,
                                              height:
                                                  SizeConfig.heightMultiplier! *
                                                      5,
                                              child: Radio(
                                                value: 1,
                                                groupValue: _yesNovalue,
                                                activeColor: Colors.red,
                                                onChanged: (value) {
                                                  setState(() {
                                                    _yesNovalue = 1;
                                                  });
                                                },
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                              width:
                                                  SizeConfig.widthMultiplier! *
                                                      2),
                                          Container(
                                            alignment: Alignment.centerLeft,
                                            width: SizeConfig.widthMultiplier! *
                                                20,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    5,
                                            child: Text(
                                              "Yes",
                                              style: TextStyle(
                                                  color: Colors.black,
                                                  fontSize: SizeConfig
                                                          .textMultiplier! *
                                                      2,
                                                  fontWeight: FontWeight.normal,
                                                  fontFamily: 'Arial'),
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
                                  width: SizeConfig.widthMultiplier! * 2.5,
                                ),
                                InkWell(
                                    child: Container(
                                      width: SizeConfig.widthMultiplier! * 40,
                                      height: SizeConfig.heightMultiplier! * 8,
//color: Colors.white,
                                      margin: EdgeInsets.all(2),
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 4),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment
                                            .start, //Center Row contents horizontally,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Container(
                                            width:
                                                SizeConfig.widthMultiplier! * 3,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    5,
                                            child: Radio(
                                              activeColor: Colors.red,
                                              value: 2,
                                              groupValue: _yesNovalue,
                                              onChanged: (value) {
                                                setState(() {
                                                  _yesNovalue = 2;
                                                });
                                              },
                                            ),
                                          ),
                                          SizedBox(
                                              width:
                                                  SizeConfig.widthMultiplier! *
                                                      2),
                                          Container(
                                            alignment: Alignment.centerLeft,
                                            width: SizeConfig.widthMultiplier! *
                                                20,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    5,
                                            child: Text(
                                              "No",
                                              style: TextStyle(
                                                  color: Colors.black,
                                                  fontSize: SizeConfig
                                                          .textMultiplier! *
                                                      2,
                                                  fontWeight: FontWeight.normal,
                                                  fontFamily: 'Arial'),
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
                          left: SizeConfig.widthMultiplier! * 2.5),
                      //  color: Colors.red,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Name of association / Union (Open answer)",
                        style: TextStyle(
                            color: _yesNovalue == 1
                                ? Colors.black
                                : Colors.black.withOpacity(0.5),
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                      height: SizeConfig.heightMultiplier! * 6,
                      child: TextFormField(
                          //   controller: widget.name3,
                          readOnly: _yesNovalue == 1 ? false : true,
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: SizeConfig.textMultiplier! * 2.2,
                              fontWeight: FontWeight.normal,
                              fontFamily: 'Arial'),
                          decoration: InputDecoration(
                            hintText: 'Type here',
                            hintStyle: TextStyle(
                                color: Color(0xffDfDfDf),
                                fontSize: SizeConfig.textMultiplier! * 2.2,
                                fontWeight: FontWeight.normal,
                                fontFamily: 'Arial'),
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Color(0xffDfDfDf)),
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
                          right: SizeConfig.widthMultiplier! * 2),
                      height: SizeConfig.heightMultiplier! * 6,
                      child: TextFormField(
                          //  controller: widget.name3,
                          readOnly: _yesNovalue == 1 ? false : true,
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: SizeConfig.textMultiplier! * 2.2,
                              fontWeight: FontWeight.normal,
                              fontFamily: 'Arial'),
                          decoration: InputDecoration(
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Color(0xffDfDfDf)),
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
                          left: SizeConfig.widthMultiplier! * 2.5),
                      //  color: Colors.red,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Enter your password :",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                              fontSize: SizeConfig.textMultiplier! * 2.2,
                              fontWeight: FontWeight.normal,
                              fontFamily: 'Arial'),
                          decoration: InputDecoration(
                            suffixIcon: IconButton(
                              //  padding: const EdgeInsets.only(bottom: 30),
                              icon: Icon(
                                  _passwordVisible
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined,
                                  color: const Color(0xff868686),
                                  size: SizeConfig.imageSizeMultiplier! * 5),
                              onPressed: () {
                                setState(() {
                                  _passwordVisible = !_passwordVisible;
                                });
                              },
                            ),
                            hintText: 'Password',
                            hintStyle: TextStyle(
                                color: Color(0xffDfDfDf),
                                fontSize: SizeConfig.textMultiplier! * 2.2,
                                fontWeight: FontWeight.normal,
                                fontFamily: 'Arial'),
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Color(0xffDfDfDf)),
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
                              fontSize: SizeConfig.textMultiplier! * 2.2,
                              fontWeight: FontWeight.normal,
                              fontFamily: 'Arial'),
                          decoration: InputDecoration(
                            suffixIcon: IconButton(
                              //  padding: const EdgeInsets.only(bottom: 30),
                              icon: Icon(
                                  _passwordVisible1
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined,
                                  color: const Color(0xff868686),
                                  size: SizeConfig.imageSizeMultiplier! * 5),
                              onPressed: () {
                                setState(() {
                                  _passwordVisible1 = !_passwordVisible1;
                                });
                              },
                            ),
                            hintText: 'Password',
                            hintStyle: TextStyle(
                                color: Color(0xffDfDfDf),
                                fontSize: SizeConfig.textMultiplier! * 2.2,
                                fontWeight: FontWeight.normal,
                                fontFamily: 'Arial'),
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Color(0xffDfDfDf)),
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
                        "Upload your profile image(Optional)",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: SizeConfig.textMultiplier! * 2.2,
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
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                // cameraOn
                                //  ? Demo()
                                //  :
                                Center(
                                    child: IconButton(
                                  icon: Icon(Icons.camera_alt_outlined,
                                      color: Colors.red,
                                      size:
                                          SizeConfig.imageSizeMultiplier! * 8),
                                  onPressed: getIamg,
                                ))
                              ]),
                        ),
                        SizedBox(width: SizeConfig.widthMultiplier! * 1.5),
                        Container(
                            height: SizeConfig.heightMultiplier! * 15,
                            width: SizeConfig.widthMultiplier! * 30,
                            decoration: BoxDecoration(
                              color: Colors.red[100],
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Column(
                                mainAxisAlignment: MainAxisAlignment
                                    .center, //Center Row contents horizontally,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Center(
                                      child: IconButton(
                                    icon: Icon(Icons.add_box,
                                        color: Colors.red,
                                        size: SizeConfig.imageSizeMultiplier! *
                                            6),
                                    onPressed: getIamgG,
                                  ))
                                ]))
                      ]
                    : [
                        Container(
                          margin: EdgeInsets.only(
                              top: SizeConfig.heightMultiplier! * 2,
                              left: SizeConfig.widthMultiplier! * 2.5,
                              right: SizeConfig.widthMultiplier! * 2.5),
                          height: SizeConfig.heightMultiplier! * 25,
                          width: SizeConfig.widthMultiplier! * 55,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                                image: FileImage(_image!), fit: BoxFit.fill),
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
                              right: SizeConfig.widthMultiplier! * 2.5),
                          height: SizeConfig.heightMultiplier! * 30,
                          width: SizeConfig.widthMultiplier! * 20,
                          decoration: BoxDecoration(
                            // color: Colors.red,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment
                                .center, //Center Row contents horizontally,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                height: SizeConfig.heightMultiplier! * 8,
                                width: SizeConfig.widthMultiplier! * 18,
                                //padding: EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  color: Colors.red[100],
                                  borderRadius: BorderRadius.circular(5),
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
                                        icon: Icon(Icons.camera_alt_outlined,
                                            color: Colors.red,
                                            size: SizeConfig
                                                    .imageSizeMultiplier! *
                                                8),
                                        onPressed: getIamg,
                                      ))
                                    ]),
                              ),
                              SizedBox(
                                height: SizeConfig.heightMultiplier!,
                              ),
                              Container(
                                height: SizeConfig.heightMultiplier! * 8,
                                width: SizeConfig.widthMultiplier! * 18,
                                //padding: EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  color: Colors.red[100],
                                  borderRadius: BorderRadius.circular(5),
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
                                height: SizeConfig.heightMultiplier!,
                              ),
                              Container(
                                height: SizeConfig.heightMultiplier! * 8,
                                width: SizeConfig.widthMultiplier! * 18,
                                //padding: EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  color: Colors.red[100],
                                  borderRadius: BorderRadius.circular(5),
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
                      ],
              ),
            ]));
  }
}
