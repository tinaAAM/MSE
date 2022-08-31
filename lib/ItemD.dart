import 'package:flutter/material.dart';
import 'package:mse/cart.dart';
import 'package:mse/classe/oneRecordID.dart';
import 'package:mse/classe/storItem.dart';
import 'package:mse/config.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:mse/main.dart';
import 'package:intl/intl.dart' as intl;
import 'package:readmore/readmore.dart';

class ItemD extends StatefulWidget {
  OneRecordId Machineries;
  ItemD({Key? key, required this.Machineries}) : super(key: key);

  @override
  _ItemDState createState() => _ItemDState();
}

class _ItemDState extends State<ItemD> {
  final formatter = intl.NumberFormat.decimalPattern();
  int index = 1;
  bool down = true;
  bool whiteHeart1 = true;
  List<bool> name = [true, false, false];
  String description =
      "Flutter is Google’s mobile UI framework for crafting high-quality native interfaces on iOS and Android in record time. Flutter works with existing code, is used by developers and organizations around the world, and is free and open source.";

  late double total;

  var cardKey = GlobalKey();

  bool expanded = false;

  var flexNo = 2;
  bool expand = false;
  var lang;
  @override
  void initState() {
    // TODO: implement initState

    setState(() {
      lang = mySharedPreferences!.getString('lang');
      mySharedPreferences!.setInt('index', index);
      print("the code is ${widget.Machineries.brand_code}");
      description = lang == 'en'
          ? widget.Machineries.item_description_english.length > 0
              ? widget.Machineries.item_description_english
              : "No description"
          : widget.Machineries.item_description_arabic.length > 0
              ? widget.Machineries.item_description_arabic
              : "لا يوجد وصف";
      total = double.parse(widget.Machineries.price);
      print(total);
    });
    super.initState();
  }

  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            //color: Colors.red,
            margin: EdgeInsets.only(
                top: SizeConfig.heightMultiplier! * 4,
                left: SizeConfig.widthMultiplier! * 4,
                right: SizeConfig.widthMultiplier! * 4,
                bottom: SizeConfig.heightMultiplier!),
            height: SizeConfig.heightMultiplier! * 200,
            child: Column(
              mainAxisAlignment:
                  MainAxisAlignment.start, //Center Row contents horizontally,
              crossAxisAlignment:
                  CrossAxisAlignment.start, //Center Row contents vertically,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment
                      .start, //Center Row contents horizontally,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Container(
                        // color: Colors.green,
                        width: SizeConfig.widthMultiplier! * 45,
                        height: SizeConfig.heightMultiplier! * 15,
                        child: Column(
                            mainAxisAlignment: MainAxisAlignment
                                .start, //Center Row contents horizontally,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Align(
                                alignment: lang == 'en'
                                    ? Alignment.centerLeft
                                    : Alignment.centerRight,
                                child: Text(
                                  lang == "en"
                                      ? widget.Machineries.item_name_english
                                      : (widget.Machineries.item_name_arabic
                                                  .length >
                                              0)
                                          ? widget.Machineries.item_name_arabic
                                          : "no arabic name",
                                  style: TextStyle(
                                      color: Color(0xff707071),
                                      fontSize: SizeConfig.textMultiplier! * 2,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              SizedBox(
                                height: widget.Machineries.brand_code != "-1"
                                    ? SizeConfig.heightMultiplier!
                                    : SizeConfig.heightMultiplier! * 2,
                              ),
                              if (widget.Machineries.brand_code != "-1")
                                Align(
                                  alignment: lang == 'en'
                                      ? Alignment.centerLeft
                                      : Alignment.centerRight,
                                  child: Text(
                                    lang == 'en'
                                        ? widget.Machineries.brand_name_en
                                        : widget.Machineries.brand_name_ar,
                                    style: TextStyle(
                                        color: Colors.red,
                                        fontSize:
                                            SizeConfig.textMultiplier! * 1.8,
                                        fontWeight: FontWeight.normal),
                                  ),
                                ),
                              if (widget.Machineries.brand_code != "-1")
                                SizedBox(
                                  height: SizeConfig.heightMultiplier!,
                                ),
                              Align(
                                alignment: lang == 'en'
                                    ? Alignment.centerLeft
                                    : Alignment.centerRight,
                                child: Text(
                                  widget.Machineries.item_code,
                                  style: TextStyle(
                                      color: Color(0xff707071),
                                      fontSize:
                                          SizeConfig.textMultiplier! * 1.5,
                                      fontWeight: FontWeight.normal),
                                ),
                              ),
                            ]),
                      ),
                    ),
                    //Spacer(),
                    Container(
                      //color: Colors.blue,
                      width: SizeConfig.widthMultiplier! * 45,
                      height: SizeConfig.heightMultiplier! * 15,
                      child: Column(
                          mainAxisAlignment: MainAxisAlignment
                              .start, //Center Row contents horizontally,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment
                                  .center, //Center Row contents horizontally,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: Text(
                                    formatter.format(total).toString(),
                                    style: TextStyle(
                                        color: Colors.red,
                                        fontSize:
                                            SizeConfig.textMultiplier! * 2,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: Text(
                                    " SDG",
                                    style: TextStyle(
                                        color: Color(0xff707071),
                                        fontSize:
                                            SizeConfig.textMultiplier! * 2,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(
                              height: SizeConfig.heightMultiplier! * 2,
                            ),
                            Align(
                                alignment: Alignment.center,
                                child: Padding(
                                  padding: EdgeInsets.only(right: 0),
                                  child: Container(
                                      alignment: Alignment.center,
                                      width: SizeConfig.widthMultiplier! * 30,
                                      height: SizeConfig.heightMultiplier! * 6,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(
                                          color: Color(0xffe2e2e2),
                                        ),
                                      ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment
                                            .center, //Center Row contents horizontally,
                                        crossAxisAlignment: CrossAxisAlignment
                                            .center, //Center Row contents vertically,
                                        children: [
                                          InkWell(
                                            child: Container(
                                              alignment: Alignment.centerLeft,
                                              width:
                                                  SizeConfig.widthMultiplier! *
                                                      9,
                                              height:
                                                  SizeConfig.heightMultiplier! *
                                                      5,
                                              decoration: BoxDecoration(
                                                color: Color(0xffE2E2E2),
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                              ),
                                              child: Align(
                                                alignment: Alignment.center,
                                                child: Text(
                                                  "-",
                                                  style: TextStyle(
                                                      color: Colors.black,
                                                      fontSize: SizeConfig
                                                              .textMultiplier! *
                                                          3,
                                                      fontWeight:
                                                          FontWeight.normal),
                                                ),
                                              ),
                                            ),
                                            onTap: () {
                                              if (double.parse(widget
                                                      .Machineries.price) >
                                                  0) {
                                                if (index == 1) {
                                                  setState(() {
                                                    mySharedPreferences!
                                                        .setInt('index', index);
                                                  });
                                                } else {
                                                  setState(() {
                                                    index = index - 1;
                                                    mySharedPreferences!
                                                        .setInt('index', index);
                                                    total = total -
                                                        double.parse(widget
                                                            .Machineries.price);
                                                  });
                                                }
                                              } else {
                                                ScaffoldMessenger.of(context)
                                                    .showSnackBar(SnackBar(
                                                  content: Text(lang == 'en'
                                                      ? "No price attach to item"
                                                      : "سعر غير متوفر"),
                                                  backgroundColor: Colors.red,
                                                ));
                                              }
                                            },
                                          ),
                                          Container(
                                            alignment: Alignment.centerLeft,
                                            width:
                                                SizeConfig.widthMultiplier! * 8,
                                            height:
                                                SizeConfig.heightMultiplier! *
                                                    5,
                                            child: Align(
                                              alignment: Alignment.center,
                                              child: Text(
                                                "$index",
                                                style: TextStyle(
                                                    color: Colors.black,
                                                    fontSize: SizeConfig
                                                            .textMultiplier! *
                                                        2.5,
                                                    fontWeight:
                                                        FontWeight.normal),
                                              ),
                                            ),
                                          ),
                                          InkWell(
                                            child: Container(
                                              alignment: Alignment.centerLeft,
                                              width:
                                                  SizeConfig.widthMultiplier! *
                                                      9,
                                              height:
                                                  SizeConfig.heightMultiplier! *
                                                      5,
                                              decoration: BoxDecoration(
                                                color: Color(0xffE2E2E2),
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                              ),
                                              child: Align(
                                                alignment: Alignment.center,
                                                child: Text(
                                                  "+",
                                                  style: TextStyle(
                                                      color: Colors.black,
                                                      fontSize: SizeConfig
                                                              .textMultiplier! *
                                                          3,
                                                      fontWeight:
                                                          FontWeight.normal),
                                                ),
                                              ),
                                            ),
                                            onTap: () {
                                              print(
                                                  "=============================${widget.Machineries.available_qty}");
                                              setState(() {
                                                if (double.parse(widget
                                                        .Machineries.price) >
                                                    0) {
                                                  if (int.parse(widget
                                                              .Machineries
                                                              .available_qty) -
                                                          index >=
                                                      1) {
                                                    index = index + 1;
                                                    mySharedPreferences!
                                                        .setInt('index', index);
                                                    total = total +
                                                        double.parse(widget
                                                            .Machineries.price);
                                                  } else {
                                                    ScaffoldMessenger.of(
                                                            context)
                                                        .showSnackBar(SnackBar(
                                                      content: Text(lang == 'en'
                                                          ? "You cant add more"
                                                          : "لا يمكنك إضافة سلعة"),
                                                      backgroundColor:
                                                          Colors.red,
                                                    ));
                                                  }
                                                } else {
                                                  ScaffoldMessenger.of(context)
                                                      .showSnackBar(SnackBar(
                                                    content: Text(lang == 'en'
                                                        ? "No price attach to item"
                                                        : "سعر غير متوفر"),
                                                    backgroundColor: Colors.red,
                                                  ));
                                                }
                                              });
                                            },
                                          )
                                        ],
                                      )),
                                ))
                          ]),
                    )
                  ],
                ),
                SizedBox(
                  height: SizeConfig.heightMultiplier! * 1.2,
                ),
                Row(children: <Widget>[
                  Expanded(
                    child: new Container(
                        margin: const EdgeInsets.only(left: 10.0, right: 20.0),
                        child: Divider(
                          color: Colors.red,
                          height: 36,
                        )),
                  ),
                  Text(lang == "en" ? "Description" : "المواصفات",
                      style: TextStyle(
                          fontFamily: 'Arial',
                          color: Colors.red,
                          fontSize: SizeConfig.textMultiplier! * 1.5)),
                  Expanded(
                    child: new Container(
                        margin: const EdgeInsets.only(left: 20.0, right: 10.0),
                        child: Divider(
                          color: Colors.red,
                          height: 36,
                        )),
                  ),
                ]),
                Padding(
                  padding: EdgeInsets.only(left: 0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment
                        .start, //Center Row contents horizontally,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                          child: ReadMoreText(
                        description,
                        trimLines: 2,
                        textAlign: TextAlign.justify,
                        colorClickableText: Colors.black,
                        trimMode: TrimMode.Line,
                        trimCollapsedText: 'Show more',
                        trimExpandedText: 'Show less',
                        style: TextStyle(
                            fontSize: SizeConfig.textMultiplier! * 2,
                            fontWeight: FontWeight.normal,
                            color: Colors.black),
                        moreStyle: TextStyle(
                            fontSize: SizeConfig.textMultiplier! * 2,
                            fontWeight: FontWeight.normal,
                            color: Colors.red),
                        lessStyle: TextStyle(
                            fontSize: SizeConfig.textMultiplier! * 2,
                            fontWeight: FontWeight.normal,
                            color: Colors.red),
                      ))
                    ],
                  ),
                ),
                /* SizedBox(
                    height: SizeConfig.heightMultiplier!,
                  ),
                  Row(
                      mainAxisAlignment: MainAxisAlignment
                          .start, //Center Row contents horizontally,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: EdgeInsets.only(left: 0),
                          width: SizeConfig.widthMultiplier! * 18,
                          // color: Colors.red,
                          height: SizeConfig.heightMultiplier! * 5,
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              "Details",
                              style: TextStyle(
                                  color: Colors.black,
                                  fontSize: SizeConfig.textMultiplier! * 2,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      ]),
                  Expanded(
                    flex: 2,
                    child: InkWell(
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Container(
                              width: SizeConfig.widthMultiplier! * 100,
                              margin: EdgeInsets.only(
                                top: SizeConfig.heightMultiplier!,
                                left: SizeConfig.widthMultiplier!,
                                right: SizeConfig.widthMultiplier!,
                              ),
                              decoration: BoxDecoration(
                                // color: Colors.red,
                                borderRadius: BorderRadius.circular(15),
                                border: Border.all(
                                  color: Color(0xffE2e2e2),
                                ),
                                // color: Colors.amber,
                                //   decoration: BoxDecoration(
                                // color: Colors.red,
                                //    borderRadius: BorderRadius.circular(15),
                                //    border: Border.all(
                                //      color: Color(0xffE2e2e2),
                                ////     ),
                                // ),
                                //color: Colors.yellow,
                                //height: SizeConfig.heightMultiplier! * 100,
                              ),
                              child: Column(
                                  mainAxisAlignment: MainAxisAlignment
                                      .start, //Center Column contents vertically,
                                  crossAxisAlignment: CrossAxisAlignment
                                      .start, //Center Column contents horizontally,
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.only(
                                        top: SizeConfig.heightMultiplier! * 2.2,
                                      ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment
                                            .center, //Center Row contents horizontally,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "Technical Details",
                                            style: TextStyle(
                                                color: Colors.black,
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        2,
                                                fontWeight: FontWeight.bold,
                                                fontFamily: 'Arial'),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(
                                          top: SizeConfig.heightMultiplier! * 5,
                                          left: SizeConfig.widthMultiplier! * 5,
                                          right:
                                              SizeConfig.widthMultiplier! * 5,
                                          bottom:
                                              SizeConfig.heightMultiplier! * 2),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment
                                            .center, //Center Row contents horizontally,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "No.of Cylinder",
                                            style: TextStyle(
                                                color: Colors.black,
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        2,
                                                fontWeight: FontWeight.normal,
                                                fontFamily: 'Arial'),
                                          ),
                                          Spacer(),
                                          Text(
                                            "1",
                                            style: TextStyle(
                                                color: Colors.black,
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        2,
                                                fontWeight: FontWeight.normal,
                                                fontFamily: 'Arial'),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Container(
                                      margin: const EdgeInsets.only(
                                          left: 15, right: 15),
                                      child: Divider(
                                        thickness: 1,
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(
                                          top: SizeConfig.heightMultiplier! * 2,
                                          left: SizeConfig.widthMultiplier! * 5,
                                          right:
                                              SizeConfig.widthMultiplier! * 5,
                                          bottom:
                                              SizeConfig.heightMultiplier! * 2),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment
                                            .center, //Center Row contents horizontally,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "HP Range",
                                            style: TextStyle(
                                                color: Colors.black,
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        2,
                                                fontWeight: FontWeight.normal,
                                                fontFamily: 'Arial'),
                                          ),
                                          Spacer(),
                                          Text(
                                            "15 HP",
                                            style: TextStyle(
                                                color: Colors.black,
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        2,
                                                fontWeight: FontWeight.normal,
                                                fontFamily: 'Arial'),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Container(
                                      margin: const EdgeInsets.only(
                                          left: 15, right: 15),
                                      child: Divider(
                                        thickness: 1,
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(
                                          top: SizeConfig.heightMultiplier! * 2,
                                          left: SizeConfig.widthMultiplier! * 5,
                                          right:
                                              SizeConfig.widthMultiplier! * 5,
                                          bottom:
                                              SizeConfig.heightMultiplier! * 2),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment
                                            .center, //Center Row contents horizontally,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "Capacity",
                                            style: TextStyle(
                                                color: Colors.black,
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        2,
                                                fontWeight: FontWeight.normal,
                                                fontFamily: 'Arial'),
                                          ),
                                          Spacer(),
                                          Text(
                                            "863 .5 CC",
                                            style: TextStyle(
                                                color: Colors.black,
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        2,
                                                fontWeight: FontWeight.normal,
                                                fontFamily: 'Arial'),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Container(
                                      margin: const EdgeInsets.only(
                                          left: 15, right: 15),
                                      child: Divider(
                                        thickness: 1,
                                      ),
                                    ),
                                  ] //Center Row contents vertically,)],
                                  ),
                            ),
                            Positioned(
                              right: SizeConfig.widthMultiplier! * 35,
                              bottom: SizeConfig.heightMultiplier! * -2.8,
                              child: InkWell(
                                  child: Container(
                                    // alignment: Alignment.center,

                                    width: SizeConfig.widthMultiplier! * 25,
                                    height: SizeConfig.heightMultiplier! * 6,
                                    decoration: BoxDecoration(
                                      color: Color(0xffE2E2E2),
                                      borderRadius: BorderRadius.circular(18),
                                    ),
                                    child: Align(
                                        alignment: Alignment.center,
                                        child: Container(
                                          width:
                                              SizeConfig.widthMultiplier! * 30,
                                          height:
                                              SizeConfig.heightMultiplier! * 6,
                                          //  color: Colors.amber,
                                          child: Center(
                                              child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .center, //Center Row contents horizontally,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: [
                                                Text(
                                                  "See all",
                                                  style: TextStyle(
                                                      color: Colors.black,
                                                      fontSize: SizeConfig
                                                              .textMultiplier! *
                                                          2.2,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                      fontFamily: 'Arial'),
                                                ),
                                                Center(
                                                  child: Icon(down
                                                      ? Icons
                                                          .arrow_drop_down_outlined
                                                      : Icons
                                                          .arrow_drop_up_outlined),
                                                ),
                                              ])),
                                        )),
                                  ),
                                  onTap: () {
                                    print("on tap ");
                                    setState(() {
                                      down = !down;
                                    });
                                  }),
                            ),
                          ],
                        ),
                        onTap: () {
                          print("on tap ");
                          setState(() {
                            down = !down;
                          });
                        }),
                  ),
                  SizedBox(
                    height: SizeConfig.heightMultiplier! * 3,
                  ),
                  Row(
                      mainAxisAlignment: MainAxisAlignment
                          .start, //Center Row contents horizontally,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: EdgeInsets.only(left: 0),
                          width: SizeConfig.widthMultiplier! * 25,
                          //  color: Colors.red,
                          height: SizeConfig.heightMultiplier! * 5,
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              "Reviews",
                              style: TextStyle(
                                  color: Colors.black,
                                  fontSize: SizeConfig.textMultiplier! * 2,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      ]),
                  Container(
                      margin: EdgeInsets.only(
                        top: SizeConfig.heightMultiplier!,
                      ),
                      //width: 50,
                      height: SizeConfig.heightMultiplier! * 25,
                      decoration: BoxDecoration(
                          //   color: Colors.red,
                          ),
                      child: Padding(
                          padding: EdgeInsets.only(
                              // top: SizeConfig.heightMultiplier!,
                              bottom: SizeConfig.heightMultiplier!,
                              left: SizeConfig.widthMultiplier!,
                              right: SizeConfig.widthMultiplier!),
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: PageView.builder(
                              padEnds: false,
                              scrollDirection: Axis.horizontal,
                              controller: PageController(
                                  viewportFraction: 0.7, initialPage: 1),
                              onPageChanged: (int index) =>
                                  setState(() => _index = index),
                              itemCount: 3,
                              itemBuilder: (context, i) {
                                return Container(
                                    // color: Colors.blue,
                                    // width: 10,
                                    margin: EdgeInsets.only(
                                        top: SizeConfig.heightMultiplier!,
                                        bottom: SizeConfig.heightMultiplier!,
                                        left: SizeConfig.widthMultiplier!,
                                        right: SizeConfig.widthMultiplier!),
                                    decoration: BoxDecoration(
                                      // color: Colors.blue,
                                      borderRadius: BorderRadius.circular(18),
                                      border: Border.all(
                                        color:
                                            Color.fromARGB(255, 185, 185, 185),
                                      ),
                                    ),
                                    child: Column(
                                        mainAxisAlignment: MainAxisAlignment
                                            .start, //Center Column contents vertically,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                              mainAxisAlignment: MainAxisAlignment
                                                  .center, //Center Column contents vertically,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: [
                                                Container(
                                                    padding: EdgeInsets.only(
                                                      top: SizeConfig
                                                          .heightMultiplier!,
                                                      left: SizeConfig
                                                          .widthMultiplier!,
                                                    ),
                                                    //   color: Colors.amber,
                                                    height: SizeConfig
                                                            .heightMultiplier! *
                                                        8,
                                                    width: SizeConfig
                                                            .widthMultiplier! *
                                                        30,
                                                    child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .start, //Center Column contents vertically,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,

                                                      children: [
                                                        Container(
                                                          child: CircleAvatar(
                                                              radius: (20),
                                                              backgroundColor:
                                                                  Colors.white,
                                                              child: ClipRRect(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            25),
                                                                child: Image.asset(
                                                                    "assets/profile.jpg"),
                                                              )),
                                                        ),
                                                        SizedBox(
                                                            width: SizeConfig
                                                                    .widthMultiplier! *
                                                                2),
                                                        Expanded(
                                                            child: Container(
                                                          alignment: Alignment
                                                              .centerLeft,
                                                          child: Text(
                                                            "Bongani",
                                                            style: TextStyle(
                                                                color: Colors
                                                                    .black,
                                                                fontSize: SizeConfig
                                                                        .textMultiplier! *
                                                                    1.5,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold),
                                                          ),
                                                        )),
                                                      ],
                                                    )),
                                                Spacer(),
                                                Container(
                                                    // color: Colors.red,
                                                    padding: EdgeInsets.only(
                                                        top: SizeConfig
                                                            .heightMultiplier!,
                                                        right: 0),
                                                    height: SizeConfig
                                                            .heightMultiplier! *
                                                        10,
                                                    width: SizeConfig
                                                            .widthMultiplier! *
                                                        30,
                                                    child: Column(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .start, //Center Column contents vertically,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .end,
                                                      children: [
                                                        Padding(
                                                          padding: EdgeInsets.only(
                                                              top: SizeConfig
                                                                      .heightMultiplier! *
                                                                  1.2,
                                                              right: SizeConfig
                                                                  .heightMultiplier!),
                                                          child: RatingBar(
                                                            initialRating: 3,
                                                            direction:
                                                                Axis.horizontal,
                                                            allowHalfRating:
                                                                true,
                                                            itemCount: 5,
                                                            itemSize: SizeConfig
                                                                    .imageSizeMultiplier! *
                                                                3,
                                                            ratingWidget:
                                                                RatingWidget(
                                                              full: Icon(
                                                                Icons.star,
                                                                color: Colors
                                                                    .amber,
                                                              ),
                                                              half: Icon(
                                                                Icons
                                                                    .star_border_outlined,
                                                                color: Colors
                                                                    .amber,
                                                              ),
                                                              empty: Icon(
                                                                Icons
                                                                    .star_border_outlined,
                                                                color: Colors
                                                                    .amber,
                                                              ),
                                                            ),
                                                            itemPadding: EdgeInsets
                                                                .symmetric(
                                                                    horizontal:
                                                                        0.1),
                                                            onRatingUpdate:
                                                                (rating) {
                                                              //  print(rating);
                                                            },
                                                          ),
                                                        )
                                                      ],
                                                    ))
                                              ]),
                                          Expanded(
                                              child: Padding(
                                                  padding: EdgeInsets.symmetric(
                                                      horizontal: SizeConfig
                                                              .widthMultiplier! *
                                                          2),
                                                  child: ReadMoreText(
                                                    'Lorem ipsum, or lipsum as it is sometimes known, is dummy text used in laying out print, graphic or web designs.',
                                                    trimLines: 5,
                                                    textAlign:
                                                        TextAlign.justify,
                                                    colorClickableText:
                                                        Colors.black,
                                                    trimMode: TrimMode.Line,
                                                    style: TextStyle(
                                                        fontSize: SizeConfig
                                                                .textMultiplier! *
                                                            1.5,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.black),
                                                    moreStyle: TextStyle(
                                                        fontSize: 14,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color: Colors.red),
                                                    lessStyle: TextStyle(
                                                        fontSize: 14,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color: Colors.red),
                                                  )))
                                        ]) //Center Column contents horizontally,children: [],)
                                    );
                              },
                            ),
                          ))),
                  Row(
                      mainAxisAlignment: MainAxisAlignment
                          .start, //Center Row contents horizontally,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: EdgeInsets.only(left: 0),
                          width: SizeConfig.widthMultiplier! * 50,
                          // color: Colors.red,
                          height: SizeConfig.heightMultiplier! * 6,
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              "Write you review",
                              style: TextStyle(
                                  color: Colors.black,
                                  fontSize: SizeConfig.textMultiplier! * 2,
                                  fontWeight: FontWeight.normal),
                            ),
                          ),
                        ),
                      ]),
                  Container(
                      width: SizeConfig.widthMultiplier! * 98,
                      height: SizeConfig.heightMultiplier! * 6,
                      padding: EdgeInsets.symmetric(
                          horizontal: SizeConfig.widthMultiplier! * 1.5),
                      // color: Colors.red,
                      child: TextField(
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: SizeConfig.textMultiplier! * 2,
                              fontWeight: FontWeight.normal),
                          autocorrect: true,
                          decoration: InputDecoration(
                            suffixIcon: Icon(
                              Icons.send_outlined,
                              color: Color(0xffE2e2e2),
                            ),
                            hintText: 'Type Text Here',
                            hintStyle: TextStyle(
                                color: Color(0xffE2e2e2),
                                fontSize: SizeConfig.textMultiplier! * 2,
                                fontWeight: FontWeight.normal),
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Color(0xffE2e2e2)),
                            ),
                            focusedBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Color(0xffE2e2e2)),
                            ),
                          ))),
                  SizedBox(
                    height: SizeConfig.heightMultiplier! * 5,
                  ),
                  Padding(
                    padding: EdgeInsets.only(left: 0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment
                          .start, //Center Row contents horizontally,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                            child: ReadMoreText(
                          'Lorem ipsum, or lipsum as it is sometimes known, is dummy text used in laying out print, graphic or web designs.',
                          trimLines: 2,
                          textAlign: TextAlign.justify,
                          colorClickableText: Colors.black,
                          trimMode: TrimMode.Line,
                          trimCollapsedText: 'Show more',
                          trimExpandedText: 'Show less',
                          style: TextStyle(
                              fontSize: SizeConfig.textMultiplier! * 2,
                              fontWeight: FontWeight.normal,
                              color: Colors.black),
                          moreStyle: TextStyle(
                              fontSize: SizeConfig.textMultiplier! * 2,
                              fontWeight: FontWeight.normal,
                              color: Colors.red),
                          lessStyle: TextStyle(
                              fontSize: SizeConfig.textMultiplier! * 2,
                              fontWeight: FontWeight.normal,
                              color: Colors.red),
                        ))
                      ],
                    ),
                  ),*/
                // Spacer(),
              ],
            ),
          ),
          if (!down)
            Container(
              // color: Colors.red,
              margin: EdgeInsets.only(
                  top: SizeConfig.heightMultiplier! * 4,
                  left: SizeConfig.widthMultiplier! * 4,
                  right: SizeConfig.widthMultiplier! * 4,
                  bottom: SizeConfig.heightMultiplier!),
              height: SizeConfig.heightMultiplier! * 155,
              child: Column(
                  mainAxisAlignment: MainAxisAlignment
                      .start, //Center Row contents horizontally,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    InkWell(
                      child: Stack(
                        clipBehavior: Clip.none,
                        // fit: StackFit.passthrough,
                        children: [
                          Container(
                              //constraints: BoxConstraints.expand(),
                              margin: EdgeInsets.only(
                                  top: SizeConfig.heightMultiplier! * 4,
                                  left: SizeConfig.widthMultiplier! * 4,
                                  right: SizeConfig.widthMultiplier! * 4,
                                  bottom: SizeConfig.heightMultiplier! * 4),
                              //    color: Colors.amber,
                              decoration: BoxDecoration(
                                //  color: Colors.red,
                                borderRadius: BorderRadius.circular(15),
                                border: Border.all(
                                  color: Color(0xffE2e2e2),
                                ),
                              ),
                              height: SizeConfig.heightMultiplier! * 145,
                              child: Column(
                                  mainAxisAlignment: MainAxisAlignment
                                      .start, //Center Row contents horizontally,
                                  crossAxisAlignment: CrossAxisAlignment
                                      .start, //Center Row contents vertically,
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.only(
                                        top: SizeConfig.heightMultiplier! * 2.2,
                                      ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment
                                            .center, //Center Row contents horizontally,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "Technical Details",
                                            style: TextStyle(
                                                color: Colors.black,
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        2,
                                                fontWeight: FontWeight.bold,
                                                fontFamily: 'Arial'),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(
                                          top: SizeConfig.heightMultiplier! * 5,
                                          left: SizeConfig.widthMultiplier! * 5,
                                          right:
                                              SizeConfig.widthMultiplier! * 5,
                                          bottom:
                                              SizeConfig.heightMultiplier! * 2),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment
                                            .center, //Center Row contents horizontally,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "No.of Cylinder",
                                            style: TextStyle(
                                                color: Colors.black,
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        2,
                                                fontWeight: FontWeight.normal,
                                                fontFamily: 'Arial'),
                                          ),
                                          Spacer(),
                                          Text(
                                            "1",
                                            style: TextStyle(
                                                color: Colors.black,
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        2,
                                                fontWeight: FontWeight.normal,
                                                fontFamily: 'Arial'),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Container(
                                      margin: const EdgeInsets.only(
                                          left: 15, right: 15),
                                      child: Divider(
                                        thickness: 1,
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(
                                          top: SizeConfig.heightMultiplier! * 2,
                                          left: SizeConfig.widthMultiplier! * 5,
                                          right:
                                              SizeConfig.widthMultiplier! * 5,
                                          bottom:
                                              SizeConfig.heightMultiplier! * 2),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment
                                            .center, //Center Row contents horizontally,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "HP Range",
                                            style: TextStyle(
                                                color: Colors.black,
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        2,
                                                fontWeight: FontWeight.normal,
                                                fontFamily: 'Arial'),
                                          ),
                                          Spacer(),
                                          Text(
                                            "15 HP",
                                            style: TextStyle(
                                                color: Colors.black,
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        2,
                                                fontWeight: FontWeight.normal,
                                                fontFamily: 'Arial'),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Container(
                                      margin: const EdgeInsets.only(
                                          left: 15, right: 15),
                                      child: Divider(
                                        thickness: 1,
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(
                                          top: SizeConfig.heightMultiplier! * 2,
                                          left: SizeConfig.widthMultiplier! * 5,
                                          right:
                                              SizeConfig.widthMultiplier! * 5,
                                          bottom:
                                              SizeConfig.heightMultiplier! * 2),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment
                                            .center, //Center Row contents horizontally,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "Capacity",
                                            style: TextStyle(
                                                color: Colors.black,
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        2,
                                                fontWeight: FontWeight.normal,
                                                fontFamily: 'Arial'),
                                          ),
                                          Spacer(),
                                          Text(
                                            "863 .5 CC",
                                            style: TextStyle(
                                                color: Colors.black,
                                                fontSize:
                                                    SizeConfig.textMultiplier! *
                                                        2,
                                                fontWeight: FontWeight.normal,
                                                fontFamily: 'Arial'),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Container(
                                      margin: const EdgeInsets.only(
                                          left: 15, right: 15),
                                      child: Divider(
                                        thickness: 1,
                                      ),
                                    ),
                                  ])),
                          Positioned(
                            right: SizeConfig.widthMultiplier! * 38,
                            bottom: SizeConfig.heightMultiplier! * 0.8,
                            child: InkWell(
                                child: Container(
                                  // alignment: Alignment.center,

                                  width: SizeConfig.widthMultiplier! * 25,
                                  height: SizeConfig.heightMultiplier! * 6,
                                  decoration: BoxDecoration(
                                    color: Color(0xffE2E2E2),
                                    borderRadius: BorderRadius.circular(18),
                                  ),
                                  child: Align(
                                      alignment: Alignment.center,
                                      child: Container(
                                        width: SizeConfig.widthMultiplier! * 30,
                                        height:
                                            SizeConfig.heightMultiplier! * 6,
                                        //  color: Colors.amber,
                                        child: Center(
                                            child: Row(
                                                mainAxisAlignment: MainAxisAlignment
                                                    .center, //Center Row contents horizontally,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                children: [
                                              Text(
                                                "See all",
                                                style: TextStyle(
                                                    color: Colors.black,
                                                    fontSize: SizeConfig
                                                            .textMultiplier! *
                                                        2.2,
                                                    fontWeight:
                                                        FontWeight.normal,
                                                    fontFamily: 'Arial'),
                                              ),
                                              Center(
                                                child: Icon(down
                                                    ? Icons
                                                        .arrow_drop_down_outlined
                                                    : Icons
                                                        .arrow_drop_up_outlined),
                                              ),
                                            ])),
                                      )),
                                ),
                                onTap: () {
                                  print("on tap ");
                                  setState(() {
                                    down = !down;
                                  });
                                }),
                          ),
                        ],
                      ),
                    ),
                  ]),
            )
        ],
      ),
    );
  }

  Widget mywidget(double hight) {
    return Row(
        mainAxisAlignment:
            MainAxisAlignment.center, //Center Row contents horizontally,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Stack(clipBehavior: Clip.none, children: [
            Container(
              width: SizeConfig.widthMultiplier! * 87,
              height: hight,
              margin: EdgeInsets.only(
                top: SizeConfig.heightMultiplier!,
                left: SizeConfig.widthMultiplier!,
                right: SizeConfig.widthMultiplier!,
              ),
              // color: Colors.amber,
              decoration: BoxDecoration(
                //  color: Colors.red,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                  color: Color(0xffE2e2e2),
                ),
              ),
              child: Column(
                  mainAxisAlignment: MainAxisAlignment
                      .start, //Center Column contents vertically,
                  crossAxisAlignment: CrossAxisAlignment
                      .start, //Center Column contents horizontally,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(
                        top: SizeConfig.heightMultiplier! * 2.2,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment
                            .center, //Center Row contents horizontally,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Engine Type",
                            style: TextStyle(
                                color: Colors.black,
                                fontSize: SizeConfig.textMultiplier! * 2,
                                fontWeight: FontWeight.bold,
                                fontFamily: 'Arial'),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(
                          top: SizeConfig.heightMultiplier! * 5,
                          left: SizeConfig.widthMultiplier! * 5,
                          right: SizeConfig.widthMultiplier! * 5,
                          bottom: SizeConfig.heightMultiplier! * 2),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment
                            .center, //Center Row contents horizontally,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "No.of Cylinder",
                            style: TextStyle(
                                color: Colors.black,
                                fontSize: SizeConfig.textMultiplier! * 2,
                                fontWeight: FontWeight.normal,
                                fontFamily: 'Arial'),
                          ),
                          Spacer(),
                          Text(
                            "1",
                            style: TextStyle(
                                color: Colors.black,
                                fontSize: SizeConfig.textMultiplier! * 2,
                                fontWeight: FontWeight.normal,
                                fontFamily: 'Arial'),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(left: 15, right: 15),
                      child: Divider(
                        thickness: 1,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(
                          top: SizeConfig.heightMultiplier! * 2,
                          left: SizeConfig.widthMultiplier! * 5,
                          right: SizeConfig.widthMultiplier! * 5,
                          bottom: SizeConfig.heightMultiplier! * 2),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment
                            .center, //Center Row contents horizontally,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "HP Range",
                            style: TextStyle(
                                color: Colors.black,
                                fontSize: SizeConfig.textMultiplier! * 2,
                                fontWeight: FontWeight.normal,
                                fontFamily: 'Arial'),
                          ),
                          Spacer(),
                          Text(
                            "15 HP",
                            style: TextStyle(
                                color: Colors.black,
                                fontSize: SizeConfig.textMultiplier! * 2,
                                fontWeight: FontWeight.normal,
                                fontFamily: 'Arial'),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(left: 15, right: 15),
                      child: Divider(
                        thickness: 1,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(
                          top: SizeConfig.heightMultiplier! * 2,
                          left: SizeConfig.widthMultiplier! * 5,
                          right: SizeConfig.widthMultiplier! * 5,
                          bottom: SizeConfig.heightMultiplier! * 2),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment
                            .center, //Center Row contents horizontally,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Capacity",
                            style: TextStyle(
                                color: Colors.black,
                                fontSize: SizeConfig.textMultiplier! * 2,
                                fontWeight: FontWeight.normal,
                                fontFamily: 'Arial'),
                          ),
                          Spacer(),
                          Text(
                            "863 .5 CC",
                            style: TextStyle(
                                color: Colors.black,
                                fontSize: SizeConfig.textMultiplier! * 2,
                                fontWeight: FontWeight.normal,
                                fontFamily: 'Arial'),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(left: 15, right: 15),
                      child: Divider(
                        thickness: 1,
                      ),
                    ),
                    /*     if (expand)
                      Padding(
                        padding: EdgeInsets.only(
                            top: SizeConfig.heightMultiplier! * 2,
                            left: SizeConfig.widthMultiplier! * 5,
                            right: SizeConfig.widthMultiplier! * 5,
                            bottom: SizeConfig.heightMultiplier! * 2),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment
                              .center, //Center Row contents horizontally,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Capacity",
                              style: TextStyle(
                                  color: Colors.black,
                                  fontSize: SizeConfig.textMultiplier! * 2,
                                  fontWeight: FontWeight.normal,
                                  fontFamily: 'Arial'),
                            ),
                            Spacer(),
                            Text(
                              "863 .5 CC",
                              style: TextStyle(
                                  color: Colors.black,
                                  fontSize: SizeConfig.textMultiplier! * 2,
                                  fontWeight: FontWeight.normal,
                                  fontFamily: 'Arial'),
                            ),
                          ],
                        ),
                      ),*/
                  ] //Center Row contents vertically,)],
                  ),
            ),
            Positioned(
                right: SizeConfig.widthMultiplier! * 35,
                bottom: SizeConfig.heightMultiplier! * -2.8,
                child: InkWell(
                  child: Container(
                    // alignment: Alignment.center,

                    width: SizeConfig.widthMultiplier! * 25,
                    height: SizeConfig.heightMultiplier! * 6,
                    decoration: BoxDecoration(
                      color: Color(0xffE2E2E2),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Align(
                        alignment: Alignment.center,
                        child: Container(
                          width: SizeConfig.widthMultiplier! * 30,
                          height: SizeConfig.heightMultiplier! * 6,
                          //  color: Colors.amber,
                          child: Center(
                              child: Row(
                                  mainAxisAlignment: MainAxisAlignment
                                      .center, //Center Row contents horizontally,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                Text(
                                  "See all",
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontSize:
                                          SizeConfig.textMultiplier! * 2.2,
                                      fontWeight: FontWeight.normal,
                                      fontFamily: 'Arial'),
                                ),
                                Center(
                                  child: Icon(down
                                      ? Icons.arrow_drop_down_outlined
                                      : Icons.arrow_drop_up_outlined),
                                ),
                              ])),
                        )),
                  ),
                  onTap: () {
                    setState(() {
                      expand = !expand;
                      down = !down;
                    });
                    setState(() {
                      expand ? flexNo = 4 : flexNo = 2;
                    });
                  },
                )),
          ])
        ]);
  }
}
