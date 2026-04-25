class Trajet {
  int? id;
  final String depart;
  final String arrivee;

  Trajet({
    this.id, // rendu optionnel (nullable)
    required this.depart,
    required this.arrivee,
  });

  // Constructeur de désérialisation JSON
  factory Trajet.fromJson(Map<String, dynamic> json) {
    return Trajet(
      id: json['id'] as int?, // peut être null si absent
      depart: json['depart'] as String? ?? '',
      arrivee: json['arrivee'] as String? ?? '',
    );
  }

  // Méthode de sérialisation JSON
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id, // n'inclut l'id que s'il est non nul
      'depart': depart,
      'arrivee': arrivee,
    };
  }
}