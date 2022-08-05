import 'package:mse/classe/user.dart';

class UserType {
  final String id;
  final String account_type_name;
  UserType({required this.id, required this.account_type_name});
  factory UserType.fromJson(Map<String, dynamic> json) {
    return UserType(
      id: json['id'],
      account_type_name: json['account_type_name'],
    );
  }
}
