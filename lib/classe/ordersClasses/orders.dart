/* 
0
id : "5"
tracking_url : ""
date_created : "1652517153"
order_ref : "ZMR6UZ"
shopper_id : "11"
ip_address : "86.96.105.253"
mc_gross : "13938005.00"
mc_shipping : "0.00"
transaction_type_english : "Bank Transfer"
transaction_type_arabic : "-"
transaction_fee : "5.00"
delivery_address : "Flat 15 Evergreen Road Whatever New York"
store_order_status_levels_id : "1"
paid : "0"
items
0
item_id : "19"
item_code : "MF 440"
item_name_english : "440 Tractor Massey"
item_name_arabic : "ماسى 440 Tractor"
price : "13938000.00"
item_qty : "1"
order_status : "Order Submitted"
date_created_description : "Saturday 14th May 2022"

"id":"10","tracking_url":"","date_created":"1654060261","order_ref":"NSYVSA","shopper_id":"59","ip_address":"MOBILE APP","mc_gross":"5522405.00","mc_shipping":"0.00","transaction_type_english":"Bank Transfer","transaction_type_arabic":"-","transaction_fee":"5.00","delivery_address":"madena market,,,,,,,ali will recive,,,","store_order_status_levels_id":"1","paid":"0"
*/
class Items {
  final String item_id;
  final String item_code;
  final String item_name_english;
  final String item_name_arabic;
  final String price;
  final String item_qty;
  final String persengae;
  final String tax_price;
  final String tax_persengae;
  Items(
      {required this.item_id,
      required this.item_code,
      required this.item_name_english,
      required this.item_name_arabic,
      required this.price,
      required this.item_qty,
      required this.persengae,
      required this.tax_price,
      required this.tax_persengae
      });
  factory Items.fromJson(Map<String, dynamic> json) {
    return Items(
        item_id: json['item_id'],
        item_code: json['item_code'],
        item_name_english: json['item_name_english'],
        item_name_arabic: json['item_name_arabic'],
        price: json['price'],
        item_qty: json['item_qty'],
        persengae: json['persengae'],
        tax_price: json['tax_price'],
        tax_persengae: json['tax_persengae']
    );
  }
}

class Order {
  final String id;
  final String tracking_url;
  final String date_created;
  final String order_ref;
  final String shopper_id;
  final String sale_type;
  final String mc_gross;
  final String mc_shipping;
  final String transaction_type_english;
  final String transaction_type_arabic;
  final String transaction_fee;
  final String delivery_address;
  final String store_order_status_levels_id;
  final String paid;
  final String warehouse_id;
  //final List<Image> images;
  final List<Items> items;
  final String order_status;
  final String date_created_description;
  Order(
      {required this.id,
      required this.tracking_url,
      required this.date_created,
      required this.order_ref,
      required this.shopper_id,
      required this.sale_type,
      required this.mc_gross,
      required this.mc_shipping,
      required this.transaction_type_english,
      required this.transaction_type_arabic,
      required this.transaction_fee,
      required this.delivery_address,
      required this.store_order_status_levels_id,
      required this.paid,
      required this.items,
      required this.order_status,
      required this.date_created_description,
      required this.warehouse_id});

  factory Order.fromJson(Map<String, dynamic> json) {
    print("order from json ${json['order_ref']}");
    var list = json['items'] as List;
    print(list.runtimeType);
    List<Items> item = list.map((i) => Items.fromJson(i)).toList();
    return Order(
        date_created: json['date_created'],
        delivery_address: json['delivery_address'],
        id: json['id'],
        sale_type: json['sale_type'],
        mc_shipping: json['mc_shipping'],
        order_ref: json['order_ref'],
        paid: json['paid'],
        mc_gross: json['mc_gross'],
        store_order_status_levels_id: json['store_order_status_levels_id'],
        shopper_id: json['shopper_id'],
        tracking_url: json['tracking_url'],
        transaction_fee: json['transaction_fee'],
        transaction_type_arabic: json['transaction_type_arabic'],
        transaction_type_english: json['transaction_type_english'],
        date_created_description: json['date_created_description'],
        order_status: json['order_status'],
        items: item,
        warehouse_id: json['warehouse_id']);
  }
}
