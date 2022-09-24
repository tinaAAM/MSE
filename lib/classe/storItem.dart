/* 
*id : "30"
*url_string : "chisel-plough-baldan"
*item_code : "Chisel plough ASTH 11 Tynes"
*item_name_english : "Chisel Plough Baldan"
*item_name_arabic : ""
*item_group_id : "110"
*brand_code : "-1"
sounds_like : "XSLPLFBLTN"
*price : "2492800.00"
*brand_name_en : "Spare Parts"
*brand_name_ar : "إسبيرات"
*available_qty : "1"
*category_id : "110"
*category_url_string : "land-preparation"
*category_name_english : "Land Preparation"
*category_name_arabic : "اعداد الارض"
picture_file_name
*picture_path : ""
thumbnail_path : ""*/
class StoreItem {
  final String id;
  final String url_string;
  final String item_name_english;
  final String item_name_arabic;
  final String item_group_id;
  final String item_code;
  final String? category_id;
  final String price;
  final String? category_url_string;
  final String brand_code;
  final String brand_name_en;
  final String brand_name_ar;
  final String available_qty;
  final String? category_name_english;
  final String? category_name_arabic;
  final String picture_path;
  final String picture_file_name;

  StoreItem(
      {required this.id,
      required this.url_string,
      required this.item_name_english,
      required this.item_name_arabic,
      required this.item_group_id,
      required this.item_code,
      required this.brand_code,
      required this.price,
      // required this.category_id,
      required this.brand_name_en,
      required this.available_qty,
      // required this.category_url_string,

      required this.picture_path,
      required this.brand_name_ar,
      required this.category_id,
      required this.category_url_string,
      required this.category_name_english,
      required this.category_name_arabic,
      required this.picture_file_name});
  factory StoreItem.fromJson(Map<String, dynamic> json) {
    return StoreItem(
        id: json['id'],
        url_string: json['url_string'],
        item_name_english: json['item_name_english'],
        item_name_arabic: json['item_name_arabic'],
        item_group_id: json['item_group_id'],
        item_code: json['item_code'],
        brand_code: json['brand_code'],
        price: json['price'],
        category_id: json[' category_id '],
        brand_name_en: json['brand_name_en'],
        available_qty: json['available_qty'],
        category_url_string: json['category_url_string'],
        picture_path: json['picture_path'],
        brand_name_ar: json['brand_name_ar'],
        category_name_english: json['category_name_english'],
        category_name_arabic: json['category_name_arabic'],
        picture_file_name: json['picture_file_name']);
  }
}
