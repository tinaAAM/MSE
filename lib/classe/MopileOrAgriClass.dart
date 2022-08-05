class MobileAgricultureComplainClass {
  /*["complaint_type required","issue_description required"]*/
  final String complaint_type;
  final String issue_description;
  MobileAgricultureComplainClass(
      {required this.complaint_type, required this.issue_description});
  factory MobileAgricultureComplainClass.fromJson(Map<String, dynamic> json) {
    return MobileAgricultureComplainClass(
      complaint_type: json['complaint_type'],
      issue_description: json['issue_description'],
    );
  }
}
