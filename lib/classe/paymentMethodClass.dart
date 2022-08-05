/*
{"id":"3","transaction_title":"Cheque","transaction_fee":"0.00"}] 
*/
class PaymentMethodClass {
  final String id;
  final String transaction_title;
  final String transaction_fee;
  PaymentMethodClass(
      {required this.id,
      required this.transaction_title,
      required this.transaction_fee});
  factory PaymentMethodClass.fromJson(Map<String, dynamic> json) {
    return PaymentMethodClass(
        id: json['id'],
        transaction_title: json['transaction_title'],
        transaction_fee: json['transaction_fee']);
  }
}
