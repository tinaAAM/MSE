import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:mse/API/cartItemApi.dart';
import 'package:mse/classe/cartItemClass.dart';
import 'dart:convert';
import 'dart:io';

import 'package:mse/classe/oneRecordID.dart';

////search on cart to get quatity and comapre it with avliable item in store
///return true so they can add or false not to add

class SearchCart {
  final String token;
  SearchCart(this.token);

  Future<String> fetchItemCartAndStore(
      String id_store, String store_quntity) async {
    var valuetoreturn = '0';
    CartItemAPI cartAPI = new CartItemAPI(token: token);
    List<CartItemClass> cartList = [];
    //cartList.add(cartAPI.fetchCart());
    await cartAPI.fetchCart().then((value) async {
      print("value +++++++++++++++ ${value.length}");
      if (value.length > 0) {
        //  print(
        //       "id_store ${id_store} value ${value[0].item_id} ooooooo ${value.where((element) => element.item_id == id_store).first.item_id}");
        for (int i = 0; i < value.length; i++) {
          if (value[i].item_id == id_store) {
            cartList.add(value[i]);
          }
        }
      }
      if (cartList.length == 0) {
        valuetoreturn = '1';
      } else {
        print(
            "store_quntity ${store_quntity} cartList.first.item_qty ${cartList.first.item_qty}");
        if ((int.parse(cartList.first.item_qty) + 1) <=
            int.parse(store_quntity)) {
          valuetoreturn = '2';
          final response = await http
              .post(
                  Uri.parse(
                      'http://mse.mahgoubsons.com/api/update/store_basket/${cartList.first.id}'),
                  // Send authorization headers to the backend.
                  headers: {
                    "TRONGATETOKEN": token,
                  },
                  body: json.encode({
                    "item_qty":
                        (int.parse(cartList.first.item_qty) + 1).toString()
                  }))
              .then((http.Response e) {
            if (e.statusCode == 200) {
              return valuetoreturn;
            } else {
              valuetoreturn = '4';
              return valuetoreturn;
            }
          });
        } else {
          valuetoreturn = "3";
          return valuetoreturn;
        }
      }
    });

    print("valuetoreturn   ${valuetoreturn}");
    cartList.clear();
    return valuetoreturn;
  }
}
