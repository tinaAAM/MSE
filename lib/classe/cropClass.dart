class CropClass {
  /*id	:	1
cropcode	:	S00008
cropengname	:	Sunflower (Irrigate) - Crop Calculation
croparaname	:	محصول عباد الشمس (مروي)
*/
  final String id;
  final String cropcode;
  final String cropengname;
  final String croparaname;
  CropClass(
      {required this.id,
      required this.cropcode,
      required this.cropengname,
      required this.croparaname});

  factory CropClass.fromJson(Map<String, dynamic> json) {
    return CropClass(
        croparaname: json['croparaname'],
        cropcode: json['cropcode'],
        cropengname: json['cropengname'],
        id: json['id']);
  }
}
