import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_holo_date_picker/flutter_holo_date_picker.dart';
import 'package:flutter_holo_date_picker/widget/date_picker_widget.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';
import 'package:mse/closedart.dart';
import 'package:mse/ecomerce/eCommerce/implements.dart';
import 'package:mse/ecomerce/eCommerce/Tyers.dart';
import 'package:mse/ecomerce/eCommerce/sparePart.dart';
import 'package:mse/ecomerce/eCommerce/inputs.dart';
import 'dart:ui' as ui;
import 'package:mse/mach.dart';

import 'Dash.dart';

import 'applocal.dart';
import 'config.dart';

class Ecom extends StatefulWidget {
  const Ecom({Key? key}) : super(key: key);

  @override
  _EcomState createState() => _EcomState();
}

class _EcomState extends State<Ecom> {
  bool machinery = false;

  @override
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
              height: SizeConfig.heightMultiplier! * 100,
              // decoration: BoxDecoration(
              // color: Colors.blue,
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
                                  Navigator.of(context).push(MaterialPageRoute(
                                      builder: (context) => Dash()));
                                },
                                icon: Icon(Icons.arrow_back_ios_sharp,
                                    color: Colors.white,
                                    size: SizeConfig.imageSizeMultiplier! * 5),
                              ),
                            ),
                            Expanded(
                                flex: 5,
                                child: Container(
                                    // color: Colors.amber,
                                    child: Align(
                                  alignment: Alignment.center,
                                  child: Text(
                                    "${getLang(context, "E-Commerce1")}",
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize:
                                            SizeConfig.textMultiplier! * 2.5,
                                        fontWeight: FontWeight.bold,
                                        fontFamily: 'Arial'),
                                  ),
                                ))),
                            Spacer(),
                          ],
                        )),
                  ),
                ),
                Flexible(
                  child: Container(
                    margin: EdgeInsets.only(
                        top: SizeConfig.heightMultiplier!,
                        left: SizeConfig.widthMultiplier!,
                        right: SizeConfig.widthMultiplier!,
                        bottom: SizeConfig.heightMultiplier! * 4),
                    width: SizeConfig.widthMultiplier! * 100,
                    height: SizeConfig.heightMultiplier! * 20,
                    //  decoration: BoxDecoration(
                    // color: Colors.red,
                    //  borderRadius: BorderRadius.circular(18),
                    // ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment
                          .center, //Center Row contents horizontally,
                      crossAxisAlignment: CrossAxisAlignment
                          .center, //Center Row contents vertically,
                      // crossAxisAlignment: Cro
                      // ssAxisAlignment.stretch,
                      children: [
                        Flexible(
                          child: InkWell(
                            // splashColor: Color(0xfff48f92),
                            child: Container(
                              margin: EdgeInsets.only(
                                  top: SizeConfig.heightMultiplier!,
                                  left: SizeConfig.widthMultiplier! * 2,
                                  right: SizeConfig.widthMultiplier! * 2,
                                  bottom: SizeConfig.heightMultiplier! * 2),
                              width: SizeConfig.widthMultiplier! * 25,
                              height: SizeConfig.heightMultiplier! * 15,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(18),
                                boxShadow: [
                                  BoxShadow(
                                    color: Color.fromARGB(255, 185, 184, 184)
                                        .withOpacity(0.2),
                                    spreadRadius: 3,
                                    blurRadius: 10,
                                    offset: Offset(
                                        0, 3), // changes position of shadow
                                  ),
                                ],
                              ),
                              child: Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  Center(
                                    child: Container(
                                      width: SizeConfig.widthMultiplier! * 12,
                                      height: SizeConfig.heightMultiplier! * 10,
                                      child: Icon(
                                        Icons.agriculture_outlined,
                                        size: SizeConfig.imageSizeMultiplier! *
                                            12,
                                        color: Colors.red,
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    bottom: -40,
                                    left: 2,
                                    child: Container(
                                      width: SizeConfig.widthMultiplier! * 25,
                                      height: SizeConfig.heightMultiplier! * 5,
                                      alignment: Alignment.center,
                                      child: Text(
                                        "${getLang(context, "Machinery")} ",
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! * 2,
                                            fontWeight: FontWeight.normal,
                                            fontFamily: 'Arial'),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            onTap: () async {
                              Navigator.of(context).push(MaterialPageRoute(
                                  builder: (context) => Mach()));
                            }, //Container
                          ),
                        ),
                        Flexible(
                          child: InkWell(
                            child: Container(
                              margin: EdgeInsets.only(
                                  top: SizeConfig.heightMultiplier!,
                                  left: SizeConfig.widthMultiplier! * 2,
                                  right: SizeConfig.widthMultiplier! * 2,
                                  bottom: SizeConfig.heightMultiplier! * 2),
                              width: SizeConfig.widthMultiplier! * 25,
                              height: SizeConfig.heightMultiplier! * 15,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(18),
                                boxShadow: [
                                  BoxShadow(
                                    color: Color.fromARGB(255, 185, 184, 184)
                                        .withOpacity(0.2),
                                    spreadRadius: 3,
                                    blurRadius: 10,
                                    offset: Offset(
                                        0, 3), // changes position of shadow
                                  ),
                                ],
                              ),
                              child: Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  Center(
                                      child: Container(
                                    width: SizeConfig.widthMultiplier! * 8,
                                    height: SizeConfig.heightMultiplier! * 8,
                                    alignment: Alignment.center,
                                    decoration: new BoxDecoration(
                                      image: DecorationImage(
                                          image: AssetImage(
                                              'assets/fertiliser.png'),
                                          fit: BoxFit.fill),
                                    ),
                                  )),
                                  Positioned(
                                    bottom: -40,
                                    //  left: 2,
                                    child: Container(
                                      width: SizeConfig.widthMultiplier! * 25,
                                      height: SizeConfig.heightMultiplier! * 5,
                                      alignment: Alignment.center,
                                      child: Text(
                                        "${getLang(context, "Inputs")} ",
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! * 2,
                                            fontWeight: FontWeight.normal,
                                            fontFamily: 'Arial'),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            onTap: () async {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => fertriserShop()),
                              );
                            }, //Container
                          ),
                        ),
                        Flexible(
                          child: InkWell(
                            child: Container(
                              margin: EdgeInsets.only(
                                  top: SizeConfig.heightMultiplier! * 2,
                                  left: SizeConfig.widthMultiplier! * 2,
                                  right: SizeConfig.widthMultiplier! * 2,
                                  bottom: SizeConfig.heightMultiplier! * 2),
                              width: SizeConfig.widthMultiplier! * 25,
                              height: SizeConfig.heightMultiplier! * 15,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(18),
                                boxShadow: [
                                  BoxShadow(
                                    color: Color.fromARGB(255, 185, 184, 184)
                                        .withOpacity(0.2),
                                    spreadRadius: 3,
                                    blurRadius: 10,
                                    offset: Offset(
                                        0, 3), // changes position of shadow
                                  ),
                                ],
                              ),
                              child: Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  InkWell(
                                    child: Center(
                                      child: Container(
                                        width: SizeConfig.widthMultiplier! * 12,
                                        height:
                                            SizeConfig.heightMultiplier! * 10,
                                        decoration: BoxDecoration(
                                          image: DecorationImage(
                                            fit: BoxFit.fitWidth,
                                            image:
                                                AssetImage('assets/ecom3.png'),
                                          ),
                                        ),
                                      ),
                                    ),
                                    onTap: () {
                                      print("am here");
                                      Navigator.of(context).push(
                                          MaterialPageRoute(
                                              builder: (context) =>
                                                  Implement()));
                                    },
                                  ),
                                  Positioned(
                                    bottom: -40,
                                    left: 2,
                                    child: Container(
                                      width: SizeConfig.widthMultiplier! * 25,
                                      height: SizeConfig.heightMultiplier! * 5,
                                      alignment: Alignment.center,
                                      child: Text(
                                        "${getLang(context, "Implements")} ",
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! * 2,
                                            fontWeight: FontWeight.normal,
                                            fontFamily: 'Arial'),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height: SizeConfig.heightMultiplier! * 2,
                ), //SizedBox
                //===========second row
                Flexible(
                  child: Container(
                    margin: EdgeInsets.only(
                        top: SizeConfig.heightMultiplier!,
                        left: SizeConfig.widthMultiplier! * 2,
                        right: SizeConfig.widthMultiplier! * 2,
                        bottom: SizeConfig.heightMultiplier! * 4),
                    width: SizeConfig.widthMultiplier! * 100,
                    height: SizeConfig.heightMultiplier! * 20,
                    //  decoration: BoxDecoration(
                    //   color: Colors.red,
                    //   borderRadius: BorderRadius.circular(18),
                    // ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment
                          .center, //Center Row contents horizontally,
                      crossAxisAlignment: CrossAxisAlignment
                          .center, //Center Row contents vertically,
                      // crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Flexible(
                          child: InkWell(
                            child: Container(
                              margin: EdgeInsets.only(
                                  top: SizeConfig.heightMultiplier!,
                                  left: SizeConfig.widthMultiplier! * 2,
                                  right: SizeConfig.widthMultiplier! * 2,
                                  bottom: SizeConfig.heightMultiplier! * 2),
                              width: SizeConfig.widthMultiplier! * 25,
                              height: SizeConfig.heightMultiplier! * 15,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(18),
                                boxShadow: [
                                  BoxShadow(
                                    color: Color.fromARGB(255, 185, 184, 184)
                                        .withOpacity(0.2),
                                    spreadRadius: 3,
                                    blurRadius: 10,
                                    offset: Offset(
                                        0, 3), // changes position of shadow
                                  ),
                                ],
                              ),
                              child: Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  InkWell(
                                    child: Center(
                                      child: Container(
                                        width: SizeConfig.widthMultiplier! * 12,
                                        height:
                                            SizeConfig.heightMultiplier! * 10,
                                        child: Icon(
                                          Icons.camera_outlined,
                                          size:
                                              SizeConfig.imageSizeMultiplier! *
                                                  12,
                                          color: Colors.red,
                                        ),
                                      ),
                                    ),
                                    onTap: () {
                                      print("am here");
                                      Navigator.of(context).push(
                                          MaterialPageRoute(
                                              builder: (context) => Tyers()));
                                    },
                                  ),
                                  Positioned(
                                    bottom: -40,
                                    left: 2,
                                    child: Container(
                                      width: SizeConfig.widthMultiplier! * 25,
                                      height: SizeConfig.heightMultiplier! * 5,
                                      alignment: Alignment.center,
                                      child: Text(
                                        "${getLang(context, "Tyers")} ",
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! * 2,
                                            fontWeight: FontWeight.normal,
                                            fontFamily: 'Arial'),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Flexible(
                          child: InkWell(
                            child: Container(
                              margin: EdgeInsets.only(
                                  top: SizeConfig.heightMultiplier!,
                                  left: SizeConfig.widthMultiplier! * 2,
                                  right: SizeConfig.widthMultiplier! * 2,
                                  bottom: SizeConfig.heightMultiplier! * 2),
                              width: SizeConfig.widthMultiplier! * 25,
                              height: SizeConfig.heightMultiplier! * 15,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(18),
                                boxShadow: [
                                  BoxShadow(
                                    color: Color.fromARGB(255, 185, 184, 184)
                                        .withOpacity(0.2),
                                    spreadRadius: 3,
                                    blurRadius: 10,
                                    offset: Offset(
                                        0, 3), // changes position of shadow
                                  ),
                                ],
                              ),
                              child: Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  InkWell(
                                    child: Center(
                                      child: Container(
                                        width: SizeConfig.widthMultiplier! * 12,
                                        height:
                                            SizeConfig.heightMultiplier! * 10,
                                        child: Icon(
                                          Icons.handyman_outlined,
                                          size:
                                              SizeConfig.imageSizeMultiplier! *
                                                  12,
                                          color: Colors.red,
                                        ),
                                      ),
                                    ),
                                    onTap: () {
                                      print("am here");
                                      Navigator.of(context).push(
                                          MaterialPageRoute(
                                              builder: (context) =>
                                                  sparePart()));
                                      //sparePart
                                    },
                                  ),
                                  Positioned(
                                    bottom: -40,
                                    left: 2,
                                    child: Container(
                                      width: SizeConfig.widthMultiplier! * 25,
                                      height: SizeConfig.heightMultiplier! * 5,
                                      alignment: Alignment.center,
                                      child: Text(
                                        "${getLang(context, "Spare Parts")} ",
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! * 2,
                                            fontWeight: FontWeight.normal,
                                            fontFamily: 'Arial'),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Flexible(
                          child: InkWell(
                            child: Container(
                              margin: EdgeInsets.only(
                                  top: SizeConfig.heightMultiplier!,
                                  left: SizeConfig.widthMultiplier! * 2,
                                  right: SizeConfig.widthMultiplier! * 2,
                                  bottom: SizeConfig.heightMultiplier! * 2),
                              width: SizeConfig.widthMultiplier! * 25,
                              height: SizeConfig.heightMultiplier! * 15,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(18),
                                boxShadow: [
                                  BoxShadow(
                                    color: Color.fromARGB(255, 185, 184, 184)
                                        .withOpacity(0.2),
                                    spreadRadius: 3,
                                    blurRadius: 10,
                                    offset: Offset(
                                        0, 3), // changes position of shadow
                                  ),
                                ],
                              ),
                              child: Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  Center(
                                    child: InkWell(
                                      child: Container(
                                        width: SizeConfig.widthMultiplier! * 8,
                                        height:
                                            SizeConfig.heightMultiplier! * 8,
                                        alignment: Alignment.center,
                                        child: Icon(
                                          Icons.library_books_outlined,
                                          size:
                                              SizeConfig.imageSizeMultiplier! *
                                                  12,
                                          color: Colors.red,
                                        ),
                                      ),
                                      onTap: () {
                                        bool cancleFlag = false;
                                        EnterSubject(context, false)
                                            .then((value) {
                                          setState(() {
                                            EnterSubject(context, true);
                                          });
                                        });
                                      },
                                    ),
                                  ),
                                  Positioned(
                                    bottom: -40,
                                    //  left: 2,
                                    child: Container(
                                      width: SizeConfig.widthMultiplier! * 25,
                                      height: SizeConfig.heightMultiplier! * 5,
                                      alignment: Alignment.center,
                                      child: Text(
                                        "${getLang(context, "Agricultural")} ",
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! * 2,
                                            fontWeight: FontWeight.normal,
                                            fontFamily: 'Arial'),
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    bottom: -60,
                                    //  left: 2,
                                    child: Container(
                                      width: SizeConfig.widthMultiplier! * 25,
                                      height: SizeConfig.heightMultiplier! * 5,
                                      alignment: Alignment.center,
                                      child: Text(
                                        "${getLang(context, "services")} ",
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize:
                                                SizeConfig.textMultiplier! * 2,
                                            fontWeight: FontWeight.normal,
                                            fontFamily: 'Arial'),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ]),
            ))));
  }

  Future<void> EnterSubject(BuildContext context, bool flag) async {
    TextEditingController _textFieldController = TextEditingController();
    SnackBar snackBar = SnackBar(
      content: Text(getLang(context, 'Pleas,check the fields')),
    );
    TextEditingController _Datecontroller = TextEditingController();
    String _selectedDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
    bool doBook = flag;
    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          content: SingleChildScrollView(
            child: Container(
                width: SizeConfig.widthMultiplier! * 50,
                height: (doBook)
                    ? SizeConfig.heightMultiplier! * 10
                    : SizeConfig.heightMultiplier! * 38,
                decoration: new BoxDecoration(
                  //  shape: BoxShape.rectangle,
                  color: const Color(0xFFFFFF),
                  borderRadius: new BorderRadius.all(Radius.circular(50.0)),
                ),
                child: Column(children: [
                  if (doBook)
                    Center(
                        child: Text(
                            "${getLang(context, "thank you for your booking at")}" +
                                " ${_selectedDate}")),
                  if (!doBook)
                    TextField(
                      controller: _textFieldController,
                      decoration: new InputDecoration(
                          labelText: getLang(context, "Service request is")),
                      // keyboardType: TextInputType.number,
                    ),
                  if (!doBook)
                    Container(
                      padding: EdgeInsets.symmetric(
                          horizontal: SizeConfig.widthMultiplier! * 10.5),
                      // height: 100,
                      child: DatePickerWidget(
                        looping: false, // default is not looping
                        firstDate: DateTime.now(), //DateTime(1960),
                        //  lastDate: DateTime(2002, 1, 1),
//              initialDate: DateTime.now(),// DateTime(1994),
                        dateFormat:
                            // "MM-dd(E)",
                            "dd/MMMM/yyyy",
                        //     locale: DatePicker.localeFromString('he'),
                        onChange: (DateTime newDate, _) {
                          setState(() {
                            _selectedDate = newDate.toString();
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
                ])),
          ),
          title: Text(getLang(context, 'Booking your services'),
              style: TextStyle(
                  fontFamily: "Arial",
                  fontSize: SizeConfig.textMultiplier! * 2.5,
                  color: Colors.grey)),
          actions: <Widget>[
            InkWell(
              child: Container(
                height: SizeConfig.heightMultiplier! * 5,
                width: SizeConfig.widthMultiplier! * 100,
                decoration: BoxDecoration(
                  color: Color(0xffEA2127),
                  borderRadius: BorderRadius.circular(40),
                ),
                child: Center(
                  child: Text(
                    "${getLang(context, "Confirm")}",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: SizeConfig.textMultiplier! * 2,
                        fontWeight: FontWeight.normal,
                        fontFamily: 'Arial'),
                  ),
                ),
              ),
              onTap: () {
                if (doBook) {
                  Navigator.of(context).pop();
                } else if (_textFieldController.text.isNotEmpty) {
                  Navigator.of(context).pop();
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                }
              }, //BoxDecoration
            ),
            SizedBox(
              height: SizeConfig.heightMultiplier! * 1.5,
            ),
            InkWell(
              child: Container(
                height: SizeConfig.heightMultiplier! * 5,
                width: SizeConfig.widthMultiplier! * 100,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(40),
                  border: Border.all(
                    color: Color(0xffEA2127),
                  ),
                ),
                child: Center(
                  child: Text(
                    "${getLang(context, "Cancle")}",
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
                  //cancleFlag=true;
                });
                Navigator.of(context)
                    .push(MaterialPageRoute(builder: (context) => Ecom()));
              }, //BoxDecoration
            ),
          ],
        );
      },
    );
  }
}
