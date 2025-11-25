class Position {
  final String idBus;
  final double latitude;
  final double longitude;

  Position({
    required this.idBus,
    required this.latitude,
    required this.longitude,
  });

  factory Position.fromJson(Map<String, dynamic> json) {
    return Position(
      idBus: json['idBus'],
      latitude: json['latitude'],
      longitude: json['longitude'],
    );
  }
}
