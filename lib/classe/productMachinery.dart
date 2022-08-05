class productMachinery {
  /*http://mse.mahgoubsons.com/api/get/machineryitems */
  /*id	:	17
prodcode	:	AF30D (03 TON)
prodengname	:	Forklift Diesel (Automatic)
prodaraname	:	
 */
  final String id;
  final String prodcode;
  final String prodengname;
  final String prodaraname;
  productMachinery(
      {required this.id,
      required this.prodcode,
      required this.prodengname,
      required this.prodaraname});
  factory productMachinery.fromJson(Map<String, dynamic> json) {
    return productMachinery(
      id: json['id'],
      prodaraname: json['prodaraname'],
      prodengname: json['prodengname'],
      prodcode: json['prodcode'],
    );
  }
}
