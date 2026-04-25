import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/reservation.dart';

class ReservationService {
  static const String baseUrl = 'http://127.0.0.1:8000/api';
  // Sur émulateur Android : http://10.0.2.2:8000/api

  // ====================== CRÉER UNE RÉSERVATION ======================
  Future<Reservation> createReservation({required int voyageId}) async {
  final prefs = await SharedPreferences.getInstance();
  final token = prefs.getString('auth_token');

  if (token == null || token.isEmpty) {
    throw Exception('Vous devez être connecté pour réserver');
  }

  final response = await http.post(
    Uri.parse('$baseUrl/reservations'),
    headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $token',
    },
    body: jsonEncode({'voyage_id': voyageId}),
  );

  final data = jsonDecode(response.body);

  if (response.statusCode == 200 || response.statusCode == 201) {
    // Succès : retourne la réservation créée
    return Reservation.fromJson(data['reservation'] as Map<String, dynamic>);
  } else if (response.statusCode == 409) {
    throw Exception(data['message'] ?? 'Vous avez déjà réservé ce voyage');
  } else if (response.statusCode == 401) {
    throw Exception('Session expirée. Veuillez vous reconnecter.');
  } else {
    throw Exception(data['message'] ?? 'Erreur lors de la réservation');
  }
}

  // ====================== RÉCUPÉRER MES RÉSERVATIONS ======================
  Future<List<Reservation>> myReservations() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('auth_token');

    if (token == null || token.isEmpty) {
      throw Exception('Vous devez être connecté pour voir vos réservations');
    }

    final response = await http.get(
      Uri.parse('$baseUrl/reservations/my'),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    final data = jsonDecode(response.body);

    if (response.statusCode == 200) {
      final List<dynamic> reservationsJson = data['reservations'] ?? [];
      return reservationsJson
          .map((json) => Reservation.fromJson(json as Map<String, dynamic>))
          .toList();
    } else if (response.statusCode == 401) {
      throw Exception('Session expirée. Veuillez vous reconnecter.');
    } else {
      throw Exception(data['message'] ?? 'Erreur lors du chargement des réservations');
    }
  }
}