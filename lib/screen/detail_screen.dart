import 'package:flutter/material.dart';
import '../models/place_marche.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as Map;
    PlaceMarche place = args['place'];
    List<PlaceMarche> places = args['places'];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF3D5A3E),
        title: Text('Détail place', style: TextStyle(color: Colors.white)),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  place.numero,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF3D5A3E),
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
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
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            // Infos
            _buildLigne('Commerçant', place.commercant),
            _buildLigne('Activité', place.activite.name),
            _buildLigne('Loyer mensuel', '${place.loyerMensuel} FCFA'),
            SizedBox(height: 20),
            // Switch paiement
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('À jour de paiement', style: TextStyle(fontSize: 16)),
                Switch(
                  value: place.aJourDePaiement,
                  activeColor: Color(0xFF3D5A3E),
                  onChanged: (value) {
                    setState(() {
                      place.aJourDePaiement = value;
                    });
                  },
                ),
              ],
            ),
            Divider(),
            SizedBox(height: 20),
            // Boutons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFFF2ECD8),
                    ),
                    onPressed: () async {
                      await Navigator.pushNamed(
                        context,
                        '/formulaire',
                        arguments: {'place': place, 'places': places},
                      );
                      setState(() {});
                    },
                    child: Text(
                      'Modifier',
                      style: TextStyle(color: Color(0xFF3D5A3E)),
                    ),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFFFFEBEE),
                    ),
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: Text('Confirmer la suppression'),
                          content: Text(
                            'Voulez-vous supprimer la place ${place.numero} ?',
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: Text('Annuler'),
                            ),
                            TextButton(
                              onPressed: () {
                                places.remove(place);
                                Navigator.pop(context); // ferme le dialogue
                                Navigator.pop(context); // retourne à la liste
                                Navigator.pop(context); // retourne au dashboard
                              },
                              child: Text(
                                'Supprimer',
                                style: TextStyle(color: Colors.red),
                              ),
                            ),
                          ],
                        ),
                      );
                    },

                    child: Text(
                      'Supprimer',
                      style: TextStyle(color: Color(0xFFC62828)),
                    ),
                  ),
                ),
              ],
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
