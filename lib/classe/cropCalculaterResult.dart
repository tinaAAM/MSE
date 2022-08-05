/** {"status":true,
 * "data":[{"id":"103",
 * "productcode":"S00008",
 * "productname":"Sunflower (Irrigate) - Crop Calculation",
 * "estimatedbagsperfed":"0",
 * "1feddan":"1",
 * "bagprice":"21000.000000",
 * "steps":"Fertiliser Step",
 * "componentcode":"0",
 * "componentengname":"0",
 * "componentarabname":"0",
 * "planqty":".0000","requiredqty":
 * ".0000","units":"0",
 * "qtyprice":".0000"},
 * {"id":"104","productcode":"S00008","productname":"Sunflower (Irrigate) - Crop Calculation",
 * "estimatedbagsperfed":"10","1feddan":"1","bagprice":"21000.000000","steps":"0",
 * "componentcode":"SV 66","componentengname":"Sunflower Seeds packed 400 x 20 kg bags",
 * "componentarabname":"\u0645\u062d\u0635\u0648\u0644 \u0639\u0628\u0627\u062f \u0627\u0644\u0634\u0645\u0633",
 * "planqty":".1000","requiredqty":"2.0000","units":"KG","qtyprice":"18000.0000"} */
class CropCalculaterClass {
  final String id;
  final String productcode;
  final String productname;
  final String estimatedbagsperfed;
  final String feddan;
  final String bagprice;
  final String steps;
  final String componentcode;
  final String componentengname;
  final String componentarabname;
  final String planqty;
  final String requiredqty;
  final String units;
  final String qtyprice;
  CropCalculaterClass(
      {required this.feddan,
      required this.id,
      required this.productcode,
      required this.productname,
      required this.estimatedbagsperfed,
      required this.bagprice,
      required this.steps,
      required this.componentcode,
      required this.componentengname,
      required this.componentarabname,
      required this.planqty,
      required this.requiredqty,
      required this.units,
      required this.qtyprice});

  factory CropCalculaterClass.fromJson(Map<String, dynamic> json) {
    return CropCalculaterClass(
        bagprice: json['bagprice'],
        componentarabname: json['componentarabname'],
        componentcode: json['componentcode'],
        componentengname: json['componentengname'],
        estimatedbagsperfed: json['estimatedbagsperfed'],
        feddan: json['1feddan'],
        id: json['id'],
        planqty: json['planqty'],
        productcode: json['productcode'],
        productname: json['productname'],
        qtyprice: json['qtyprice'],
        requiredqty: json['requiredqty'],
        steps: json['steps'],
        units: json['units']);
  }
}
