import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_holo_date_picker/flutter_holo_date_picker.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';
import 'package:mse/API/wareHouseAPI.dart';
import 'package:mse/Dash.dart';
import 'package:mse/applocal.dart';
import 'package:mse/classe/StaffOrAgentComplainClass.dart';
import 'package:mse/classe/wareHouse.dart';
import 'package:mse/closedart.dart';
import 'package:mse/config.dart';
import 'dart:ui' as ui;
import 'package:http/http.dart' as http;
import 'dart:io';
import 'dart:convert';

class StaffAgentComplaint extends StatefulWidget {
  const StaffAgentComplaint({Key? key}) : super(key: key);

  @override
  State<StaffAgentComplaint> createState() => _StaffAgentComplaintState();
}

class _StaffAgentComplaintState extends State<StaffAgentComplaint> {
  var _Complaintypevalue = 1;
  var outputFormat = DateFormat('yyyy-mm-dd');
  DateTime _selectedDate = DateTime.now();
  bool _absorbing = false;
  final GlobalKey dropdownKeyWareHpuse = GlobalKey();
  String? selectedValueWareHouse;
  List<WareHouse> wareHouse = [];
  int charLength = 0;
  TextEditingController descreption = TextEditingController();
  TextEditingController StaffNameAgent = TextEditingController();
  _onChanged(String value) {
    setState(() {
      charLength = value.length;
    });
  }

  bool loaded = false;
  List<StaffOrAgentComplainClass> complain = [];
  Future createComplian() async {
    showDialog(
        // The user CANNOT close this dialog  by pressing outsite it
        barrierDismissible: false,
        context: context,
        builder: (_) {
          return Dialog(
            // The background color
            backgroundColor: Colors.white,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // The loading indicator
                  CircularProgressIndicator(color: Colors.red),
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
    final response = await http.post(
        Uri.parse(
            'http://mse.mahgoubsons.com/Complaint_staff_or_agent_or_branches/create_Complaint_staff_or_agent_or_branches_api'),
        headers: {
          "TRONGATETOKEN": token!,
        },
        body: json.encode(
          {
            "complaint_type": _Complaintypevalue,
            "staff_member_name":
                _Complaintypevalue == 1 ? StaffNameAgent.text : "Agent",
            "branch":
                wareHouse[int.parse(selectedValueWareHouse!) - 1].warehousename,
            "date": outputFormat.format(_selectedDate),
            "issue_description": descreption.text,
          },
        ));
    await Future.delayed(const Duration(seconds: 1)).then((value) {
      if (response.statusCode == 200) {
        Navigator.of(context).pop();
        print("response.body  ${response.body}");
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
                MaterialPageRoute(builder: (context) => Dash()),
                (route) => false);
          });
        });
      } else {
        print("response.statusCode ${response.statusCode}");
        Navigator.of(context).pop();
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
                MaterialPageRoute(builder: (context) => Dash()),
                (route) => false);
          });
        });
      }
    });
  }

  @override
  void initState() {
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
                            getLang(
                                context, "Complaint Staff/ Agent or Branch"),
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: SizeConfig.textMultiplier! * 2,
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
                    if (_Complaintypevalue == 1 &&
                        StaffNameAgent.text != null &&
                        selectedValueWareHouse != null &&
                        descreption.text != null) {
                      createComplian();
                    } else {
                      if (_Complaintypevalue == 2 &&
                          selectedValueWareHouse != null &&
                          descreption.text != null) {
                        createComplian();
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
                          Row(
                              mainAxisAlignment: MainAxisAlignment
                                  .start, //Center Row contents horizontally,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                    child: Container(
                                  alignment: lang == 'en'
                                      ? Alignment.centerLeft
                                      : Alignment.centerRight,
                                  child: Text(
                                    getLang(context,
                                        "Complaint Staff/ Agent or Branch"),
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize:
                                            SizeConfig.textMultiplier! * 1.7,
                                        fontWeight: FontWeight.normal,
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
                                                  //   color: Colors.white,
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
                                                                _Complaintypevalue,
                                                            activeColor:
                                                                Colors.red,
                                                            onChanged: (value) {
                                                              setState(() {
                                                                _Complaintypevalue =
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
                                                        alignment: lang == 'ar'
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
                                                          getLang(
                                                              context, "Staff"),
                                                          style: TextStyle(
                                                              color:
                                                                  Colors.black,
                                                              fontSize: SizeConfig
                                                                      .textMultiplier! *
                                                                  1.5,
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
                                                    _Complaintypevalue = 1;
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
                                                              _Complaintypevalue,
                                                          onChanged: (value) {
                                                            setState(() {
                                                              _Complaintypevalue =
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
                                                          getLang(context,
                                                              "Agent/Branch"),
                                                          style: TextStyle(
                                                              color:
                                                                  Colors.black,
                                                              fontSize: SizeConfig
                                                                      .textMultiplier! *
                                                                  1.2,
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
                                                    _Complaintypevalue = 2;
                                                  });
                                                }),
                                          ],
                                        )))
                              ]),
                          SizedBox(
                            height: SizeConfig.heightMultiplier! * 2.5,
                          ),

                          if (_Complaintypevalue == 1)
                            Container(
                              alignment: lang == 'en'
                                  ? Alignment.centerLeft
                                  : Alignment.centerRight,
                              child: Text(
                                  lang == 'en'
                                      ? "Please indicate the name of the Staff"
                                      : "يُرجى تحديد اسم الموظف  (إذا كان معروفًا)",
                                  style: TextStyle(
                                      fontSize:
                                          SizeConfig.textMultiplier! * 1.7)),
                            ),
                          if (_Complaintypevalue == 1)
                            SizedBox(height: SizeConfig.heightMultiplier),
                          if (_Complaintypevalue == 1)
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
                              child: TextFormField(
                                controller: StaffNameAgent,
                                textAlign: lang == 'ar'
                                    ? TextAlign.right
                                    : TextAlign.left,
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

                          SizedBox(height: SizeConfig.heightMultiplier),
                          Container(
                            alignment: lang == 'en'
                                ? Alignment.centerLeft
                                : Alignment.centerRight,
                            child: Text(
                                lang == 'en'
                                    ? "Where did the incident take place?"
                                    : "أين وقعت الحادثة؟",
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
                                            ? "When did the incident take place?"
                                            : "متى وقع الحادث؟",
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
