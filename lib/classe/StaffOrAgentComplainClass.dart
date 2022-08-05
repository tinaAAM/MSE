class StaffOrAgentComplainClass {
  final String account_id;
  final String complaint_type;
  final String staff_member_name;
  final String branch;
  final String date;
  final String issue_description;
  StaffOrAgentComplainClass(
      {required this.account_id,
      required this.complaint_type,
      required this.staff_member_name,
      required this.branch,
      required this.date,
      required this.issue_description});
  factory StaffOrAgentComplainClass.fromJson(Map<String, dynamic> json) {
    return StaffOrAgentComplainClass(
        account_id: json['account_id'],
        branch: json['branch'],
        complaint_type: json['complaint_type'],
        date: json['date'],
        issue_description: json['issue_description'],
        staff_member_name: json['staff_member_name']);
  }
}
