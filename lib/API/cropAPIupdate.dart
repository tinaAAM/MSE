import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:io';

import 'package:mse/classe/cropClass.dart';
import 'package:mse/classe/cropClassUdateuser.dart';

import '../classe/cropdiseasesClassUdateuser.dart';

class CropApiUpdate {
  /**http://mse.mahgoubsons.com/api/get/crops */
  Future<List<CropdiseasesClassUpdate>> fetchCrop() async {
    List<CropdiseasesClassUpdate> crop = [];
    final response = await http.get(
      Uri.parse('http://mse.mahgoubsons.com/api/get/cropdiseases'),
    );

    if (response.statusCode == 200) {
      // If the call to the server was successful, parse the JSON
      // List<dynamic> values = <dynamic>[];

      var values = json.decode(response.body);
      // print("am here ${values.toString()}");
      if (values.length > 0) {
        for (int i = 0; i < values.length; i++) {
          if (values[i] != null) {
            Map<String, dynamic> map = values[i];
            crop.add(CropdiseasesClassUpdate.fromJson(map));
          }
        }
      }
      print(" basket.length ${crop.length}");

      // If the server did not return a 200 OK response,
      // then throw an exception.

    }
    return crop;
  }
}
