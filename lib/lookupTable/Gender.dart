class Gender {
  Gender(
      {required this.id, required this.arabicName, required this.englishName});

  final int id;
  final String arabicName;
  final String englishName;
  factory Gender.fromJson(Map<String, dynamic> data) {
    final id = data['id'] as int;
    final arabicName = data['ar'] as String?;
    final englishName = data['eng'] as String?;
    return Gender(id: id, arabicName: arabicName!, englishName: englishName!);
  }
}
