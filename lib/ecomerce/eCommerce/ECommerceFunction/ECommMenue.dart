import 'package:flutter/material.dart';
import 'package:flutter_holo_date_picker/date_picker_theme.dart';
import 'package:flutter_holo_date_picker/flutter_holo_date_picker.dart';
import 'package:intl/intl.dart';
import 'package:mse/Dash.dart';
import 'package:mse/applocal.dart';
import 'package:mse/classe/CatogreyListClass.dart';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:mse/closedart.dart';
import 'package:mse/config.dart';
import 'package:mse/ecomerce/eCommerce/ECommerceFunction/itemsInStore.dart';
import 'dart:ui' as ui;
import 'package:mse/main.dart';

var lang;

class EcommMenue extends StatefulWidget {
  const EcommMenue({Key? key}) : super(key: key);

  @override
  State<EcommMenue> createState() => _EcommMenueState();
}

class _EcommMenueState extends State<EcommMenue> {
  List<Entry> data = [];
  late Entry entry;
  List<CatogreyList> Menue = [];
  List<CatogreyList> SupMenue = [];
  List<Entry> SupData = [];

  Future<List<Entry>> fetchMenue() async {
    final response = await http.get(Uri.parse(
        'http://mse.mahgoubsons.com/api/get/categories/?parent*!underscore!*category*!underscore!*id=0'));

    if (response.statusCode == 200) {
      // If the call to the server was successful, parse the JSON
      // List<dynamic> values = <dynamic>[];

      var values = json.decode(response.body);
      //  print("am here ${values.toString()}");
      if (values.length > 0) {
        for (int i = 0; i < values.length; i++) {
          Map<String, dynamic> map = values[i];
          Menue.add(CatogreyList.fromJson(map));
          print("==============Menue[i].id ${Menue[i].id}");
          final response2 = await http.get(Uri.parse(
              'http://mse.mahgoubsons.com/api/get/categories/?parent*!underscore!*category*!underscore!*id=${Menue[i].id}'));
          if (response2.statusCode == 200) {
            var values2 = json.decode(response2.body);
            print("==============response2=======${response2.body}");
            if (values2.length > 0) {
              for (int j = 0; j < values2.length; j++) {
                Map<String, dynamic> map2 = values2[j];
                SupMenue.add(CatogreyList.fromJson(map2));
                print(
                    "++++++++++++++++++SupMenue[j].category_name_english=========${SupMenue[j].category_name_english}");
                //  Entry(Title);
                entry = lang == 'en'
                    ? Entry(SupMenue[j].category_name_english,
                        SupMenue[j].url_string)
                    : Entry(SupMenue[j].category_name_arabic,
                        SupMenue[j].url_string);

                SupData.add(entry);

                //     SupData.add(Entry(lang == 'en'
                //      ? SupMenue[j].category_name_english
                //      : SupMenue[j].category_name_arabic));
              }
              entry = lang == 'en'
                  ? Entry(Menue[i].category_name_english, Menue[i].id, SupData)
                  : Entry(Menue[i].category_name_arabic, Menue[i].id, SupData);
            } else {
              entry = lang == 'en'
                  ? Entry(Menue[i].category_name_english, Menue[i].url_string)
                  : Entry(Menue[i].category_name_arabic, Menue[i].url_string);
            }
            data.add(entry);
            SupMenue = [];
            SupData = [];
          } else {
            throw Exception('Failed to load ');
          }
          /*  if (Menue[i].url_string == 'tractors') {
              print('data3 length ${data3.length}');
              entry = lang == 'en'
                  ? Entry(Menue[i].category_name_english, data3)
                  : Entry(Menue[i].category_name_arabic, data3);
            } else {
              entry = lang == 'en'
                  ? Entry(Menue[i].category_name_english)
                  : Entry(Menue[i].category_name_arabic);
            }
            data.add(entry);*/ //  print('Id-------${Menue.length}');

        }
      }

      // print(Machineries[1]);
      SupData.add(Entry(
          lang == 'en' ? "Agricultural services" : "الخدمات الزراعية",
          lang == 'en' ? "Agricultural services" : "الخدمات الزراعية"));
      data.add(Entry(
          lang == 'en' ? "Agricultural services" : "الخدمات الزراعية",
          lang == 'en' ? "Agricultural services" : "الخدمات الزراعية",
          SupData));
      return data;
    } else {
      // If the server did not return a 200 OK response,
      // then throw an exception.
      throw Exception('Failed to load ');
    }
  }

