class ConsuleExpertClass {
  /**http://mse.mahgoubsons.com/api/get/agriculture_consult_and_expert_areass
   * id	:	1
title_english	:	Crops & Seeds
title_arabic	:	المحاصيل

   */
  final String id;
  final String title_english;
  final String title_arabic;
  ConsuleExpertClass(
      {required this.id,
      required this.title_english,
      required this.title_arabic});

  factory ConsuleExpertClass.fromJson(Map<String, dynamic> json) {
    return ConsuleExpertClass(
        id: json['id'],
        title_arabic: json['title_arabic'],
        title_english: json['title_english']);
  }
}
