/* 

[{"id":"1",
"category_name_english":"Impliments",
"category_name_arabic":"\u0627\u062f\u0648\u0627\u062a",
"parent_category_id":"0",
"priority":"1",
"url_string":"impliments"},
*/
class CatogreyList {
  final String id;
  final String url_string;
  final String category_name_english;
  final String category_name_arabic;
  final String parent_category_id;
  final String priority;
  // final String groupcode;
  // final String url_string;
  //final String branchcode;
  const CatogreyList({
    required this.id,
    required this.url_string,
    required this.category_name_english,
    required this.parent_category_id,
    required this.priority,
    // required this.groupcode,
    required this.category_name_arabic,
    //  required this.url_string,
  });
  factory CatogreyList.fromJson(Map<String, dynamic> json) {
    return CatogreyList(
        id: json['id'],
        url_string: json['url_string'],
        category_name_english: json['category_name_english'],
        parent_category_id: json['parent_category_id'],
        priority: json['priority'],
        // groupcode: json['groupcode'],
        category_name_arabic: json['category_name_arabic']
        //  url_string: json['url_string']
        );
  }
}
