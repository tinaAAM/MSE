import 'package:mse/classe/Crops.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:io';

class CropsAPI {
  Future<List<Crops>> fetchCrop() async {
    List<Crops> crop = [];
    final response = await http.get(
      Uri.parse('http://mse.mahgoubsons.com/api/get/crops'),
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
            crop.add(Crops.fromJson(map));
          }
        }
      }
      print(" basket.length ${crop.length}");
      return crop;
    } else {
      // If the server did not return a 200 OK response,
      // then throw an exception.
      return crop;
    }
  }
}
