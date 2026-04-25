// models/reservation.dart
import 'voyage.dart';

class Reservation {
  final int id;
  final int userId;
  final int voyageId;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final String ticketNumber;
  final String? qrCode;   // contiendra le SVG ou le texte du QR
  final Voyage? voyage; // optionnel, si l'API inclut les détails

  Reservation({
    required this.id,
    required this.userId,
    required this.voyageId,
    required this.createdAt,
    required this.ticketNumber,
    this.qrCode,
    this.updatedAt,
    this.voyage,
  });

  factory Reservation.fromJson(Map<String, dynamic> json) {
    return Reservation(
      id: json['id'],
      userId: json['user_id'],
      voyageId: json['voyage_id'],
      ticketNumber: json['ticket_number'] ?? 'TKT-00000000',
      qrCode: json['qr_code'] ?? '',
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: json['updated_at'] != null ? DateTime.parse(json['updated_at']) : null,
      voyage: json['voyage'] != null ? Voyage.fromJson(json['voyage']) : null,
    );
  }

  // Propriété calculée pour le statut (exemple)
  String get statut {
    if (voyage == null) return 'Confirmé';
    // Logique personnalisée (ex: si date passée => "Terminé")
    final dateDepart = DateTime.parse(voyage!.dateDepart);
    return dateDepart.isBefore(DateTime.now()) ? 'Terminé' : 'Confirmé';
  }
}