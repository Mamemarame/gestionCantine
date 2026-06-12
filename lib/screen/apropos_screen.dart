import 'package:flutter/material.dart';

class AproposScreen extends StatelessWidget {
  const AproposScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF3D5A3E),
        title: Text('À propos', style: TextStyle(color: Colors.white)),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: Text('🏪', style: TextStyle(fontSize: 80))),
            SizedBox(height: 20),

            _buildLigne('👤 Auteur', 'Mame Marame Ndiour'),
            _buildLigne('🏫 École', 'ESMT Dakar'),
            _buildLigne('📚 Module', 'Développement Multiplateforme'),
            _buildLigne('📅 Date de collecte', '09 Juin 2026'),
            _buildLigne('📍 Source des données', 'Marché Sandaga, Dakar'),
            _buildLigne('🎯 ODD', 'ODD 11 — Villes durables'),

            SizedBox(height: 20),
            Divider(),
            SizedBox(height: 10),

            Text(
              'Les données sont basées sur mes observations '
              'personnelles du marché Sandaga, que je fréquente '
              'régulièrement, complétées par une recherche '
              'documentaire sur son organisation générale.',
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLigne(String label, String valeur) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: Colors.grey)),
          Text(valeur, style: TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
