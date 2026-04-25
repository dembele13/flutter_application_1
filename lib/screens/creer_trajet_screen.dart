import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/trajet.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class CreerTrajetScreen extends StatefulWidget {
  @override
  _CreerTrajetScreenState createState() => _CreerTrajetScreenState();
}

class _CreerTrajetScreenState extends State<CreerTrajetScreen> {
  final _formKey = GlobalKey<FormState>();
 
  final _departController = TextEditingController();
  final _arriveeController = TextEditingController();

  bool _isLoading = false;

  @override
  void dispose() {

    _departController.dispose();
    _arriveeController.dispose();
    super.dispose();
  }

  Future<void> _submitForm() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);

      final trajet = Trajet(

        depart: _departController.text,
        arrivee: _arriveeController.text,
      );

      final url = Uri.parse('http://127.0.0.1:8000/api/create-trajet'); 

      try {
        final response = await http.post(
          url,
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
          },
          body: jsonEncode(trajet.toJson()),
        );

        setState(() => _isLoading = false);

        if (response.statusCode == 201) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Trajet créé avec succès !')),
          );
          _clearForm();
          // Retour à l'écran précédent après 1 seconde
          Future.delayed(Duration(seconds: 1), () {
            Navigator.pop(context);
          });
        } else {
          // Gestion d'erreur
          String message = 'Erreur inconnue';
          try {
            final error = jsonDecode(response.body);
            message = error['message'] ?? error.toString();
          } catch (_) {}
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Erreur : $message')),
          );
        }
      } catch (e) {
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Problème de connexion : $e')),
        );
      }
    }
  }

  void _clearForm() {
    _departController.clear();
    _arriveeController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Créer un trajet')),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _departController,
                decoration: InputDecoration(labelText: 'Départ'),
                validator: (value) => value!.isEmpty ? 'Champ requis' : null,
              ),
              TextFormField(
                controller: _arriveeController,
                decoration: InputDecoration(labelText: 'Destination'),
                validator: (value) => value!.isEmpty ? 'Champ requis' : null,
              ),
              SizedBox(height: 20),
              _isLoading
                  ? Center(child: CircularProgressIndicator())
                  : ElevatedButton(
                      onPressed: _submitForm,
                      child: Text('Créer le trajet'),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}