/**id	:	1
cropcode	:	S00008
cropengname	:	Sunflower (Irrigate) - Crop Calculation
croparaname	:	محصول عباد الشمس (مروي)
 */
class CropClassUpdate {
  final String id;
  final String cropengname;
  final String croparaname;
  final String cropcode;

  CropClassUpdate(
      {required this.id,
      required this.croparaname,
      required this.cropengname,
      required this.cropcode});

  factory CropClassUpdate.fromJson(Map<String, dynamic> json) {
    return CropClassUpdate(
        croparaname: json['croparaname'],
        cropengname: json['cropengname'],
        id: json['id'],
        cropcode: json['cropcode']);
  }
}
