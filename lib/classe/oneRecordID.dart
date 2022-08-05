/*

id : "1"
url_string : "gear"
item_code : "044079R1"
item_name_english : "Gear"
item_name_arabic : ""
item_group_id : "104"
brand_code : "-1"
sounds_like : "JR"
price : "171419.00"
brand_name : "Spare Parts"
available_qty : "3"
item_description_english : ""
item_description_arabic : ""
picture : ""
resources_id : 0
picture_path : "http://mse.mahgoubsons.com/item_resources_module/item_resources_pics/0/"
thumbnail_path : "http://mse.mahgoubsons.com/item_resources_module/item_resources_pics_thumbnails/0/"

*/
class OneRecordId {
  final String id;
  final String url_string;
  final String item_code;
  final String item_name_english;
  final String item_name_arabic;
  final String item_group_id;
  final String brand_code;
  final String price;
  final String brand_name_en;
  final String brand_name_ar;
  final String available_qty;
  //,"item_description_english":"","item_description_arabic":""
  final String item_description_english;
  final String item_description_arabic;
  final String picture;
  final String picture_path;
  final String thumbnail_path;
  final List gallery_pics;
  const OneRecordId(
      {required this.id,
      required this.url_string,
      required this.item_code,
      required this.item_name_english,
      required this.item_name_arabic,
      required this.item_group_id,
      required this.brand_code,
      required this.price,
      required this.brand_name_ar,
      required this.brand_name_en,
      required this.available_qty,
      required this.item_description_english,
      required this.item_description_arabic,
      required this.picture,
      required this.picture_path,
      required this.thumbnail_path,
      required this.gallery_pics});
  factory OneRecordId.fromJson(Map<String, dynamic> json) {
    return OneRecordId(
        id: json['id'],
        url_string: json['url_string'],
        item_code: json['item_code'],
        item_name_english: json['item_name_english'],
        item_name_arabic: json['item_name_arabic'],
        item_group_id: json['item_group_id'],
        brand_code: json['brand_code'],
        price: json['price'],
        brand_name_en: json['brand_name_en'],
        brand_name_ar: json['brand_name_ar'],
        available_qty: json['available_qty'],
        item_description_english: json['item_description_english'],
        item_description_arabic: json['item_description_arabic'],
        picture: json['picture'],
        picture_path: json['picture_path'],
        thumbnail_path: json['thumbnail_path'],
        gallery_pics: json['gallery_pics'] as List);
  }
}
