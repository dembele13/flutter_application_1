// screens/create_reservation_screen.dart
import 'package:flutter/material.dart';
import '../services/reservation_service.dart';
import 'reservation_list_screen.dart';

class CreateReservationScreen extends StatefulWidget {
  final int voyageId;
  final String trajet;
  final String date;
  final String prix;

  const CreateReservationScreen({
    super.key,
    required this.voyageId,
    required this.trajet,
    required this.date,
    required this.prix,
  });

  @override
  State<CreateReservationScreen> createState() => _CreateReservationScreenState();
}

class _CreateReservationScreenState extends State<CreateReservationScreen> {
  final ReservationService _reservationService = ReservationService();
  bool _isLoading = false;

  Future<void> _confirmReservation() async {
    setState(() => _isLoading = true);

    try {
      await _reservationService.createReservation(
        voyageId: widget.voyageId,        // ← On passe seulement l'ID
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Réservation effectuée avec succès !'),
          backgroundColor: Colors.green,
        ),
      );

      // Redirection vers la liste des réservations
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const ReservationListScreen()),
      );
    } catch (e) {
      if (!mounted) return;

      String errorMessage = e.toString();

      // Messages plus clairs pour l'utilisateur
      if (errorMessage.contains('déjà réservé')) {
        errorMessage = 'Vous avez déjà réservé ce voyage.';
      } else if (errorMessage.contains('connecté')) {
        errorMessage = 'Vous devez être connecté pour réserver.';
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(errorMessage),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Confirmer la réservation'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Récapitulatif du voyage',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            _buildInfoRow(Icons.route, 'Trajet', widget.trajet),
            const SizedBox(height: 16),
            _buildInfoRow(Icons.calendar_today, 'Date', widget.date),
            const SizedBox(height: 16),
            _buildInfoRow(Icons.attach_money, 'Prix', '${widget.prix} FCFA'),
            const SizedBox(height: 40),

            Center(
              child: ElevatedButton(
                onPressed: _isLoading ? null : _confirmReservation,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  minimumSize: const Size(double.infinity, 56),
                ),
                child: _isLoading
                    ? const SizedBox(
                        height: 24,
                        width: 24,
                        child: CircularProgressIndicator(color: Colors.white),
                      )
                    : const Text(
                        'Confirmer la réservation',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, color: Colors.blue, size: 24),
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            label,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
        ),
        Text(
          value,
          style: const TextStyle(fontSize: 16),
        ),
      ],
    );
  }
}