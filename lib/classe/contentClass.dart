class Content {
  final String id;
  final String url_string;
  final String page_title_english;
  final String page_body_english;
  final String page_title_arabic;
  final String page_body_arabic;
  final String published;
  Content(
      {required this.id,
      required this.url_string,
      required this.page_title_english,
      required this.page_body_english,
      required this.page_title_arabic,
      required this.page_body_arabic,
      required this.published});
  factory Content.fromJson(Map<String, dynamic> json) {
    return Content(
        id: json['id'],
        page_body_arabic: json['page_body_arabic'],
        page_title_arabic: json['page_title_arabic'],
        page_body_english: json['page_body_english'],
        page_title_english: json['page_title_english'],
        published: json['published'],
        url_string: json['url_string']);
  }
}