  bool loaded = false;
  @override
  void initState() {
    setState(() {
      lang = mySharedPreferences!.getString('lang');
      fetchMenue().then((value) {
        setState(() {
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
            resizeToAvoidBottomInset: true,
            body: Center(
                child: Container(
                    margin: EdgeInsets.only(
                        top: SizeConfig.heightMultiplier! * 2,
                        //  left: SizeConfig.widthMultiplier!,
                        //right: SizeConfig.widthMultiplier!,
                        bottom: SizeConfig.heightMultiplier! * 4),
                    width: SizeConfig.widthMultiplier! * 100,
                    height: SizeConfig.heightMultiplier! * 300,
                    // decoration: BoxDecoration(
                    //  color: Colors.blue,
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
                                        Navigator.of(context).push(
                                            MaterialPageRoute(
                                                builder: (context) => Dash()));
                                      },
                                      icon: Icon(Icons.arrow_back_ios_sharp,
                                          color: Colors.white,
                                          size:
                                              SizeConfig.imageSizeMultiplier! *
                                                  5),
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
                                                  SizeConfig.textMultiplier! *
                                                      2.5,
                                              fontWeight: FontWeight.bold,
                                              fontFamily: 'Arial'),
                                        ),
                                      ))),
                                  Spacer(),
                                ],
                              )),
                        ),
                      ),
                      Expanded(
                          flex: 5,
                          child: Container(
                              height: SizeConfig.heightMultiplier! * 300,
                              padding: EdgeInsets.zero,
                              //  color: Colors.amber,
                              //could change this to Color(0xFF737373),
                              //so you don't have to change MaterialApp canvasColor
                              child: loaded
                                  ? new Container(
                                      height:
                                          SizeConfig.heightMultiplier! * 300,
                                      child: ListView.builder(
                                        padding: EdgeInsets.zero,
                                        itemCount: data.length,
                                        itemBuilder:
                                            (BuildContext context, int index) =>
                                                EntryItem(
                                          data[index],
                                        ),
                                      ),
                                    )
                                  : Center(
                                      child: Container(
                                      width: SizeConfig.widthMultiplier! * 100,
                                      height: SizeConfig.heightMultiplier! * 50,
                                      //  color: Colors.red,
                                      alignment: Alignment.center,
                                      child: Container(
                                          child: CircularProgressIndicator(
                                        valueColor: new AlwaysStoppedAnimation<
                                                Color>(
                                            Colors.red), //choose your own color
                                      )),
                                    ))))
                    ])))));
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
                Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (context) => Dash()),
                    (route) => false);
              }, //BoxDecoration
            ),
          ],
        );
      },
    );
  }
}

class Entry {
  final String title;
  final String url_String;
  final List<Entry> children;
  /* Entry(this.title, this.id,
      [this.children = const <
          Entry>[]]); // Since this is an expansion list ...children can be another list of entries
  // Entry(this.title, this.id, [this.children = const <Entry>[]]);*/
  Entry(this.title, this.url_String, [this.children = const <Entry>[]]);
}

class EntryItem extends StatefulWidget {
  EntryItem(this.entry);
  final Entry entry;

  @override
  State<EntryItem> createState() => _EntryItemState();
}

class _EntryItemState extends State<EntryItem> {
  final _EcommMenueState menueData = new _EcommMenueState();
  Widget _buildTiles(Entry root) {
    if (root.children.isEmpty) {
      return Container(
        color: Colors.red,
        margin: EdgeInsets.all(10),
        alignment: Alignment.center,
        child: ListTile(
          //  contentPadding: EdgeInsets.only(left: 45),
          title: Center(
            child: Text(
              root.title,
              style:
                  TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
          onTap: () {
            setState(() {
              print("++++++++++++++root.id++++++++++++++${root.url_String}");
              if (root.title ==
                  (lang == 'en'
                      ? "Agricultural services"
                      : "الخدمات الزراعية")) {
                bool cancleFlag = false;
                menueData.EnterSubject(context, false).then((value) {
                  setState(() {
                    menueData.EnterSubject(context, true);
                  });
                });
              } else {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                      builder: (context) =>
                          ItemsInStore(url_string: root.url_String)),
                  (Route<dynamic> route) => false,
                );
              }
            });
          },
        ),
      );
    }
    return Column(
      children: [
        ExpansionTile(
          textColor: Colors.red,
          iconColor: Colors.red,
          key: PageStorageKey<Entry>(root),
          title: Text(root.title),
          children: root.children.map<Widget>(_buildTiles).toList(),
        ),
        Divider(
          color: Color(0xff707071),
        )
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return _buildTiles(widget.entry);
  }
}
