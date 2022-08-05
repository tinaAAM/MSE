class trainRequest {
  /*["training_type required",
  "training_fullname required",
  "gender required","birthday required",
  "alternative_mobile_number required"]
   */
  final String training_type;
  final String training_fullname;
  final String gender;
  final String alternative_mobile_number;
  trainRequest(
      {required this.training_type,
      required this.training_fullname,
      required this.gender,
      required this.alternative_mobile_number});
  factory trainRequest.fromJson(Map<String, dynamic> json) {
    return trainRequest(
        training_type: json['training_type'],
        training_fullname: json['training_fullname'],
        alternative_mobile_number: json['alternative_mobile_number'],
        gender: json['gender']);
  }
}
