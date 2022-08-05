import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:io';
import 'package:mse/classe/ordersClasses/orders.dart';

class OrderShowAPI {
  Future<List<Order>> fetchOrder(String token) async {
    List<Order> orders = [];
    final response = await http.get(
      Uri.parse('http://mse.mahgoubsons.com/api/get/store_orders'),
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
              orders.add(Order.fromJson(map));

              print('Id-------${orders.first.items.first.item_name_english}');
            }
          }
        }
      } else {
        throw Exception('Failed to load ');
      }
    });

    return orders;
  }
}
