class createExpertConsult {
  /**["agriculture_consult_and_expert_areas_id required","customer_question required"] 
   * http://mse.mahgoubsons.com/agricultural_consult_and_experts/create_agricultural_consult_and_experts_api
  */
  final String agriculture_consult_and_expert_areas_id;
  final String customer_question;
  createExpertConsult(
      {required this.agriculture_consult_and_expert_areas_id,
      required this.customer_question});
  factory createExpertConsult.fromJson(Map<String, dynamic> json) {
    return createExpertConsult(
        agriculture_consult_and_expert_areas_id:
            json['agriculture_consult_and_expert_areas_id'],
        customer_question: json['customer_question']);
  }
}
