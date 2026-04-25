import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'dart:convert';
import '../models/reservation.dart';


class TicketScreen extends StatelessWidget {
  final Reservation reservation;

  const TicketScreen({super.key, required this.reservation });

  String _getQrData() {
    final data = {
      'ticket_number': reservation.ticketNumber,
     
      'voyage_id': reservation.voyageId,
      'created_at': reservation.createdAt.toIso8601String(),
    };
    return jsonEncode(data);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mon Ticket'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ... (carte avec numéro, statut, date)
            const SizedBox(height: 20),
            const Text(
              'QR Code de validation',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Center(
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      spreadRadius: 2,
                      blurRadius: 5,
                    ),
                  ],
                ),
                child: QrImageView(
                  data: _getQrData(),
                  version: QrVersions.auto,
                  size: 250,
                  gapless: false,
                ),
              ),
            ),
            const SizedBox(height: 12),
            const Center(
              child: Text(
                'Scannez ce code pour valider votre voyage',
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return DateFormat('dd MMM yyyy HH:mm').format(date);
  }
}