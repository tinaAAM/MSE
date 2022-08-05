/**["survey_id required","survey_answers required"] */
class Answer {
  /* "survey_question_id":"1",
            "answer":1*/
  final String survey_question_id;
  final String answer;
  Answer({required this.survey_question_id, required this.answer});
  factory Answer.fromJson(Map<String, dynamic> json) {
    return Answer(
      survey_question_id: json['survey_question_id'],
      answer: json['answer'],
    );
  }
  Map<String, dynamic> toJson() => {
        "survey_question_id": survey_question_id,
        "answer": answer,
      };
}

class submintServey {
  final String survey_id;
  final List<Answer> survey_answers;
  submintServey({required this.survey_answers, required this.survey_id});
  factory submintServey.fromJson(Map<String, dynamic> json) {
    var list = json['survey_answers'] as List;
    List<Answer> answer = list.map((i) => Answer.fromJson(i)).toList();
    return submintServey(
      survey_id: json['survey_id'],
      survey_answers: json['survey_answers'],
    );
  }
}
