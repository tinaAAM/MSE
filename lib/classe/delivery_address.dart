class DeliveryAddress {
  final String id;
  final String delivery_address;
  final String account_id;
  final String address_code;
  final String city_id;
  DeliveryAddress({
    required this.id,
    required this.delivery_address,
    required this.account_id,
    required this.address_code,
    required this.city_id,
  });
  factory DeliveryAddress.fromJson(Map<String, dynamic> json) {
    return DeliveryAddress(
      id: json['id'],
      account_id: json['account_id'],
      address_code: json['address_code'],
      delivery_address: json['delivery_address'],
      city_id: json['city_id'],
    );
  }
}
