/**id	:	1
cropcode	:	S00008
cropengname	:	Sunflower (Irrigate) - Crop Calculation
croparaname	:	محصول عباد الشمس (مروي)
 */
class CropdiseasesClassUpdate {
  final String id;
  final String cengname;
  final String caraname;

  CropdiseasesClassUpdate(
      {required this.id,
      required this.cengname,
      required this.caraname,});

  factory CropdiseasesClassUpdate.fromJson(Map<String, dynamic> json) {
    return CropdiseasesClassUpdate(
        id: json['id'],
        cengname: json['cengname'],
        caraname: json['caraname']
    );
  }
}
