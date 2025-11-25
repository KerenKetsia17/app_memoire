class Incident {
  final String idIncident;
  final String description;
  final String date;
  final String status;
  final String idBus;
  final String idConducteur;

  Incident({
    required this.idIncident,
    required this.description,
    required this.date,
    required this.status,
    required this.idBus,
    required this.idConducteur,
  });

  factory Incident.fromJson(Map<String, dynamic> json) {
    return Incident(
      idIncident: json['idIncident'],
      description: json['description'],
      date: json['date'],
      status: json['status'],
      idBus: json['idBus'],
      idConducteur: json['idConducteur'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'idIncident': idIncident,
      'description': description,
      'date': date,
      'status': status,
      'idBus': idBus,
      'idConducteur': idConducteur,
    };
  }
}
