/**
 * id":"1",
 * "first_name":"Abdelaziz",
 * "middle_name":"Osman",
 * "last_name":"Ahmed",
 * "account_type_id":"1",
 * "mobile_number":"249918032245",
 * "date_joined":"1656845714",
 * "code":"jnUSpmZCcSNvaTzP",
 * "num_logins":"536",
 * "last_login":"1661422178",
 * "trongate_user_id":"3",
 * "confirmed":"1",
 * "user_token":"",
 * "sms_code":"0",
 * "customer_ref":"Tn9Gk72Qw",
 * "latitude":"15.6047716",
 * "longitude":"32.5313093",
 * "location_name":"Al Khurtum,,KhartoumKhartoumJG3J+WGF",
 * "farm_location":"Gadarif",
 * "farm_size":"100.00",
 * "crop_farm":"S00003",
 * "cheque_option":"",
 * "city":"1",
 * "sap_business_partners_card_code":"Mob000002",
 * "sap_business_partners_created_status":"1",
 * "active":1,"token":"sN7ZpUAhWGmnEAISYQoxzwC3XnFi9JY9",
 * "customer_name":"Abdelaziz Osman Ahmed","account_type":"Farmer"
 */
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class UserUpdate {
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
  // final String password;
  final String num_logins;
  final String last_login;
  final String trongate_user_id;
  final String confirmed;
  final String cheque_option;
  final String sms_code;
  final String customer_ref;

  final String latitude;
  final String longitude;
  final String location_name;
  final String farm_location;
  final String farm_size;
  final String crop_farm;
  final String city;

  UserUpdate({
    required this.cheque_option,
    required this.city,
    required this.farm_location,
    required this.farm_size,
    required this.crop_farm,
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
    //   required this.password,
    required this.num_logins,
    required this.last_login,
    required this.trongate_user_id,
    required this.confirmed,
    required this.sms_code,
    required this.customer_ref,
    //required this.trongatetoken,
    required this.latitude,
    required this.longitude,
    required this.location_name,
  });
  factory UserUpdate.fromJson(Map<String, dynamic> json) {
    // Fluttertoast.showToast(
    //     msg: "user json file",
    //     toastLength: Toast.LENGTH_LONG,
    //     gravity: ToastGravity.CENTER,
    //     timeInSecForIosWeb: 1,
    //     backgroundColor: Colors.red,
    //     textColor: Colors.white,
    //     fontSize: 16.0);
    return UserUpdate(
        active: int.parse(json['active'].toString()),
        id: json['id'],
        first_name: json['first_name'],
        middle_name: json['middle_name'],
        last_name: json['last_name'],
        //  organisation_name: json['organisation_name'],
        account_type_id: json['account_type_id'],
        //  email_address: json['email_address'],
        mobile_number: json['mobile_number'],
        date_joined: json['date_joined'],
        code: json['code'],
        //   password: json['password'],
        num_logins: json['num_logins'],
        last_login: json['last_login'],
        trongate_user_id: json["trongate_user_id"],
        confirmed: json['confirmed'],
        sms_code: json['sms_code'],
        customer_ref: json['customer_ref'],
        // trongatetoken: json['trongatetoken'],
        latitude: json['latitude'],
        longitude: json['longitude'],
        location_name: json['location_name'],
        crop_farm: json['crop_farm'],
        farm_location: json['farm_location'],
        farm_size: json['farm_size'],
        city: json['city'],
        cheque_option: json['cheque_option']);
  }
}
