import 'dart:convert';
import 'package:flutter_application_1/models/trajet.dart';
import 'package:flutter_application_1/models/vehicule.dart';
import 'package:http/http.dart' as http;



import 'auth_service.dart';

class ApiService {
  final AuthService _authService = AuthService();

  // Méthode générique GET authentifiée
  Future<dynamic> get(String endpoint) async {
    final response = await _authService.authGet(endpoint);
    
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else if (response.statusCode == 401) {
      // Token expiré ou invalide → déconnecter l'utilisateur ?
      await _authService.logout();
      throw Exception('Session expirée. Veuillez vous reconnecter.');
    } else {
      throw Exception('Erreur ${response.statusCode}: ${response.body}');
    }
  }

  // Méthode générique POST authentifiée
  Future<dynamic> post(String endpoint, Map<String, dynamic> body) async {
    final response = await _authService.authPost(endpoint, body);
    
    if (response.statusCode == 200 || response.statusCode == 201) {
      return jsonDecode(response.body);
    } else if (response.statusCode == 401) {
      await _authService.logout();
      throw Exception('Session expirée. Veuillez vous reconnecter.');
    } else {
      throw Exception('Erreur ${response.statusCode}: ${response.body}');
    }
  }

  // Tu peux ajouter put, delete, etc. de la même façon

 

 

 
  
   final String baseUrl = 'http://127.0.0.1:8000/api';
   

  // creer  des trajets 
  Future<bool> createTrajet(Trajet trajet) async {
    final url = Uri.parse('$baseUrl/create-trajet');
    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(trajet.toJson()),
      );
      return response.statusCode == 201;
    } catch (e) {
      print('Erreur réseau : $e');
      return false;
    }
   }

    // Récupérer tous les trajets

    
  Future<List<Trajet>> fetchTrajets() async {
    final url = Uri.parse('$baseUrl/liste-trajet');
    try {
      final response = await http.get(
        url,
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        List<dynamic> data = jsonDecode(response.body);
        return data.map((json) => Trajet.fromJson(json)).toList();
      } else {
        throw Exception('Erreur lors du chargement des trajets');
      }
    } catch (e) {
      throw Exception('Problème réseau : $e');
    }
  }

  // creeer un vehicule 
   Future<bool> createVehicule(Trajet trajet) async {
    final url = Uri.parse('$baseUrl/create-bus');
    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(trajet.toJson()),
      );
      return response.statusCode == 201;
    } catch (e) {
      print('Erreur réseau : $e');
      return false;
    }
   }

   // liste des vehicules 
   Future<List<Vehicule>> fetchVehicule() async {
    final url = Uri.parse('$baseUrl/liste-bus');
    try {
      final response = await http.get(
        url,
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        List<dynamic> data = jsonDecode(response.body);
        return data.map((json) => Vehicule.fromJson(json)).toList();
      } else {
        throw Exception('Erreur lors du chargement des trajets');
      }
    } catch (e) {
      throw Exception('Problème réseau : $e');
    }
  }

}





  


// Récupérer tous les véhicules











  

