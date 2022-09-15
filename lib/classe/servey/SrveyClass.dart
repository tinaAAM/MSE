// ignore: slash_for_doc_comments
/**id	:	1
url_string	:	null
survey_id	:	1
question	:	What is your name
question_ar	:	ما هو اسمك
answer_type	:	text_field
created_at	:	null

 */
class serveyClass {
  final String id;
  final String? url_string;
  final String survey_id;
  final String question;
  final String question_ar;
  final String answer_type;
  final String? created_at;
  serveyClass(
      {required this.id,
      required this.url_string,
      required this.survey_id,
      required this.question,
      required this.question_ar,
      required this.answer_type,
      required this.created_at});
  factory serveyClass.fromJson(Map<String, dynamic> json) {
    return serveyClass(
        id: json['id'],
        survey_id: json['survey_id'],
        url_string: json['url_string'],
        question: json['question'],
        question_ar: json['question_ar'],
        answer_type: json['answer_type'],
        created_at: json['created_at']);
  }
}
