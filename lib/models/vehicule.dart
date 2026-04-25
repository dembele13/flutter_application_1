class Vehicule {
  int? id;
  final int numeroBus;   // maintenant en camelCase, plus besoin d'ignore
  final int capacite;

  Vehicule({
    this.id,
    required this.numeroBus,
    required this.capacite,
  });

  factory Vehicule.fromJson(Map<String, dynamic> json) {
    return Vehicule(
      id: json['id'] as int?,
      numeroBus: json['numero_bus'] as int? ?? 0,   // valeur par défaut 0
      capacite: json['capacite'] as int? ?? 0,      // valeur par défaut 0
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'numero_bus': numeroBus,
      'capacite': capacite,
    };
  }
}