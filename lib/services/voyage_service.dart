// services/voyage_api_service.dart
import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/voyage.dart';


class VoyageApiService {
  // Utilisez l'URL correcte pour votre environnement
  // Pour émulateur Android : http://10.0.2.2:8000/api
  // Pour simulateur iOS : http://127.0.0.1:8000/api
  // Pour appareil physique : http://<IP_LOCALE>:8000/api
  static const String baseUrl = 'http://127.0.0.1:8000/api'; // À ajuster

  final http.Client httpClient;

  VoyageApiService({http.Client? client})
      : httpClient = client ?? http.Client();

  Future<List<Voyage>> getAllVoyages() async {
   
   
    try {
      final response = await httpClient
          .get(Uri.parse('$baseUrl/voyages'))
          .timeout(const Duration(seconds: 60));
      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((json) => Voyage.fromJson(json)).toList();
      } else {
        throw Exception('Erreur ${response.statusCode}');
      }
    } on TimeoutException {
      throw Exception('Délai d’attente dépassé. Vérifiez votre connexion.');
    } catch (e) {
      throw Exception('Impossible de charger les voyages: $e');
    }
  }

  Future<List<Voyage>> searchVoyages(String query) async {
    try {
      final uri = Uri.parse('$baseUrl/voyages/search').replace(
        queryParameters: {'search': query},
      );
      final response = await httpClient
          .get(uri)
          .timeout(const Duration(seconds: 10));
      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((json) => Voyage.fromJson(json)).toList();
      } else {
        throw Exception('Erreur ${response.statusCode}');
      }
    } on TimeoutException {
      throw Exception('Délai d’attente dépassé. Vérifiez votre connexion.');
    } catch (e) {
      throw Exception('Recherche impossible: $e');
    }
  }
}