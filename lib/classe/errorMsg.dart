class ErrorM {
  final List errors;

  ErrorM({required this.errors});

  factory ErrorM.fromJson(List<dynamic> json) {
    return ErrorM(errors: json as List);
  }
}
