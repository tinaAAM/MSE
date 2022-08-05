import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:io';

import 'package:mse/classe/oneRecordID.dart';

class GetPictureItemCartAPI {
  final String id;
  GetPictureItemCartAPI({required this.id});
  Future<String> fetchItemPicture(String id) async {
    final response = await http
        .get(Uri.parse('http://mse.mahgoubsons.com/api/get/store_items/${id}'));
    if (response.statusCode == 200) {
      var values = jsonDecode(response.body);
      if (values != null) {
        Map<String, dynamic> map = values;
        OneRecordId oneItem = OneRecordId.fromJson(map);
        if (oneItem.picture_path != null &&
            oneItem.picture_path !=
                "http://mse.mahgoubsons.com/item_resources_module/item_resources_pics/0/") {
          print("oneItem.picture_path; ${oneItem.picture_path}");
          return oneItem.picture_path;
        } else {
          return '0';
        }
      }
    } else {
      // If the server did not return a 200 OK response,
      // then throw an exception.
      throw Exception('Failed to load album');
    }
    throw Exception('Failed to load album');
  }
}
