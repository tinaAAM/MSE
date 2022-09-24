class CartItemClass {
  final String id;
  final String item_name_english;
  final String item_name_arabic;
  final String item_code;
  final String price;
  final String item_id;
  final String code;
  final String item_qty;
  final String? promo_code_id;
  final String percentage;
  final String tax_persengae;

  CartItemClass({
    required this.id,
    required this.item_name_english,
    required this.item_name_arabic,
    required this.item_code,
    required this.price,
    required this.item_id,
    required this.code,
    required this.item_qty,
    required this.promo_code_id,
    required this.percentage,
    required this.tax_persengae,
  });

  factory CartItemClass.fromJson(Map<String, dynamic> json) {
    return CartItemClass(
        id: json['id'],
        code: json['code'],
        item_id: json['item_id'],
        item_code: json['item_code'],
        item_name_arabic: json['item_name_arabic'],
        item_name_english: json['item_name_english'],
        item_qty: json['item_qty'],
        price: json['price'],
        promo_code_id: json['promo_code_id'],
        percentage: json['persengae'].toString(),
        tax_persengae: json['tax_persengae']
    );
  }
}
