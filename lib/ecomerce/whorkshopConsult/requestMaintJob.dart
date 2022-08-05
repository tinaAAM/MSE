import 'dart:io';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:chips_choice_null_safety/chips_choice_null_safety.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mse/Dash.dart';
import 'package:mse/applocal.dart';
import 'package:mse/classe/productMachinery.dart';
import 'package:mse/closedart.dart';
import 'package:mse/config.dart';
import 'package:mse/ecomerce/whorkshopConsult/workshopMenu.dart';
import 'package:mse/main.dart';
import 'dart:convert';

class NewJob extends StatefulWidget {
  NewJob({Key? key}) : super(key: key);

  @override
  State<NewJob> createState() => _NewJobState();
}

class _NewJobState extends State<NewJob> {
  bool _absorbing = false;
  TextEditingController descreption = TextEditingController();
  List<productMachinery> Menue = [];
  final GlobalKey dropdownKey = GlobalKey();
  String? selectedValue;
  TextEditingController mobileNumber = TextEditingController();

  String tag = "";
  int charLengthIntrest = 0;
  int charLength = 0;
  _onChangedIntrest(String value) {
    setState(() {
      charLength = value.length;
    });
  }

//============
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

  Future requestjob() async {
    final response = await http
        .get(Uri.parse('http://mse.mahgoubsons.com/api/get/machineryitems'));

    if (response.statusCode == 200) {
      setState(() {});
      var values = json.decode(response.body);
      //  print("am here ${values.toString()}");
      if (values.length > 0) {
        for (int i = 0; i < values.length; i++) {
          if (values[i] != null) {
            Map<String, dynamic> map = values[i];
            Menue.add(productMachinery.fromJson(map));

            //   print('store-------${store.length}');
            // print('store-------${store[i].item_name_english}');
          }
        }
      }
      // print(store[1]);

    }
  }

