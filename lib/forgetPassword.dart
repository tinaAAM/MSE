import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mse/applocal.dart';
import 'package:mse/closedart.dart';
import 'package:mse/config.dart';
import 'package:http/http.dart' as http;
import 'package:mse/login.dart';
import 'main.dart';

class ForgetPassword extends StatefulWidget {
  const ForgetPassword({Key? key}) : super(key: key);

  @override
  State<ForgetPassword> createState() => _ForgetPasswordState();
}

class _ForgetPasswordState extends State<ForgetPassword> {
  TextEditingController mobile = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController passwordController1 = TextEditingController();
  final GlobalKey<FormFieldState> formFieldKey = GlobalKey();
  SnackBar snackBar = SnackBar(
    content: Text('The password doesn\'t match'),
  );
  String? lang;
  bool? arabicLanguage;
  bool _passwordVisible = false;
  bool _passwordVisible1 = false;
  bool mobile1 = true;
  @override
  void initState() {
    super.initState();
    // getUser();
    setState(() {
      lang = mySharedPreferences!.getString('lang');
      arabicLanguage = lang == 'ar' ? true : false;
      print("in first step${lang}");
    });
  }

  Widget build(BuildContext context) {
    return WillPopScope(
        onWillPop: new closeDart(context).onBackPressed,
        child: Scaffold(
            resizeToAvoidBottomInset: true,
            body: CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: <Widget>[
                  SliverToBoxAdapter(
                      child: Container(
                    color: Colors.white,
                    height: SizeConfig.heightMultiplier! * 35,
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          Image.asset(
                            "assets/MSE.png",
                            height: SizeConfig.imageSizeMultiplier! * 30,
                          ),
                        ],
                      ),
                    ),
                  )),
                  SliverFillRemaining(
                      hasScrollBody: false,
                      fillOverscroll: false,
                      child: Container(
                          padding: EdgeInsets.only(
                            top: SizeConfig.heightMultiplier! * 1.5,
                            left: SizeConfig.widthMultiplier! * 8,
                            right: SizeConfig.widthMultiplier! * 8,
                          ),
                          color: Colors.white,
                          //  height: SizeConfig.heightMultiplier! * 10,
                          child: Column(children: <Widget>[
                            Padding(
                              padding: EdgeInsets.only(
                                  left: lang == "en"
                                      ? SizeConfig.widthMultiplier!
                                      : 0,
                                  right: lang == "ar"
                                      ? SizeConfig.widthMultiplier!
                                      : 0),
                              child: Align(
                                alignment: lang == 'en'
                                    ? Alignment.centerLeft
                                    : Alignment.centerRight,
                                child: Text(
                                  getLang(context, "Enter your mobile number"),
                                  style: TextStyle(
                                      fontFamily: "Arial",
                                      fontSize:
                                          SizeConfig.textMultiplier! * 1.5,
                                      color: Color(0xff707071)),
                                ),
                              ),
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
                              decoration: BoxDecoration(
                                //  color: Colors.red,
                                border: Border.all(
                                    color:
                                        Color(0xffD5D3D3), // set border color
                                    width: 1.5), // set border width
                                borderRadius: const BorderRadius.all(
                                    Radius.circular(
                                        10.0)), // set rounded corner radius
                              ),
                              child: TextFormField(
                                // textDirection: TextDirection.ltr,
                                key: formFieldKey,
                                validator: (value) {
                                  print(
                                      "validator ${mobile.text.toString().startsWith('249')}");
                                  if (value!.isEmpty) {
                                    setState(() {
                                      mobile1 = false;
                                    });
                                    return '';
                                  } else if (!mobile.text
                                      .toString()
                                      .startsWith('249')) {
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

                                onChanged: (val) async {
                                  if (val.length == 12) {
                                    var field = formFieldKey.currentState;
                                    if (field!.validate()) {
                                      final response = await http.get(Uri.parse(
                                          'https://www.airtel.sd/bulksms/webacc.aspx?user=mse&pwd=372019&smstext=hellohttp&Sender=http&Nums=249912333212;249123699000'));
                                      if (response.statusCode == 200) {
                                        print(response.body);
                                      } else {
                                        throw Exception('Failed ');
                                      }
                                    } else {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(SnackBar(
                                        content: Text(
                                            'The mobile should start with 249'),
                                      ));
                                    }
                                  }
                                },

                                controller: mobile,
                                textAlignVertical: TextAlignVertical.center,
                                keyboardType: TextInputType.number,
                                inputFormatters: <TextInputFormatter>[
                                  LengthLimitingTextInputFormatter(12),
                                  FilteringTextInputFormatter.digitsOnly
                                ], // Only numbers can be entered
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
                                  suffixIcon: Container(
                                    margin: EdgeInsets.symmetric(
                                      vertical:
                                          SizeConfig.heightMultiplier! * 1.1,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.red,
                                      shape: BoxShape.circle,
                                    ),
                                    child: IconButton(
                                      padding: EdgeInsets.zero,
                                      icon: Icon(
                                          Icons.arrow_forward_ios_rounded,
                                          color: Colors.white,
                                          size:
                                              SizeConfig.imageSizeMultiplier! *
                                                  3),
                                      onPressed: () {
                                        print("");
                                      },
                                    ),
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

                            SizedBox(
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
                                          width:
                                              SizeConfig.widthMultiplier! * 10,
                                          height:
                                              SizeConfig.heightMultiplier! * 6,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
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
                                                  fontSize: SizeConfig
                                                          .textMultiplier! *
                                                      2),
                                              decoration: InputDecoration(
                                                hintStyle: TextStyle(
                                                    color: Colors.red,
                                                    fontSize: SizeConfig
                                                            .textMultiplier! *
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
                                          width:
                                              SizeConfig.widthMultiplier! * 10,
                                          height:
                                              SizeConfig.heightMultiplier! * 6,
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius:
                                                BorderRadius.circular(10),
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
                                                  fontSize: SizeConfig
                                                          .textMultiplier! *
                                                      2),
                                              decoration: InputDecoration(
                                                hintStyle: TextStyle(
                                                    color: Colors.red,
                                                    fontSize: SizeConfig
                                                            .textMultiplier! *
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
                                          width:
                                              SizeConfig.widthMultiplier! * 10,
                                          height:
                                              SizeConfig.heightMultiplier! * 6,
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius:
                                                BorderRadius.circular(10),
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
                                                  fontSize: SizeConfig
                                                          .textMultiplier! *
                                                      2),
                                              decoration: InputDecoration(
                                                hintStyle: TextStyle(
                                                    color: Colors.red,
                                                    fontSize: SizeConfig
                                                            .textMultiplier! *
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
                                        height:
                                            SizeConfig.heightMultiplier! * 6,
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius:
                                              BorderRadius.circular(10),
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
                                                    SizeConfig.textMultiplier! *
                                                        2),
                                            decoration: InputDecoration(
                                              hintStyle: TextStyle(
                                                  color: Colors.red,
                                                  fontSize: SizeConfig
                                                          .textMultiplier! *
                                                      2,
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
                                        fontSize:
                                            SizeConfig.textMultiplier! * 2,
                                        fontWeight: FontWeight.normal,
                                        fontFamily: "Arial"),
                                    children: <TextSpan>[
                                      TextSpan(
                                        text: "${getLang(context, "Resend")}",
                                        style: TextStyle(
                                            color: Color(0xffEA2127),
                                            fontSize:
                                                SizeConfig.textMultiplier! * 2,
                                            fontWeight: FontWeight.bold,
                                            fontFamily: "Arial"),
                                      ),
                                    ],
                                  ),
                                )),
                              ), //BoxDecoration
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
                                    color:
                                        Color(0xffD5D3D3), // set border color
                                    width: 1.5), // set border width
                                borderRadius: const BorderRadius.all(
                                    Radius.circular(
                                        10.0)), // set rounded corner radius
                              ),
                              child: TextField(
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
                                  suffixIcon: IconButton(
                                    //  padding: const EdgeInsets.only(bottom: 30),
                                    icon: Icon(
                                        _passwordVisible
                                            ? Icons.visibility_outlined
                                            : Icons.visibility_off_outlined,
                                        color: const Color(0xff868686),
                                        size: SizeConfig.imageSizeMultiplier! *
                                            5),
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
                                  hintText:
                                      "${getLang(context, "New Password")}",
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
                                    color:
                                        Color(0xffD5D3D3), // set border color
                                    width: 1.5), // set border width
                                borderRadius: const BorderRadius.all(
                                    Radius.circular(
                                        10.0)), // set rounded corner radius
                              ),
                              child: TextField(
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
                                  suffixIcon: IconButton(
                                    //  padding: const EdgeInsets.only(bottom: 30),
                                    icon: Icon(
                                        _passwordVisible1
                                            ? Icons.visibility_outlined
                                            : Icons.visibility_off_outlined,
                                        color: const Color(0xff868686),
                                        size: SizeConfig.imageSizeMultiplier! *
                                            5),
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
                            SizedBox(
                              height: SizeConfig.heightMultiplier! * 2.5,
                            ),
                            InkWell(
                              child: Container(
                                height: SizeConfig.heightMultiplier! * 7,
                                width: SizeConfig.widthMultiplier! * 90,
                                //   margin:
                                //  const EdgeInsets.symmetric(horizontal: 50),
                                decoration: BoxDecoration(
                                  color: Color(0xffEA2127),
                                  borderRadius: BorderRadius.circular(40),
                                ),
                                child: Center(
                                  child: Text(
                                    "${getLang(context, "Submit")}",
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize:
                                            SizeConfig.textMultiplier! * 2,
                                        fontWeight: FontWeight.normal,
                                        fontFamily: 'Arial'),
                                  ),
                                ),
                              ),
                              onTap: () {
                                if (passwordController1.text ==
                                    passwordController.text) {
                                  Navigator.of(context).push(MaterialPageRoute(
                                      builder: (context) => Login()));
                                } else {
                                  ScaffoldMessenger.of(context)
                                      .showSnackBar(snackBar);
                                }
                              },
                            ),
                          ]))),
                ])));
  }
}
