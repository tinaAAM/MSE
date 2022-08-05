import 'package:http/http.dart' as http;
import 'package:mse/classe/internalMsgClass.dart';
import 'dart:convert';
import 'dart:io';

import 'package:mse/classe/wareHouse.dart';

class WareHouseAPI {
  Future<List<WareHouse>> fetchWareHouse() async {
    List<WareHouse> wareHouse = [];

    final response = await http.get(
      Uri.parse('http://mse.mahgoubsons.com/api/get/warehouses'),
      // Send authorization headers to the backend.
    );
    print(response.statusCode);
    print("response ${response.body}");
    if (response.statusCode == 200) {
      var values = json.decode(response.body);
      // print("am here ${values.toString()}");
      if (values.length > 0) {
        for (int i = 0; i < values.length; i++) {
          if (values[i] != null) {
            Map<String, dynamic> map = values[i];

            wareHouse.add(WareHouse.fromJson(map));
            print("ware house  ${wareHouse.length}");
          }
        }
      }
    }
    return wareHouse;
  }
}
