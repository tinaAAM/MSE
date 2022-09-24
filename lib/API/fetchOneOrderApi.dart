import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:io';
import 'package:mse/classe/ordersClasses/orders.dart';

class FetchOneOrderApi {
  Future<List<Order>> fetchOrder(String token, String id) async {
    ///api/get/store_orders/{id}
    List<Order> order = [];
    final response = await http.get(
      Uri.parse('http://mse.mahgoubsons.com/api/get/store_orders/${id}'),
      headers: {
        "TRONGATETOKEN": token,
      },
    ).then((http.Response e) {
      if (e.statusCode == 200) {
        print("id: " +id);
        print("Token: " +token);
        print("e.body my order ${json.decode(e.body)}");
        var values = json.decode(e.body);
        for (int i = 0; i < values.length; i++) {
          //print("e.body values ${values[i]}  ");
          //print("e.body values ${Order.fromJson(values[i]).order_ref} id ${id} ");

          if (id == Order.fromJson(values[i]).order_ref) {
            order.add(Order.fromJson(values[i]));
            //print("order.first.id ${order.first.id}");
          }
        }
        /*  Map<String, dynamic> map = values;
        order.add(Order.fromJson(map[0]));*/
      }
    });

    return order;
  }
}
