/*

id	:	2
brandcode	:	1
brandname	:	Massey Ferguson
soundslike	:	MSFRKSN
ArabicName	:	ماسي فيرجيسون

*/
class Brands {
  final String id;
  final String brandcode;
  final String brandname;
  final String ArabicName;
  const Brands(
      {required this.brandcode,
      required this.id,
      required this.brandname,
      required this.ArabicName});
  factory Brands.fromJson(Map<String, dynamic> json) {
    return Brands(
      id: json['id'],
      brandname: json['brandname'],
      ArabicName: json['ArabicName'],
      brandcode: json['brandcode'],
    );
  }
}
