/*
"id":"11",
"first_name":"first",
"middle_name":"Joseph",
"last_name":"Sparrow",
"account_type_id":"3",
"mobile_number":"249918032245",
"date_joined":"1651231542",
"code":"E7DRAZALscb7n7WA",
"num_logins":"134",
"last_login":"1652808805"
,"trongate_user_id":"15",
"confirmed":"1",
"user_token":"",
"customer_ref":"BHQHSTA3a",
"latitude":"",
"longitude":"",
"location_name":null,
"trongatetoken":"t444luLKJLy2lQjabUVUoIXyYouBYhFe"
{"id":"11","first_name":"Abdelaziz","middle_name":"Osman","last_name":"Ahmed","account_type_id":"1","mobile_number":"249918032245","date_joined":"1651231542","code":"E7DRAZALscb7n7WA","num_logins":"187","last_login":"1655805088","trongate_user_id":"15","confirmed":"1","user_token":"","customer_ref":"BHQHSTA3a","latitude":"","longitude":"","location_name":null,"active":"0","trongatetoken":"Sh0X7ipxGKqyNWru_y02y0cNnN4X3PGz"}
"farm_location":"",
    "farm_size":"",
    "crop_farm":"",
    "cheque_option":"",

*/
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class User {
  final String id;
  final String first_name;
  final int active;
  final String middle_name;
  final String last_name;
  //final String organisation_name;
  final String account_type_id;
  // final String email_address;
  final String mobile_number;
  final String date_joined;
  final String code;
  final String password;
  final String num_logins;
  final String last_login;
  final String trongate_user_id;
  final String confirmed;
  final String user_token;
  final String sms_code;
  final String customer_ref;
  final String trongatetoken;
  final String latitude;
  final String longitude;
  final String location_name;
  final String farm_location;
  final String farm_size;
  final String crop_farm;
  final String city;
  final String cheque_option;

  User({
    required this.city,
    required this.farm_location,
    required this.farm_size,
    required this.crop_farm,
    required this.cheque_option,
    required this.active,
    required this.id,
    required this.first_name,
    required this.middle_name,
    required this.last_name,
    //  required this.organisation_name,
    required this.account_type_id,
    // required this.email_address,
    required this.mobile_number,
    required this.date_joined,
    required this.code,
    required this.password,
    required this.num_logins,
    required this.last_login,
    required this.trongate_user_id,
    required this.confirmed,
    required this.user_token,
    required this.sms_code,
    required this.customer_ref,
    required this.trongatetoken,
    required this.latitude,
    required this.longitude,
    required this.location_name,
  });
  factory User.fromJson(Map<String, dynamic> json) {
    // Fluttertoast.showToast(
    //     msg: "user json file",
    //     toastLength: Toast.LENGTH_LONG,
    //     gravity: ToastGravity.CENTER,
    //     timeInSecForIosWeb: 1,
    //     backgroundColor: Colors.red,
    //     textColor: Colors.white,
    //     fontSize: 16.0);
    return User(
        active: int.parse(json['active'].toString()),
        id: json['id'],
        first_name: json['first_name'],
        middle_name: json['middle_name'],
        last_name: json['last_name'],
        //  organisation_name: json['organisation_name'],
        account_type_id: json['account_type_id'],
        //  email_address: json['email_address'],
        mobile_number: json['mobile_number'],
        date_joined: json[' date_joined '],
        code: json['code'],
        password: json['password'],
        num_logins: json['num_logins'],
        last_login: json['last_login'],
        trongate_user_id: json["trongate_user_id"],
        confirmed: json['confirmed'],
        user_token: json['user_token'],
        sms_code: json['sms_code'],
        customer_ref: json['customer_ref'],
        trongatetoken: json['trongatetoken'],
        latitude: json['latitude'],
        longitude: json['longitude'],
        location_name: json['location_name'],
        cheque_option: json['cheque_option'],
        crop_farm: json['crop_farm'],
        farm_location: json['farm_location'],
        farm_size: json['farm_size'],
        city: json['city']);
  }
}
