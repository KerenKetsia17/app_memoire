class Arret {
  final String idArret;
  final String nom;
  final double latitude;
  final double longitude;
  final String idLigne;

  Arret({
    required this.idArret,
    required this.nom,
    required this.latitude,
    required this.longitude,
    required this.idLigne,
  });

  factory Arret.fromJson(Map<String, dynamic> json) {
    return Arret(
      idArret: json['idArret'],
      nom: json['nom'],
      latitude: json['latitude'],
      longitude: json['longitude'],
      idLigne: json['idLigne'],
    );
  }
}
