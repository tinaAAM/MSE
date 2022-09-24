class AddStoreBasket {
  //id	code	session_id	ip_address	item_id	item_code	item_qty	item_color_id	item_size_id	date_added	shopper_id
  final String id;
  final String? session;
  final String? ip_address;
  final String item_id;
  final String item_code;
  final String item_qty;
  final String? item_color_id;
  final String? item_size_id;
  final String? date_added;
  final String? shopper_id;
  AddStoreBasket(
      {required this.id,
      required this.session,
      required this.ip_address,
      required this.item_id,
      required this.item_code,
      required this.item_qty,
      required this.item_color_id,
      required this.item_size_id,
      required this.date_added,
      required this.shopper_id});
  factory AddStoreBasket.fromJson(Map<String, dynamic> json) {
    return AddStoreBasket(
        id: json['id'],
        session: json['session'],
        ip_address: json['ip_address'],
        item_id: json['item_id'],
        item_code: json['item_code'],
        item_qty: json['item_qty'],
        item_color_id: json['item_color_id'],
        item_size_id: json['item_size_id'],
        date_added: json['date_added'],
        shopper_id: json['shopper_id']);
  }
}
