/*
id : "2"
slide_headline : "Second Slide Ahoy!"
slide_body : "This is a custom message that you can easily change!"
slide_button_text : "Learn More"
slide_button_destination : "https://speedcodingacademy.com"
published : "1"
picture : "2.jpeg"
picture_path : "http://mse.mahgoubsons.com/promo_slides_module/promo_slides_pics/2/2.jpeg"  */

class Slide_promo {
  final String id;
  final String slide_headline;
  final String slide_body;
  final String picture_path;

  const Slide_promo({
    required this.id,
    required this.slide_headline,
    required this.slide_body,
    required this.picture_path,
  });

  factory Slide_promo.fromJson(Map<String, dynamic> json) {
    return Slide_promo(
        id: json['id'],
        slide_headline: json['slide_headline'],
        slide_body: json['slide_body'],
        picture_path: json['picture_path']);
  }
}
