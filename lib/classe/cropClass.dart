class CropClass {
  /*id	:	1
cropcode	:	S00008
cropengname	:	Sunflower (Irrigate) - Crop Calculation
croparaname	:	محصول عباد الشمس (مروي)
id	:	1
cengname	:	Sorghum
caraname	:	الذرة الرفيعة

*/
  final String id;
  final String cengname;
  final String caraname;

  CropClass({
    required this.id,
    required this.caraname,
    required this.cengname,
  });

  factory CropClass.fromJson(Map<String, dynamic> json) {
    return CropClass(
        caraname: json['caraname'], cengname: json['cengname'], id: json['id']);
  }
}
