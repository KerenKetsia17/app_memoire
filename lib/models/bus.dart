class Bus {
  final String idBus;
  final String numero;
  final int capacite;
  final String status;
  final String idLigne;

  Bus({
    required this.idBus,
    required this.numero,
    required this.capacite,
    required this.status,
    required this.idLigne,
  });

  factory Bus.fromJson(Map<String, dynamic> json) {
    return Bus(
      idBus: json['idBus'],
      numero: json['numero'],
      capacite: json['capacite'],
      status: json['status'],
      idLigne: json['idLigne'],
    );
  }
  
}
