import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:io';

import 'package:mse/classe/addStoreBaskey.dart';
import 'package:mse/classe/cartItemClass.dart';

class CartItemAPI {

  final String token;
  CartItemAPI({required this.token});
  Future<List<CartItemClass>> fetchCart() async {
    List<CartItemClass> MyCart = [];
    final response = await http.get(
      Uri.parse('http://mse.mahgoubsons.com/api/get/store_basket'),
      headers: {
        "TRONGATETOKEN": token,
      },
    );

    if (response.statusCode == 200) {

      print("cart for user : " + response.body);
      // If the call to the server was successful, parse the JSON
      // List<dynamic> values = <dynamic>[];

      var values = json.decode(response.body);
      // print("am here ${values.toString()}");
      if (values.length > 0) {
        for (int i = 0; i < values.length; i++) {
          if (values[i] != null) {
            Map<String, dynamic> map = values[i];
            MyCart.add(CartItemClass.fromJson(map));
            print("values[i]  percantage ${MyCart[i].percentage}");
          }
        }
      }
      print(" basket.length ${MyCart.length}");
      return MyCart;
    } else {
      // If the server did not return a 200 OK response,
      // then throw an exception.
      return MyCart;
    }
  }
}
