class FQSClass {
  /*id	:	1
question_arabic	:	ما اسمك
answer_arabic	:	اسمي محمد
question_english	:	what is your name?
answer_english	:	My name is Mohamed
active	:	1
 */
  final String id;
  final String question_arabic;
  final String answer_arabic;
  final String question_english;
  final String answer_english;
  final String active;
  FQSClass(
      {required this.id,
      required this.question_arabic,
      required this.answer_arabic,
      required this.question_english,
      required this.answer_english,
      required this.active});
  factory FQSClass.fromJson(Map<String, dynamic> json) {
    return FQSClass(
        id: json['id'],
        question_arabic: json['question_arabic'],
        answer_arabic: json['answer_arabic'],
        question_english: json['question_english'],
        answer_english: json['answer_english'],
        active: json['active']);
  }
}
