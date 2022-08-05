import 'package:http/http.dart';
import 'package:mse/registrationDetails.dart';

/**"id":"1","title":"First Survey","description":"This survey for testing.","created_at":null,"active":"1" */
class GetServey {
  final String id;
  final String title;
  final String title_ar;
  final String description;
  final String created_at;
  final String active;
  GetServey(
      {required this.id,
      required this.title,
      required this.title_ar,
      required this.description,
      required this.created_at,
      required this.active});
  factory GetServey.fromJson(Map<String, dynamic> json) {
    return GetServey(
      id: json['id'],
      title: json['title'],
      title_ar: json['title_ar'],
      description: json['description'],
      created_at: json['created_at'],
      active: json['active'],
    );
  }
}
