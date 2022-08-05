import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:io';

import 'package:mse/classe/delivery_address.dart';

class AddressAPI {
  Future<List<DeliveryAddress>> fetchAddressList(String token) async {
    List<DeliveryAddress> addresses = [];
    final response = await http.get(
      Uri.parse('http://mse.mahgoubsons.com/api/get/delivery_addresses'),
      headers: {
        "TRONGATETOKEN": token,
      },
    ).then((http.Response e) {
      if (e.statusCode == 200) {
        print("response.body in login ${e.body}");

        var values = jsonDecode(e.body);
        if (values.length > 0) {
          for (int i = 0; i < values.length; i++) {
            if (values[i] != null) {
              Map<String, dynamic> map = values[i];
              addresses.add(DeliveryAddress.fromJson(map));

              //   print('Id-------${_slide_promo.lennvjhvgth}');
            }
          }
        }

        return addresses;
      } else {
        throw Exception('Failed to load ');
      }
    });
    return addresses;
    //throw Exception('Failed to load ');
  }
}
