/**{
  "id": "1",
    "callid": "29                  ",
    "subject": "general service genenator",
    "custcode": "job no.531",
    "custname": "Hassan Abdin",
    "mfrserno": null,
    "interserno": null,
    "itemcode": null,
    "itemgrp": null,
    "servicestatus": "Service Closed",
    "createdate": "2018-01-24 00:00:00",
    "closedate": "2018-05-09 00:00:00",
    "updatedate": "2018-05-09 00:00:00",
    "docno": "18100002"
}
id: 15, subject: Test From Mobile app, custcode: Mob000002, custname: TESTING, servicestatus: Service Open, createdate: 2022-06-29 00:00:00.000
 */
class ServiceStatusClass {
  final String id;
  final String? callid;
  final String subject;
  final String custcode;
  final String custname;
  //final String mfrserno;
  // final String interserno;
  // final String itemcode;
  // final String itemgrp;
  final String servicestatus;
  final String createdate;
  //final String closedate;
  // final String updatedate;
//  final String docno;

  ServiceStatusClass({
    required this.id,
    required this.callid,
    required this.subject,
    required this.custcode,
    required this.custname,
    // required this.mfrserno,
    //  required this.interserno,
    //  required this.itemcode,
    //  required this.itemgrp,
    required this.servicestatus,
    required this.createdate,
    //   required this.closedate,
    ///  required this.docno,
  });
  factory ServiceStatusClass.fromJson(Map<String, dynamic> json) {
    return ServiceStatusClass(
      id: json['id'],
      callid: json['callid'],
      subject: json['subject'],
      custcode: json['custcode'],
      custname: json['custname'],
      // mfrserno: json['mfrserno'],
      //  interserno: json['interserno'],
      // itemcode: json['itemcode'],
      // itemgrp: json['itemgrp'],
      servicestatus: json['servicestatus'],
      createdate: json['createdate'],
      //  closedate: json['closedate'],
      //  updatedate: json['updatedate'],
      //  docno: json['docno']);
    );
  }
}
