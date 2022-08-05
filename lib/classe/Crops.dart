class Crops {
  /*id	:	1
cropcode	:	S00002
cropengname	:	Sesame - Crop Calculation
croparaname	:	محصول السمسم
*/
  final String id;
  final String cropcode;
  final String cropengname;
  final String croparaname;
  Crops(
      {required this.id,
      required this.cropcode,
      required this.cropengname,
      required this.croparaname});
  factory Crops.fromJson(Map<String, dynamic> json) {
    return Crops(
        croparaname: json['croparaname'],
        cropcode: json['cropcode'],
        cropengname: json['cropengname'],
        id: json['id']);
  }
}