  var lang;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    setState(() {
      //  mobileNumber.text = widget.MobileNumber;
      lang = mySharedPreferences!.getString('lang');
      requestjob();
    });
  }

  final key = GlobalKey<ScaffoldState>();
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: new closeDart(context).onBackPressed,
      child: Scaffold(
        appBar: AppBar(
          toolbarHeight: 100,
          elevation: 0,
          backgroundColor: Colors.white,
          automaticallyImplyLeading: false,
          title: Directionality(
            //textDirection: TextDirection.LTR,
            textDirection: TextDirection.ltr,
            child: Container(
              //   margin: EdgeInsets.only(top: 2),
              height: SizeConfig.heightMultiplier! * 7,
              // width: SizeConfig.widthMultiplier! * 90,
              decoration: BoxDecoration(
                color: Color(0xffEA2127),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment
                    .center, //Center Row contents horizontally,
                crossAxisAlignment:
                    CrossAxisAlignment.center, //Center Row contents vertically,
                children: [
                  Flexible(
                    flex: 1,
                    fit: FlexFit.loose,
                    child: Container(
                      //   color: Colors.pink,
                      width: SizeConfig.widthMultiplier! * 10,
                      alignment: Alignment.center,
                      child: IconButton(
                        onPressed: () {
                          Navigator.of(context).push(MaterialPageRoute(
                              builder: (context) => WorkShop()));
                        },
                        icon: Icon(Icons.arrow_back_ios_sharp,
                            color: Colors.white,
                            size: SizeConfig.imageSizeMultiplier! * 5),
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 5,
                    child: Container(
                      //   color: Colors.red,
                      width: SizeConfig.widthMultiplier! * 50,
                      alignment: Alignment.center,
                      margin: EdgeInsets.only(
                          //   top: SizeConfig.heightMultiplier! * 4,
                          left: SizeConfig.widthMultiplier!,
                          right: SizeConfig.widthMultiplier!),
                      child: Text(
                        "${getLang(context, "Maintenance jobs request")}",
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: SizeConfig.textMultiplier! * 2,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Arial'),
                      ),
                    ),
                  ),
                  Spacer(flex: 1)
                ],
              ),
            ),
          ),
        ),
        key: key,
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
                    margin: EdgeInsets.symmetric(
                        vertical: SizeConfig.heightMultiplier! * 2),
                    height: SizeConfig.heightMultiplier! * 7,
                    width: SizeConfig.widthMultiplier! * 50,
                    decoration: BoxDecoration(
                      color: Color(0xffEA2127),
                      borderRadius: BorderRadius.circular(40),
                    ),
                    child: Center(
                      child: Text(
                        "${getLang(context, "Submit")}",
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: SizeConfig.textMultiplier! * 2,
                            fontWeight: FontWeight.normal,
                            fontFamily: 'Arial'),
                      ),
                    ),
                  ),
                  onTap: () async {
                    if (selectedValue != null && descreption.text != null) {
                      Map<String, String> headers = {
                        "Content-Type": "multipart/form-data",
                        "TRONGATETOKEN": token!
                      };
                      var request = http.MultipartRequest(
                          "POST",
                          Uri.parse(
                              "http://mse.mahgoubsons.com/maintenance_job_requests/create_maintenance_job_requests_api"));
                      // ["product_id required","message_issue required"]
                      request.fields['product_id'] =
                          Menue[int.parse(selectedValue!) - 1].prodcode;
                      request.fields['message_issue'] = descreption.text;
                      request.headers.addAll({
                        "Content-Type": "multipart/form-data",
                        "TRONGATETOKEN": token!
                      });
                      print("image ${_image}");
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
                      await Future.delayed(const Duration(microseconds: 1))
                          .then((value) {
                        print(
                            "response.statusCode ${response.statusCode} ${response.body}");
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
                  },
                ),
                Spacer(),
                InkWell(
                  child: Container(
                    height: SizeConfig.heightMultiplier! * 7,
                    width: SizeConfig.widthMultiplier! * 40,
                    //   margin:
                    //  const EdgeInsets.symmetric(horizontal: 50),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Color(0xffEA2127),
                      ),
                      borderRadius: BorderRadius.circular(40),
                    ),
                    child: Center(
                      child: Text(
                        getLang(context, "Home"),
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
                        MaterialPageRoute(builder: (context) => Dash()),
                        (route) => false);
                  },
                ),
              ]),
        ),
        resizeToAvoidBottomInset: false,
        body: SingleChildScrollView(
          physics: AlwaysScrollableScrollPhysics(),
          child: AbsorbPointer(
            absorbing: _absorbing,
            child: Container(
              //  color: Colors.blue,
              height: SizeConfig.heightMultiplier! * 120,
              width: SizeConfig.widthMultiplier! * 100,
              margin: EdgeInsets.only(
                  left: SizeConfig.widthMultiplier! * 5,
                  right: SizeConfig.widthMultiplier! * 5),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Column(
                      mainAxisAlignment: MainAxisAlignment
                          .start, //Center Column contents vertically,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          alignment: lang == 'en'
                              ? Alignment.centerLeft
                              : Alignment.centerRight,
                          child: Text(
                              lang == 'en'
                                  ? "Select the machinery"
                                  : "اختار الآليه",
                              style: TextStyle(
                                  fontSize: SizeConfig.textMultiplier! * 1.7)),
                        ),
                        SizedBox(height: SizeConfig.heightMultiplier),
                        Row(
                            mainAxisAlignment: MainAxisAlignment
                                .start, //Center Row contents horizontally,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(
                                  child: Container(
                                padding: EdgeInsets.only(
                                    left: SizeConfig.widthMultiplier! * 2,
                                    right: SizeConfig.widthMultiplier! * 2),
                                height: SizeConfig.heightMultiplier! * 7,
                                width: SizeConfig.widthMultiplier! * 60,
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
                                    Expanded(
                                      child: Container(
                                        child: DropdownButton2(
                                          key: dropdownKey,
                                          isExpanded: true,
                                          underline: SizedBox.shrink(),
                                          hint: Row(
                                            children: [
                                              Expanded(
                                                flex: 5,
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
                                          dropdownWidth:
                                              SizeConfig.widthMultiplier! * 50,
                                          items: Menue.map((item) =>
                                              DropdownMenuItem<String>(
                                                value: item.id,
                                                child: Text(
                                                  lang == 'en'
                                                      ? item.prodengname
                                                      : item.prodaraname
                                                                  .length >
                                                              0
                                                          ? item.prodaraname
                                                          : item.prodengname,
                                                  style: TextStyle(
                                                    fontSize: SizeConfig
                                                            .textMultiplier! *
                                                        1.5,
                                                    fontWeight:
                                                        FontWeight.normal,
                                                    color: Color(0xff707070),
                                                  ),
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              )).toList(),
                                          value: selectedValue,
                                          onChanged: (value) {
                                            setState(() {
                                              selectedValue = value as String;
                                              print(
                                                  " selectedValue ${selectedValue}");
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
                                  child: Container(
                                padding: EdgeInsets.only(
                                    left: SizeConfig.widthMultiplier! * 2.5),
                                //  color: Colors.red,
                                // alignment: Alignment.centerLeft,
                                child: Text(
                                  getLang(context, "Write your issue"),
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontSize:
                                          SizeConfig.textMultiplier! * 1.7,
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
                                          onChanged: _onChangedIntrest,
                                          decoration: new InputDecoration(
                                            counterText:
                                                '${charLengthIntrest}/400',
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
                                // alignment: Alignment.centerLeft,
                                child: Text(
                                  getLang(
                                      context, "Upload your image(Optional)"),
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
                                      width: SizeConfig.widthMultiplier! * 1.5),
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
                                        top: SizeConfig.heightMultiplier! * 2,
                                        left: SizeConfig.widthMultiplier! * 2.5,
                                        right:
                                            SizeConfig.widthMultiplier! * 2.5),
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
                                        right:
                                            SizeConfig.widthMultiplier! * 2.5),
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
                                              SizeConfig.heightMultiplier! * 8,
                                          width:
                                              SizeConfig.widthMultiplier! * 18,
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
                                          height: SizeConfig.heightMultiplier!,
                                        ),
                                        Container(
                                          height:
                                              SizeConfig.heightMultiplier! * 8,
                                          width:
                                              SizeConfig.widthMultiplier! * 18,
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
                                          height: SizeConfig.heightMultiplier!,
                                        ),
                                        Container(
                                          height:
                                              SizeConfig.heightMultiplier! * 8,
                                          width:
                                              SizeConfig.widthMultiplier! * 18,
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
                                ],
                        ),
                      ])
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
