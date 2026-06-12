import 'package:flutter/material.dart';
import '../models/place_marche.dart';

class ListeScreen extends StatelessWidget {
  const ListeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as Map;
    final String nom = args['nom'];
    final List<PlaceMarche> places = args['places'];
    final List<PlaceMarche> toutesLesPlaces = args['toutesLesPlaces'];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF3D5A3E),
        title: Text(nom, style: TextStyle(color: Colors.white)),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: places.isEmpty
          ? Center(child: Text('Aucune place dans cette catégorie'))
          : ListView.builder(
              padding: EdgeInsets.all(12),
              itemCount: places.length,
              itemBuilder: (context, index) {
                final place = places[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      '/detail',
                      arguments: {'place': place, 'places': toutesLesPlaces},
                    );
                  },
                  child: Container(
                    margin: EdgeInsets.only(bottom: 10),
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade200),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              place.numero,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            Text(
                              place.commercant,
                              style: TextStyle(color: Colors.grey),
                            ),
                            Text(
                              '${place.loyerMensuel} FCFA/mois',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                        Spacer(),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: place.aJourDePaiement
                                ? Color(0xFFE8F5E9)
                                : Color(0xFFFFEBEE),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            place.aJourDePaiement ? 'À jour' : 'En retard',
                            style: TextStyle(
                              color: place.aJourDePaiement
                                  ? Color(0xFF2E7D32)
                                  : Color(0xFFC62828),
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
