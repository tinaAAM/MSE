import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:io';

import 'package:mse/classe/addressCity.dart';

class AddressCityApi {
  Future<List<AddressCities>> fetchCities() async {
    List<AddressCities> addressCities = [];
    final response = await http.get(
      Uri.parse('http://mse.mahgoubsons.com/api/get/address_cities'),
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
            addressCities.add(AddressCities.fromJson(map));
          }
        }
      }
      print(" basket.length ${addressCities.length}");
      return addressCities;
    } else {
      // If the server did not return a 200 OK response,
      // then throw an exception.
      return addressCities;
    }
  }
}
