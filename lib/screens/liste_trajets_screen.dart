// lib/screens/liste_trajets_screen.dart
import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/trajet.dart';

class ListeTrajetsScreen extends StatelessWidget {
  final ApiService _apiService = ApiService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Tous les trajets')),
      body: FutureBuilder<List<Trajet>>(
        future: _apiService.fetchTrajets(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Erreur : ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text('Aucun trajet'));
          } else {
            final trajets = snapshot.data!;
            return ListView.builder(
              itemCount: trajets.length,
              itemBuilder: (context, index) {
                final trajet = trajets[index];
                return Card(
                  margin: EdgeInsets.all(8),
                  child: ListTile(
                    title: Text('${trajet.depart} → ${trajet.arrivee}'),
                    // Vous pouvez ajouter plus d'infos si disponibles
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}