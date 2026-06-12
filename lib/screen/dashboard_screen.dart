import 'package:flutter/material.dart';
import '../models/place_marche.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});
  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {

  List<PlaceMarche> places = [
    PlaceMarche(
      numero: 'A12',
      commercant: 'Mamadou Diallo',
      activite: Activite.legumes,
      loyerMensuel: 15000,
      aJourDePaiement: true,
    ),
    PlaceMarche(
      numero: 'B5',
      commercant: 'Fatou Seck',
      activite: Activite.vetements,
      loyerMensuel: 20000,
      aJourDePaiement: false,
    ),
    PlaceMarche(
      numero: 'C3',
      commercant: 'Ibou Ndiaye',
      activite: Activite.chaussures,
      loyerMensuel: 18000,
      aJourDePaiement: true,
    ),
  ];

  bool _afficherSeulementImpayes = false; 

  @override
  Widget build(BuildContext context) {
    // Calcul du total des loyers de toutes les places
    int totalLoyers = places.fold(0, (total, p) => total + p.loyerMensuel);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Color(0xFF3D5A3E),
        title: Text('🏪 SmartMarché', style: TextStyle(color: Colors.white)),
        actions: [
          IconButton(
            icon: Icon(
              _afficherSeulementImpayes
                  ? Icons.filter_alt
                  : Icons.filter_alt_outlined,
              color: Colors.white,
            ),
            onPressed: () {
              setState(() {
                _afficherSeulementImpayes = !_afficherSeulementImpayes;
              });
            },
          ),
          IconButton(
            icon: Icon(Icons.info_outline, color: Colors.white),
            onPressed: () {
              Navigator.pushNamed(context, '/apropos');
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Barre du total
          Container(
            width: double.infinity,
            margin: EdgeInsets.all(12),
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Color(0xFFF2ECD8),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('${places.length} places occupées',
                    style: TextStyle(color: Color(0xFF3D5A3E), fontWeight: FontWeight.bold)), // ← couleur corrigée
                Text('$totalLoyers FCFA/mois',
                    style: TextStyle(color: Color(0xFF3D5A3E), fontWeight: FontWeight.bold)),
              ],
            ),
          ),

          Expanded(
            child: ListView(
              padding: EdgeInsets.all(12),
              children: [
                _buildCategorie('Légumes',    Activite.legumes,    Color(0xFF3D5A3E), 'assets/images/legumes.png'),
                _buildCategorie('Vêtements',  Activite.vetements,  Color(0xFFC9A96E), 'assets/images/vetements.png'),
                _buildCategorie('Chaussures', Activite.chaussures, Color(0xFF8B6914), 'assets/images/chaussures.png'),
                _buildCategorie('Viande',     Activite.viande,     Color(0xFFB85C38), 'assets/images/viandes.png'),
                _buildCategorie('Poisson',    Activite.poisson,    Color(0xFF2E6B8A), 'assets/images/poissons.png'),
                _buildCategorie('Autre',      Activite.autre,      Color(0xFF6B6B6B), 'assets/images/autre.png'),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Color(0xFF3D5A3E),
        child: Icon(Icons.add, color: Colors.white),
        onPressed: () async {
          final nouvellPlace = await Navigator.pushNamed(
            context,
            '/formulaire'
          );

          if (nouvellPlace != null) {
            setState(() {
              places.add(nouvellPlace as PlaceMarche);
            });
          }
        },
      ),
    );
  }

  // Widget catégorie
  Widget _buildCategorie(String nom, Activite activite, Color couleur, String image) {
    List<PlaceMarche> placesCategorie = places.where((p) => p.activite == activite).toList();

    if (_afficherSeulementImpayes) {
      placesCategorie = placesCategorie.where((p) => !p.aJourDePaiement).toList();
    }

    int totalCategorie = placesCategorie.fold(0, (sum, p) => sum + p.loyerMensuel);

    return GestureDetector(
      onTap: () async {
        await Navigator.pushNamed(context, '/liste', arguments: {
          'nom': nom,
          'places': placesCategorie,
          'toutesLesPlaces': places,
        });
        setState(() {});
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 10),
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: Border.all(color: Color(0xFFE8E0CC)),
          borderRadius: BorderRadius.circular(10),
          color: Colors.white,
        ),
        child: Row(
          children: [
            Container(
              width: 45,
              height: 45,
              decoration: BoxDecoration(
                color: couleur.withOpacity(0.15),
                borderRadius: BorderRadius.circular(10),
              ),
              padding: EdgeInsets.all(6),
              child: Image.asset(image, fit: BoxFit.contain),
            ),
            SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(nom, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                Text('${placesCategorie.length} places · $totalCategorie FCFA',
                    style: TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
            Spacer(),
            Icon(Icons.chevron_right, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}