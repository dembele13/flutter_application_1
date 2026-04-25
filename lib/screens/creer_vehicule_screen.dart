import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/vehicule.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class CreerVehiculeScreen extends StatefulWidget {
  @override
  _CreerVehiculeScreenState createState() => _CreerVehiculeScreenState();
}

class _CreerVehiculeScreenState extends State<CreerVehiculeScreen> {
  final _formKey = GlobalKey<FormState>();
  final _numeroBusController = TextEditingController();
  final _capaciteController = TextEditingController();

  bool _isLoading = false;

  @override
  void dispose() {
    _numeroBusController.dispose();
    _capaciteController.dispose();
    super.dispose();
  }

  Future<void> _submitForm() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);

      final vehicule = Vehicule(
        numeroBus: int.parse(_numeroBusController.text),
        capacite: int.parse(_capaciteController.text), 
      
      );

      final url = Uri.parse('http://127.0.0.1:8000/api/create-vehicule');

      try {
        final response = await http.post(
          url,
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
          },
          body: jsonEncode(vehicule.toJson()),
        );

        if (!mounted) return; // Protection
        setState(() => _isLoading = false);

        if (response.statusCode == 201) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Véhicule créé avec succès !')),
          );
          _clearForm();
          Future.delayed(Duration(seconds: 1), () {
            if (mounted) { // Protection
              Navigator.pop(context);
            }
          });
        } else {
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
        if (!mounted) return; // Protection
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Problème de connexion : $e')),
        );
      }
    }
  }

  void _clearForm() {
    _numeroBusController.clear();
    _capaciteController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Créer un véhicule')),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _numeroBusController,
                decoration: InputDecoration(labelText: 'Numéro du bus'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Champ requis';
                  if (int.tryParse(value) == null) return 'Nombre valide requis';
                  return null;
                },
              ),
              TextFormField(
                controller: _capaciteController,
                decoration: InputDecoration(labelText: 'Capacité'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Champ requis';
                  if (int.tryParse(value) == null) return 'Nombre valide requis';
                  return null;
                },
              ),
              SizedBox(height: 20),
              _isLoading
                  ? Center(child: CircularProgressIndicator())
                  : ElevatedButton(
                      onPressed: _submitForm,
                      child: Text('Créer le véhicule'),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}