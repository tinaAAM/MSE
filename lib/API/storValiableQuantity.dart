import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:io';

import 'package:mse/classe/oneRecordID.dart';

class StorValiableQuntity {
  final String id;
  StorValiableQuntity(this.id);
  Future<String> fetchStoreQuntity(String id) async {
    late OneRecordId MyRecode;
    final response = await http
        .get(Uri.parse('http://mse.mahgoubsons.com/api/get/store_items/${id}'));
    print(response.statusCode);
    if (response.statusCode == 200) {
      var values = jsonDecode(response.body);
      if (values != null) {
        Map<String, dynamic> map = values;
        MyRecode = OneRecordId.fromJson(map);
      }

      // print(store[0]);
      return MyRecode.available_qty;
    } else {
      // If the server did not return a 200 OK response,
      // then throw an exception.
      print("token ${response.statusCode}");
      throw Exception('Failed to load ');
    }
  }
}
