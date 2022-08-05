import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mse/E_comerce.dart';
import 'package:mse/ecomerce/eCommerce/ECommerceFunction/gridview.dart';
import 'package:mse/main.dart';
import 'applocal.dart';
import 'config.dart';

class Machinery extends StatefulWidget {
  const Machinery({Key? key}) : super(key: key);

  @override
  _MachineryState createState() => _MachineryState();
}

class _MachineryState extends State<Machinery> {
  final _formKey = GlobalKey<FormState>();
  AutovalidateMode mode = AutovalidateMode.disabled;
  String? lang;
  bool down = true;
  //  final GlobalKey _mesKey = GlobalKey();
  final GlobalKey _accKey = GlobalKey();
  bool checkboxValue1 = false;
  bool checkboxValue2 = false;
  bool checkboxValue3 = false;
  bool checkboxValue4 = false;
  @override
  void initState() {
    super.initState();

    setState(() {
      lang = mySharedPreferences!.getString('lang');
      //  arabicLanguage = lang == 'ar' ? true : false;
      print("in first step${lang}");
    });
  }

  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      autovalidateMode: mode,
      child: Scaffold(
        body: Stack(children: [
          Container(
            padding: EdgeInsets.only(
                top: SizeConfig.heightMultiplier! * 4,
                left: SizeConfig.widthMultiplier!,
                right: SizeConfig.widthMultiplier!),
            width: SizeConfig.widthMultiplier! * 100,
            height: SizeConfig.heightMultiplier! * 100,
            decoration: BoxDecoration(
              //  color: Colors.blue,
              borderRadius: BorderRadius.circular(18),
            ),
            child: IntrinsicHeight(
              child: Column(
                children: <Widget>[
                  Flexible(
                    flex: 2,
                    fit: FlexFit.loose,
                    child: Container(
                        margin: EdgeInsets.only(
                            top: SizeConfig.heightMultiplier! * 1.5,
                            //left: SizeConfig.widthMultiplier!,
                            // right: SizeConfig.widthMultiplier!,
                            bottom: SizeConfig.heightMultiplier! * 2),
                        width: SizeConfig.widthMultiplier! * 100,
                        height: SizeConfig.heightMultiplier! * 8,
                        decoration: BoxDecoration(
                          //  color: Colors.red,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Align(
                              alignment: Alignment.centerLeft,
                              child: IconButton(
                                onPressed: () {
                                  Navigator.of(context).push(MaterialPageRoute(
                                      builder: (context) => Ecom()));
                                },
                                icon: Icon(Icons.arrow_back_ios_sharp,
                                    color: Colors.black,
                                    size: SizeConfig.imageSizeMultiplier! * 5),
                              ),
                            ),
                            Expanded(
                                flex: 5,
                                child: Container(
                                    // color: Colors.amber,
                                    // padding: EdgeInsets.only(
                                    //   top: SizeConfig.heightMultiplier!),
                                    child: Align(
                                  alignment: Alignment.center,
                                  child: Text(
                                    "${getLang(context, "Machinery")}",
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize:
                                            SizeConfig.textMultiplier! * 2.4,
                                        fontWeight: FontWeight.bold,
                                        fontFamily: 'Arial'),
                                  ),
                                ))),
                            Expanded(
                              flex: 1,
                              child: Container(
                                // right: SizeConfig.heightMultiplier! * 4),
                                //height: SizeConfig.heightMultiplier! * 20,
                                //  color: Colors.red,
                                //  width: 10,
                                //height: 40,
                                child: Stack(
                                  children: [
                                    Align(
                                      alignment: Alignment.center,
                                      child: Icon(
                                        Icons.shopping_cart_outlined,
                                        color: Colors.grey[400],
                                        size: SizeConfig.imageSizeMultiplier! *
                                            7.5,
                                      ),
                                    ),
                                    Align(
                                        alignment: Alignment.topCenter,
                                        child: Container(
                                          width:
                                              SizeConfig.widthMultiplier! * 10,
                                          height:
                                              SizeConfig.widthMultiplier! * 10,
                                          //color: Colors.blue,
                                          // alignment: Alignment.topRight,
                                          margin: EdgeInsets.only(right: 7),
                                          child: Align(
                                            alignment: Alignment.topRight,
                                            child: Container(
                                              width:
                                                  SizeConfig.widthMultiplier! *
                                                      2.5,
                                              height:
                                                  SizeConfig.heightMultiplier! *
                                                      3,
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                color: Color(0xffea2127),
                                                border: Border.all(
                                                    color: Color(0xffea2127),
                                                    width: 1),
                                              ),
                                            ),
                                          ),
                                        )),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        )),
                  ),
                  Flexible(
                    flex: 1,
                    fit: FlexFit.loose,
                    child: Container(
                        margin: EdgeInsets.only(
                          //top: SizeConfig.heightMultiplier! * 1.5,
                          left: SizeConfig.widthMultiplier! * 3,
                          right: SizeConfig.widthMultiplier! * 3,
                        ),
                        padding: EdgeInsets.only(
                          //top: SizeConfig.heightMultiplier! * 1.5,
                          left: SizeConfig.widthMultiplier! * 4,
                          // right: SizeConfig.widthMultiplier! * 2,
                        ),
                        width: SizeConfig.widthMultiplier! * 100,
                        height: SizeConfig.heightMultiplier! * 7,
                        decoration: BoxDecoration(
                          color: Color(0xffDFDFDF),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: TextFormField(
                          textAlignVertical: TextAlignVertical.center,
                          textAlign:
                              lang == 'ar' ? TextAlign.right : TextAlign.left,
                          style: TextStyle(
                              color: Color(0xffBFBFC0),
                              fontSize: SizeConfig.textMultiplier! * 2),
                          decoration: InputDecoration(
                            suffixIcon: IconButton(
                              //  padding: const EdgeInsets.only(bottom: 30),
                              icon: Icon(Icons.search,
                                  color: const Color(0xff868686),
                                  size: SizeConfig.imageSizeMultiplier! * 8),
                              onPressed: () {},
                            ),
                            hintStyle: TextStyle(
                                color: Color(0xffC1C1C1),
                                fontSize: SizeConfig.textMultiplier! * 2.5,
                                fontFamily: "Arial"),
                            hintText: "${getLang(context, "Search")}",
                            border: InputBorder.none,
                          ),
                        )),
                  ),
                  Flexible(
                      flex: 3,
                      fit: FlexFit.loose,
                      child: Container(
                          margin: EdgeInsets.only(
                            top: SizeConfig.heightMultiplier! * 3,
                            left: SizeConfig.widthMultiplier! * 4,
                            right: SizeConfig.widthMultiplier! * 3,
                          ),
                          width: SizeConfig.widthMultiplier! * 100,
                          height: SizeConfig.heightMultiplier! * 7,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Align(
                                alignment: Alignment.center,
                                child: Text(
                                  "2",
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontSize:
                                          SizeConfig.textMultiplier! * 2.2,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: 'Arial'),
                                ),
                              ),
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Container(
                                  // color: Colors.amber,
                                  padding: EdgeInsets.only(
                                      left: SizeConfig.widthMultiplier! * 1.5),
                                  child: Align(
                                    alignment: Alignment.center,
                                    child: Text(
                                      "${getLang(context, "Machinery")}",
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontSize:
                                              SizeConfig.textMultiplier! * 2.2,
                                          fontWeight: FontWeight.bold,
                                          fontFamily: 'Arial'),
                                    ),
                                  ),
                                ),
                              ),
                              Expanded(
                                flex: 1,
                                child: Stack(
                                  clipBehavior: Clip.none,
                                  children: [
                                    Container(
                                      // height: 30,
                                      //   color: Colors.amber,

                                      child: Align(
                                        alignment: Alignment.centerRight,
                                        child: Container(
                                            width: SizeConfig.widthMultiplier! *
                                                30,
                                            decoration: BoxDecoration(
                                              color: Color(0xffDFDFDF),
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                            child: Row(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                children: [
                                                  Container(
                                                    //  color: Colors.green,
                                                    padding: EdgeInsets.only(
                                                        left: SizeConfig
                                                                .widthMultiplier! *
                                                            4),
                                                    child: Align(
                                                      alignment:
                                                          Alignment.center,
                                                      child: Text(
                                                        "${getLang(context, "Sort By")}",
                                                        style: TextStyle(
                                                            color: Colors.black,
                                                            fontSize: SizeConfig
                                                                    .textMultiplier! *
                                                                2.2,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            fontFamily:
                                                                'Arial'),
                                                      ),
                                                    ),
                                                  ),
                                                  Container(
                                                      //  color: Colors.blue,
                                                      width: 30,
                                                      alignment:
                                                          Alignment.centerLeft,
                                                      child: IconButton(
                                                        key: _accKey,
                                                        icon: Icon(down
                                                            ? Icons
                                                                .arrow_drop_down_outlined
                                                            : Icons
                                                                .arrow_drop_up_outlined),
                                                        onPressed: () {
                                                          setState(() {
                                                            down = down
                                                                ? false
                                                                : true;
                                                            print(down);
                                                            //  showPopUpMenuAtPosition(
                                                            //   context);
                                                          });
                                                        },
                                                      )),
                                                ])),
                                      ),
                                    ),
                                    //   if (!down)
                                    //  Positioned(
                                    //      bottom: -299,
                                    //      right: 2,
                                    //     child:
                                    //   ),
                                  ],
                                ),
                              ),
                            ],
                          ))),
                  Opacity(
                      opacity: down ? 1.0 : 0.2,
                      child: SingleChildScrollView(
                          physics: AlwaysScrollableScrollPhysics(),
                          child: Center(
                            child: Container(
                              margin: EdgeInsets.only(
                                  top: SizeConfig.heightMultiplier! * 2.5),
                              // width: SizeConfig.widthMultiplier! * 200,
                              height: SizeConfig.heightMultiplier! * 50,
                              decoration: BoxDecoration(
                                // color: Colors.red,
                                borderRadius: BorderRadius.circular(18),
                              ),
                            ),
                          )))
                ],
              ),
            ),
          ),
          if (!down)
            Align(
              alignment: Alignment(0.75, 0.15),
              child: Container(
                padding: EdgeInsets.only(
                    top: SizeConfig.heightMultiplier! * 1.5,
                    right: SizeConfig.widthMultiplier! * 2),
                decoration: BoxDecoration(
                  color: Color(0xffDFDFDF),
                  borderRadius: BorderRadius.circular(12),
                ),
                alignment: Alignment.center,
                height: SizeConfig.heightMultiplier! * 42,
                width: SizeConfig.widthMultiplier! * 65,
                child: Column(
                  children: [
                    Flexible(
                        flex: 1,
                        fit: FlexFit.loose,
                        child: Container(
                          margin: EdgeInsets.only(
                            left: SizeConfig.widthMultiplier! * 1.5,
                            right: SizeConfig.widthMultiplier! * 1.2,
                          ),
                          width: SizeConfig.widthMultiplier! * 100,
                          height: SizeConfig.heightMultiplier! * 8,
                          decoration: BoxDecoration(
                            //   color: Colors.red,
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Expanded(
                                flex: 2,
                                child: Align(
                                  alignment: Alignment.center,
                                  child: Container(
                                    width: SizeConfig.widthMultiplier! * 10,
                                    // height: SizeConfig.heightMultiplier! * 5,
                                    decoration: BoxDecoration(
                                      image: DecorationImage(
                                        fit: BoxFit.fitWidth,
                                        image: AssetImage('assets/select1.png'),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              Expanded(
                                  flex: 4,
                                  child: Container(
                                    // color: Colors.amber,
                                    // padding: EdgeInsets.only(
                                    //   top: SizeConfig.heightMultiplier!),
                                    child: Align(
                                      alignment: Alignment.center,
                                      child: Text(
                                        "Massy Ferguson",
                                        style: TextStyle(
                                            fontSize:
                                                SizeConfig.textMultiplier! * 2,
                                            fontWeight: FontWeight.w900,
                                            fontFamily: "Arial"),
                                      ),
                                    ),
                                  )),
                              Expanded(
                                flex: 1,
                                child: Center(
                                  child: Container(
                                    alignment: Alignment.center,
                                    width: 25.2,
                                    height: 25.2,
                                    color: Colors.white,
                                    child: Transform.scale(
                                      scale: 1.6,
                                      child: Checkbox(
                                        activeColor: Colors.white,
                                        checkColor: Color(0xff707070),
                                        value: checkboxValue1,
                                        onChanged: (value) {
                                          setState(() {
                                            checkboxValue1 = value!;
                                          });
                                        },
                                        shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.all(
                                                Radius.circular(5))),
                                        side: BorderSide(
                                            width: 0.5,
                                            color: Color(0xff707070)),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )),
                    Container(
                      margin: const EdgeInsets.only(left: 5.0, right: 5.0),
                      child: Divider(
                        thickness: 2,
                      ),
                    ),
                    Flexible(
                        flex: 1,
                        fit: FlexFit.loose,
                        child: Container(
                          margin: EdgeInsets.only(
                            left: SizeConfig.widthMultiplier! * 1.5,
                            right: SizeConfig.widthMultiplier! * 1.2,
                          ),
                          width: SizeConfig.widthMultiplier! * 100,
                          height: SizeConfig.heightMultiplier! * 8,
                          decoration: BoxDecoration(
                            //   color: Colors.red,
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Expanded(
                                flex: 2,
                                child: Align(
                                  alignment: Alignment.center,
                                  child: Container(
                                    width: SizeConfig.widthMultiplier! * 10,
                                    height: SizeConfig.heightMultiplier! * 20,
                                    decoration: BoxDecoration(
                                      image: DecorationImage(
                                        fit: BoxFit.fitWidth,
                                        image: AssetImage('assets/select2.png'),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              Expanded(
                                  flex: 4,
                                  child: Container(
                                    // color: Colors.amber,
                                    // padding: EdgeInsets.only(
                                    //   top: SizeConfig.heightMultiplier!),
                                    child: Align(
                                      alignment: Alignment.center,
                                      child: Text(
                                        "Mahindra Rise",
                                        style: TextStyle(
                                            fontSize:
                                                SizeConfig.textMultiplier! * 2,
                                            fontWeight: FontWeight.w900,
                                            fontFamily: "Arial"),
                                      ),
                                    ),
                                  )),
                              Expanded(
                                flex: 1,
                                child: Center(
                                  child: Container(
                                    alignment: Alignment.center,
                                    width: 25.2,
                                    height: 25.2,
                                    color: Colors.white,
                                    child: Transform.scale(
                                      scale: 1.6,
                                      child: Checkbox(
                                        // activeColor:
                                        //   Colors
                                        //     .white,
                                        activeColor: Colors.white,

                                        checkColor: Color(0xff707070),
                                        value: checkboxValue2,
                                        onChanged: (value) {
                                          setState(() {
                                            checkboxValue2 = value!;
                                          });
                                        },
                                        shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.all(
                                                Radius.circular(5))),
                                        side: BorderSide(
                                            width: 0.5,
                                            color: Color(0xff707070)),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )),
                    Container(
                      margin: const EdgeInsets.only(left: 5, right: 5),
                      child: Divider(
                        thickness: 2,
                      ),
                    ),
                    Flexible(
                        flex: 1,
                        fit: FlexFit.loose,
                        child: Container(
                          margin: EdgeInsets.only(
                            left: SizeConfig.widthMultiplier! * 1.5,
                            right: SizeConfig.widthMultiplier! * 1.2,
                          ),
                          width: SizeConfig.widthMultiplier! * 100,
                          height: SizeConfig.heightMultiplier! * 8,
                          decoration: BoxDecoration(
                            //   color: Colors.red,
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Expanded(
                                flex: 2,
                                child: Align(
                                  alignment: Alignment.center,
                                  child: Container(
                                    width: SizeConfig.widthMultiplier! * 10,
                                    height: SizeConfig.heightMultiplier! * 20,
                                    decoration: BoxDecoration(
                                      image: DecorationImage(
                                        fit: BoxFit.fitWidth,
                                        image: AssetImage('assets/select3.png'),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              Expanded(
                                  flex: 4,
                                  child: Container(
                                    // color: Colors.amber,
                                    // padding: EdgeInsets.only(
                                    //   top: SizeConfig.heightMultiplier!),
                                    child: Align(
                                      alignment: Alignment.center,
                                      child: Text(
                                        "Case IH",
                                        style: TextStyle(
                                            fontSize:
                                                SizeConfig.textMultiplier! *
                                                    2.5,
                                            fontWeight: FontWeight.w900,
                                            fontFamily: "Arial"),
                                      ),
                                    ),
                                  )),
                              Expanded(
                                flex: 1,
                                child: Center(
                                  child: Container(
                                    alignment: Alignment.center,
                                    width: 25.2,
                                    height: 25.2,
                                    color: Colors.white,
                                    child: Transform.scale(
                                      scale: 1.6,
                                      child: Checkbox(
                                        // activeColor:
                                        //   Colors
                                        //     .white,
                                        activeColor: Colors.white,
                                        checkColor: Color(0xff707070),
                                        value: checkboxValue3,
                                        onChanged: (value) {
                                          setState(() {
                                            checkboxValue3 = value!;
                                          });
                                        },
                                        shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.all(
                                                Radius.circular(5))),
                                        side: BorderSide(
                                            width: 0.5,
                                            color: Color(0xff707070)),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )),
                    Container(
                      margin: const EdgeInsets.only(left: 5, right: 5),
                      child: Divider(
                        thickness: 2,
                      ),
                    ),
                    Flexible(
                        flex: 1,
                        fit: FlexFit.loose,
                        child: Container(
                          margin: EdgeInsets.only(
                            left: SizeConfig.widthMultiplier! * 1.5,
                            right: SizeConfig.widthMultiplier! * 1.2,
                          ),
                          width: SizeConfig.widthMultiplier! * 100,
                          height: SizeConfig.heightMultiplier! * 8,
                          decoration: BoxDecoration(
                            //   color: Colors.red,
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Expanded(
                                flex: 2,
                                child: Align(
                                  alignment: Alignment.center,
                                  child: Container(
                                    width: SizeConfig.widthMultiplier! * 10,
                                    height: SizeConfig.heightMultiplier! * 20,
                                    decoration: BoxDecoration(
                                      image: DecorationImage(
                                        fit: BoxFit.fitWidth,
                                        image: AssetImage('assets/select4.png'),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              Expanded(
                                  flex: 4,
                                  child: Container(
                                    // color: Colors.amber,
                                    // padding: EdgeInsets.only(
                                    //   top: SizeConfig.heightMultiplier!),
                                    child: Align(
                                      alignment: Alignment.center,
                                      child: Text(
                                        "Escorts Group",
                                        style: TextStyle(
                                            fontSize:
                                                SizeConfig.textMultiplier! * 2,
                                            fontWeight: FontWeight.w900,
                                            fontFamily: "Arial"),
                                      ),
                                    ),
                                  )),
                              Expanded(
                                flex: 1,
                                child: Center(
                                  child: Container(
                                    alignment: Alignment.center,
                                    width: 25.2,
                                    height: 25.2,
                                    color: Colors.white,
                                    child: Transform.scale(
                                      scale: 1.6,
                                      child: Checkbox(
                                        // activeColor:
                                        //   Colors
                                        //     .white,
                                        activeColor: Colors.white,
                                        checkColor: Color(0xff707070),
                                        value: checkboxValue4,
                                        onChanged: (value) {
                                          setState(() {
                                            checkboxValue4 = value!;
                                          });
                                        },
                                        shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.all(
                                                Radius.circular(5))),
                                        side: BorderSide(
                                            width: 0.5,
                                            color: Color(0xff707070)),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )),
                  ],
                ),
              ),
            ),
        ]),
      ),
    );
  }

  void getCheckBoxValue(bool value) {
    if (checkboxValue1 == false) {
      // Put your code here which you want to execute on CheckBox Checked.
      setState(() {
        checkboxValue1 = true;
        print('Checkbox is CHECKED');
      });
    } else {
      // Put your code here which you want to execute on CheckBox Un-Checked.
      setState(() {
        checkboxValue1 = false;
        print('Checkbox is UN-CHECKED');
      });
    }
  }

  void showPopUpMenuAtPosition(BuildContext context) {
    final RenderBox renderBox =
        _accKey.currentContext?.findRenderObject() as RenderBox;
    final Size size = renderBox.size;
    final Offset offset = renderBox.localToGlobal(Offset.zero);
    showMenu(
        context: context,
        position: RelativeRect.fromLTRB(
            offset.dx - SizeConfig.widthMultiplier! * 31,
            offset.dy + size.height + SizeConfig.heightMultiplier!,
            offset.dx + size.width,
            offset.dy + size.height),
        items: [
          PopupMenuItem<String>(child: const Text('menu option 1'), value: '1'),
          PopupMenuItem<String>(child: const Text('menu option 2'), value: '2'),
          PopupMenuItem<String>(child: const Text('menu option 3'), value: '3'),
        ],
        elevation: 8.0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(15.0),
          ),
        )).then<void>((String? itemSelected) async {
      if (itemSelected == null) return;

      if (itemSelected == "1") {
        //code here
      } else if (itemSelected == "2") {
        //code here
      } else {
        //code here
      }
    }
        // other code as above
        );
  }
}
