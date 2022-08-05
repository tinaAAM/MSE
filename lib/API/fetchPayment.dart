import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:io';

import 'package:mse/classe/paymentMethodClass.dart';

class FetchPaymentMethodApi {
  List<PaymentMethodClass> payment = [];
  Future<List<PaymentMethodClass>> fetchPayment() async {
    final response = await http
        .get(Uri.parse('http://mse.mahgoubsons.com/api/get/payment_methods'));

    if (response.statusCode == 200) {
      var values = json.decode(response.body);
      //  print("am here ${values.toString()}");
      if (values.length > 0) {
        for (int i = 0; i < values.length; i++) {
          if (values[i] != null) {
            Map<String, dynamic> map = values[i];
            payment.add(PaymentMethodClass.fromJson(map));
            // selectedPayment.add(payment[i].id);
            //   print('store-------${store.length}');
            // print('store-------${store[i].item_name_english}');
          }
        }
      }
      // print(store[1]);
      return payment;
    } else {
      // If the server did not return a 200 OK response,
      // then throw an exception.
      print("token ${response.statusCode}");
      throw Exception('Failed to load ');
    }
  }
}
