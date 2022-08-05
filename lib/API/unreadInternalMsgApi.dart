import 'package:http/http.dart' as http;
import 'package:mse/classe/internalMsgClass.dart';
import 'dart:convert';
import 'dart:io';

import 'package:mse/classe/oneRecordID.dart';

class UnreadInternalMsg {
  Future<int> fetchUreadMsg(String token) async {
    List<InternalMsg> msg = [];

    final response = await http.get(
      Uri.parse('http://mse.mahgoubsons.com/your_messages/get_inbox'),
      // Send authorization headers to the backend.
      headers: {"TRONGATETOKEN": token},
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
            if (InternalMsg.fromJson(map).opened == '0')
              msg.add(InternalMsg.fromJson(map));
            print("internal msg ${msg.length}");
          }
        }
      }
    }
    return msg.length;
  }
}
