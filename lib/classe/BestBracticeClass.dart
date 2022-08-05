class BestPracticeClass {
  /*http://mse.mahgoubsons.com/api/get/best_practices
  
  id	:	1
title_english	:	التخزين
content_english	:	- يجب تخزين الآلات والمعدات والأدوات في مكان مظلل وحمايتها من الغبار والأجسام الغريبة.\r\n- يجب تخزين قطع الغيار في أماكن باردة وجافة ومغطاة\r\n- كن حذرًا عند تخزين العناصر وتكديسها. احرص على عدم وضع أشياء ثقيلة فوق الأشياء الخفيفة.\r\nتجنب تخزين الأشياء على الأرض - حاول دائمًا وضعها على ألواح من الأرضية لحمايتها من الماء أو أضرار الآفات.\r\nيجب تخزين المواد الكيميائية في منطقة منفصلة\r\nيجب تبخير البذور وتخزينها بشكل منفصل لتجنب التلف وفقدان المحاصيل
title_arabic	:	تخزين
content_arabic	:
  */
  final String id;
  final String title_english;
  final String content_english;
  final String title_arabic;
  final String content_arabic;
  BestPracticeClass(
      {required this.id,
      required this.title_english,
      required this.content_english,
      required this.title_arabic,
      required this.content_arabic});
  factory BestPracticeClass.fromJson(Map<String, dynamic> json) {
    return BestPracticeClass(
        content_arabic: json['content_arabic'],
        content_english: json['content_english'],
        id: json['id'],
        title_arabic: json['title_arabic'],
        title_english: json['title_english']);
  }
}
