import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:mse/applocal.dart';
import 'package:mse/config.dart';
import 'package:mse/main.dart';
import 'package:mse/registrationDetails.dart';

import 'Dash.dart';

class RegisterCon extends StatefulWidget {
  String name1;
  String name2;
  String name3;
  String mobile;
  String address;
  RegisterCon(
      {Key? key,
      required this.name1,
      required this.name2,
      required this.name3,
      required this.mobile,
      required this.address})
      : super(key: key);

  @override
  State<RegisterCon> createState() => _RegisterConState();
}

class _RegisterConState extends State<RegisterCon> {
  String? selectedValue;
  List<String> items = [
    'Farmer',
    'Union/Assoc',
    'Corporate',
    'NGO\'s',
    'Retailer',
    'Government',
  ];
  bool isActive = false;
  final GlobalKey dropdownKey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        bottomSheet: Opacity(
          opacity: !isActive ? 0.4 : 1,
          child: InkWell(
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
              if (isActive) {
                setState(() {
                  mySharedPreferences?.setBool('login', true).then((value) =>
                      Navigator.of(context).push(
                          MaterialPageRoute(builder: (context) => Dash())));
                });
              }
            },
          ),
        ),
        resizeToAvoidBottomInset: true,
        body: Container(
            //  color: Colors.blue,
            padding: EdgeInsets.only(
              top: SizeConfig.heightMultiplier! * 5,
            ),
            height: SizeConfig.heightMultiplier! * 100,
            width: SizeConfig.widthMultiplier! * 100,
            child: Column(
                mainAxisAlignment: MainAxisAlignment
                    .start, //Center Column contents vertically,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                      mainAxisAlignment: MainAxisAlignment
                          .start, //Center Row contents horizontally,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                            child: Container(
                                padding: EdgeInsets.only(
                                    left: SizeConfig.widthMultiplier! * 4),
                                //  color: Colors.red,
                                alignment: Alignment.centerLeft,
                                child: RichText(
                                  text: TextSpan(
                                    text:
                                        "Select you category and fill the details",
                                    style: TextStyle(
                                        color: Color(0xff21142C),
                                        fontSize:
                                            SizeConfig.textMultiplier! * 2,
                                        fontWeight: FontWeight.normal,
                                        fontFamily: "Arial"),
                                    children: <TextSpan>[
                                      TextSpan(
                                        text: "*",
                                        style: TextStyle(
                                            color: Color(0xffEA2127),
                                            fontSize:
                                                SizeConfig.textMultiplier! * 2,
                                            fontWeight: FontWeight.bold,
                                            fontFamily: "Arial"),
                                      ),
                                    ],
                                  ),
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
                              left: SizeConfig.widthMultiplier! * 4),
                          //  color: Colors.red,
                          alignment: Alignment.centerLeft,
                          child: Text(
                            "Category",
                            style: TextStyle(
                                color: Colors.black,
                                fontSize: SizeConfig.textMultiplier! * 2.3,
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
                          .center, //Center Row contents horizontally,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Container(
                            height: SizeConfig.heightMultiplier! * 9,
                            margin: EdgeInsets.only(
                                left: SizeConfig.widthMultiplier! * 3,
                                right: SizeConfig.widthMultiplier! * 3),
                            padding: EdgeInsets.only(
                                left: SizeConfig.widthMultiplier! * 5,
                                right: SizeConfig.widthMultiplier! * 5),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(
                                color: Color(0xffd5d3d3),
                              ),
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
                                            'Select',
                                            style: TextStyle(
                                                color: Color(0xff707070),
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        2,
                                                fontWeight: FontWeight.bold),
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
                                        isActive = true;
                                        print(selectedValue);
                                      });
                                    },
                                    icon: RotatedBox(
                                      quarterTurns: 1,
                                      child: Icon(
                                        Icons.arrow_forward_ios_sharp,
                                        size:
                                            SizeConfig.imageSizeMultiplier! * 3,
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
                                Spacer(),
                                Container(
                                  width: SizeConfig.widthMultiplier! * 8,
                                  decoration: BoxDecoration(
                                    color: Colors.red,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Center(
                                    child: RotatedBox(
                                      quarterTurns: 1,
                                      child: Icon(
                                        Icons.arrow_forward_ios_sharp,
                                        size:
                                            SizeConfig.imageSizeMultiplier! * 3,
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
                  Expanded(
                    child: Container(
                        // color: Colors.yellow,
                        //height: SizeConfig.heightMultiplier! * 100,
                        child: LayoutBuilder(
                      builder: (BuildContext context,
                          BoxConstraints viewportConstraints) {
                        return SingleChildScrollView(
                          child: ConstrainedBox(
                            constraints: BoxConstraints(
                                minHeight: viewportConstraints.maxHeight),
                            child: Column(
                                mainAxisAlignment: MainAxisAlignment
                                    .start, //Center Column contents vertically,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  registrationDetails(
                                      selectedValue: selectedValue.toString(),
                                      name1: widget.name1,
                                      name2: widget.name2,
                                      name3: widget.name3,
                                      mobile: widget.mobile,
                                      address: widget.address),
                                ]),
                          ),
                        );
                      },
                    )),
                  ),
                ])));
  }
}
