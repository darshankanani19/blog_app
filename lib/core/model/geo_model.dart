class GeoModel {
  final String lat;
  final String lng;
  GeoModel({required this.lat, required this.lng});

  factory GeoModel.fromJson(Map<String, dynamic> json) =>
      GeoModel(lat: json["lat"], lng: json["lng"]);

  Map<String, String> toJson() => {'lat': lat, 'lng': lng};

  GeoModel copyWith({String? lat, String? lng}) =>
      GeoModel(lat: lat ?? this.lat, lng: lng ?? this.lng);
}
