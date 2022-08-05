class MaintinanceCalculatioClass {
  final String tractorid;
  final String tracengname;
  final String tracaraname;
  final String rangefrom;
  final String rangeto;
  final String sparereqeng;
  final String sparereqara;
  MaintinanceCalculatioClass(
      {required this.tractorid,
      required this.tracengname,
      required this.tracaraname,
      required this.rangefrom,
      required this.rangeto,
      required this.sparereqeng,
      required this.sparereqara});
  factory MaintinanceCalculatioClass.fromJson(Map<String, dynamic> json) {
    return MaintinanceCalculatioClass(
        rangefrom: json['rangefrom'],
        rangeto: json['rangeto'],
        sparereqara: json['sparereqara'],
        sparereqeng: json['sparereqeng'],
        tracaraname: json['tracaraname'],
        tracengname: json['tracengname'],
        tractorid: json['tractorid']);
  }
}
