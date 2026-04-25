import 'trajet.dart';

class Voyage {
  final int id;
  final int trajetId;
  final int vehiculeId;
  final String dateDepart;      // format 'YYYY-MM-DD'
  final String heureDepart;     // format 'HH:mm:ss'
  final int prixPlace;
  final int placesDisponibles;
  final Trajet trajet;
  final Map<String, dynamic> vehicule;

  // Getter qui combine date et heure pour obtenir un DateTime complet
  DateTime? get dateTimeDepart {
    try {
      return DateTime.parse('$dateDepart $heureDepart');
    } catch (e) {
      return null;
    }
  }

  Voyage({
    required this.id,
    required this.trajetId,
    required this.vehiculeId,
    required this.dateDepart,
    required this.heureDepart,
    required this.prixPlace,
    required this.placesDisponibles,
    required this.trajet,
    required this.vehicule,
  });

  factory Voyage.fromJson(Map<String, dynamic> json) {
    return Voyage(
      id: json['id'],
      trajetId: json['trajet_id'],
      vehiculeId: json['vehicule_id'],
      dateDepart: json['date_depart'] ?? '',
      heureDepart: json['heure_depart'] ?? '',
      prixPlace: json['prix_place'] ?? 0,
      placesDisponibles: json['places_disponibles'] ?? 0,
      trajet: Trajet.fromJson(json['trajet'] ?? {}),
      vehicule: json['vehicule'] ?? {},
    );
  }
}