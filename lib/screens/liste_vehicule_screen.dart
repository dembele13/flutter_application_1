// lib/screens/liste_Vehicules_screen.dart
import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/vehicule.dart';

class ListeVehiculeScreen extends StatelessWidget {
  final ApiService _apiService = ApiService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Tous les Vehicules')),
      body: FutureBuilder<List<Vehicule>>(
        future: _apiService.fetchVehicule(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Erreur : ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text('Aucun Vehicule'));
          } else {
            // ignore: non_constant_identifier_names
            final Vehicules = snapshot.data!;
            return ListView.builder(
              itemCount: Vehicules.length,
              itemBuilder: (context, index) {
                final Vehicule = Vehicules[index];
                return Card(
                  margin: EdgeInsets.all(8),
                  child: ListTile(
                    title: Text('${Vehicule.capacite} → ${Vehicule.numeroBus}'),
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