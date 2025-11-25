class Ligne {
  final String idLigne;
  final String numero;
  final String depart;
  final String destination;
  final String frequence;

  Ligne({
    required this.idLigne,
    required this.numero,
    required this.depart,
    required this.destination,
    required this.frequence,
  });

  factory Ligne.fromJson(Map<String, dynamic> json) {
    return Ligne(
      idLigne: json['idLigne'],
      numero: json['numero'],
      depart: json['depart'],
      destination: json['destination'],
      frequence: json['frequence'],
    );
  }
}
