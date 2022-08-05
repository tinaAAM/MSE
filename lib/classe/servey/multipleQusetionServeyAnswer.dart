/**id	:	5
survey_question_id	:	5
answer_en	:	Good
answer_ar	:	جيدة
 */
class multipleAnswerServeyQuestion {
  final String id;
  final String survey_question_id;
  final String answer_en;
  final String answer_ar;
  multipleAnswerServeyQuestion(
      {required this.id,
      required this.survey_question_id,
      required this.answer_en,
      required this.answer_ar});
  factory multipleAnswerServeyQuestion.fromJson(Map<String, dynamic> json) {
    return multipleAnswerServeyQuestion(
      id: json['id'],
      survey_question_id: json['survey_question_id'],
      answer_en: json['answer_en'],
      answer_ar: json['answer_ar'],
    );
  }
}
