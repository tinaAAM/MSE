/*
id	:	1
warehousecode	:	MSIS016
branch	:	3
warehousename	:	New Halfa Store (MSIS)
wharname	:	مخزن حلفا الجديدة (المدخلات)


*/
class WareHouse {
  final String id;
  final String warehousecode;
  final String branch;
  final String warehousename;
  final String wharname;
  WareHouse(
      {required this.id,
      required this.warehousecode,
      required this.branch,
      required this.warehousename,
      required this.wharname});
  factory WareHouse.fromJson(Map<String, dynamic> json) {
    return WareHouse(
        id: json['id'],
        warehousecode: json['warehousecode'],
        branch: json['branch'],
        warehousename: json['warehousename'],
        wharname: json['wharname']);
  }
}
