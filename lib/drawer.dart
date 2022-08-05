import 'dart:io';

import 'package:flutter/material.dart';
import 'package:mse/Dash.dart';
import 'package:mse/config.dart';
import 'package:mse/main.dart';

class AppDrawer extends StatefulWidget {
  BuildContext? context;
  AppDrawer(this.context);
  @override
  @override
  _AppDrawerState createState() => _AppDrawerState();
}

class _AppDrawerState extends State<Dash> {
  String? lang;
  var login;
  @override
  void initState() {
    super.initState();

    setState(() {
      lang = mySharedPreferences!.getString('lang');
      login = mySharedPreferences!.getBool('login');
      if (!login) {
        //  widget.user = "Our Client";
      }

      print("in first step${lang}");
    });
  }

  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          Padding(
            padding: EdgeInsets.only(
                top: 30, left: SizeConfig.widthMultiplier! * 2.5),
            child: _createHeader(context: this.context, lang: lang),
          ),
          SizedBox(
            height: SizeConfig.heightMultiplier! * 3,
          ),
          _createDrawerItem(
            text: 'Order Status',
          ),
          Container(
            margin: const EdgeInsets.only(left: 20, right: 20),
            child: Divider(
              thickness: 1,
            ),
          ),
          _createDrawerItem(
            text: 'FAQ’s',
          ),
          Container(
            margin: const EdgeInsets.only(left: 15, right: 15),
            child: Divider(
              thickness: 1,
            ),
          ),
          _createDrawerItem(
            text: 'Settings',
          ),
          Container(
            margin: const EdgeInsets.only(left: 15, right: 15),
            child: Divider(
              thickness: 1,
            ),
          ),
          _createDrawerItem(
            text: 'Cancellation & Refund Policy',
          ),
          Container(
            margin: const EdgeInsets.only(left: 15, right: 15),
            child: Divider(
              thickness: 1,
            ),
          ),
          _createDrawerItem(
            text: 'Agent/Branch',
          ),
          //  _createDrawerItem(icon: Icons.account_box, text: 'Flutter Documentation'),
          //  _createDrawerItem(icon: Icons.stars, text: 'Useful Links'),
          Container(
            margin: const EdgeInsets.only(left: 15, right: 15),
            child: Divider(
              thickness: 1,
            ),
          ),
          _createDrawerItem(
            text: 'Locator',
          ),
          Container(
            margin: const EdgeInsets.only(left: 15, right: 15),
            child: Divider(
              thickness: 1,
            ),
          ),
          InkWell(
            child: _createDrawerItem(
              text: 'Logout',
            ),
            onTap: () {
              mySharedPreferences?.setBool('login', false).then((value) =>
                  Navigator.of(context)
                      .push(MaterialPageRoute(builder: (context) => Dash())));
            },
          )
        ],
      ),
    );
  }
}

Widget _createHeader({String? lang, required BuildContext context}) {
  return Row(
      mainAxisAlignment:
          MainAxisAlignment.center, //Center Row contents horizontally,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Container(
            child: CircleAvatar(
              radius: 30,
              backgroundColor: Color(0xff707071),
              child: CircleAvatar(
                  backgroundColor: Colors.white,
                  radius: 15,
                  child: Center(
                      child: Icon(
                    Icons.person_outline_outlined,
                    color: Color(0xff707071),
                  )) //radius is 50
                  ),
            ),
          ),
        ),
        Expanded(
            flex: 5,
            child: Container(
              margin: EdgeInsets.only(left: SizeConfig.widthMultiplier!),
              child: Text(
                lang == 'en' ? "Our client" : " بك مستخدمنا",
                style: TextStyle(
                    color: Colors.black,
                    fontSize: SizeConfig.textMultiplier! * 2.5,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Arial'),
              ),
            )),
        Expanded(
          child: InkWell(
            child: Container(
              child: Text(
                "X",
                style: TextStyle(
                    color: Colors.black,
                    fontSize: SizeConfig.textMultiplier! * 2.5,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Arial'),
              ),
            ),
            onTap: () {
              Navigator.pop(context);
            },
          ),
        ),
      ]);
}

Widget _createDrawerItem({String? text}) {
  return ListTile(
    title: Row(
      children: <Widget>[
        Padding(
          padding: EdgeInsets.only(left: 8.0),
          child: Text(text!),
        )
      ],
    ),
  );
}
