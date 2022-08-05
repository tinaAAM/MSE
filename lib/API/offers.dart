import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:mse/Dash.dart';
import 'package:mse/classe/storItem.dart';

class OffersClass {
  BuildContext context;
  OffersClass(this.context);

  Future<List<StoreItem>> fetchStore() async {
    List<StoreItem> store = [];
    final response =
        await http.get(Uri.parse('http://mse.mahgoubsons.com/api/get/offers'));

    if (response.statusCode == 200) {
      var values = json.decode(response.body);
      //  print("am here ${values.toString()}");
      if (values.length > 0) {
        for (int i = 0; i < values.length; i++) {
          if (values[i] != null) {
            Map<String, dynamic> map = values[i];
            store.add(StoreItem.fromJson(map));

            //   print('store-------${store.length}');
            // print('store-------${store[i].item_name_english}');
          }
        }
      }
      // print(store[1]);
      return store;
    } else {
      throw Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (context) => Dash()), (route) => false);
    }
  }
}
