class AddressCities {
  /*"id": "1",
    "name_ar": "الخرطوم",
    "name_en": "Khartoum",
    "delivery_price": "15000.00" */
  final String id;
  final String name_ar;
  final String name_en;
  final String delivery_price;
  AddressCities(
      {required this.id,
      required this.name_ar,
      required this.name_en,
      required this.delivery_price});
  factory AddressCities.fromJson(Map<String, dynamic> json) {
    return AddressCities(
        delivery_price: json['delivery_price'],
        id: json['id'],
        name_ar: json['name_ar'],
        name_en: json['name_en']);
  }
}
