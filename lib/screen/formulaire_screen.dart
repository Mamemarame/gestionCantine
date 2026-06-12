import 'package:flutter/material.dart';
import '../models/place_marche.dart';

class FormulaireScreen extends StatefulWidget {
  const FormulaireScreen({super.key});

  @override
  State<FormulaireScreen> createState() => _FormulaireScreenState();
}

class _FormulaireScreenState extends State<FormulaireScreen> {
  // Contrôleurs pour récupérer le texte des champs
  final _numeroController = TextEditingController();
  final _commercantController = TextEditingController();
  final _loyerController = TextEditingController();

  // Valeurs sélectionnées
  Activite _activiteSelectionnee = Activite.legumes;
  bool _aJourDePaiement = false;

  // Clé du formulaire pour la validation
  final _formKey = GlobalKey<FormState>();
  PlaceMarche? _placeAModifier;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final args = ModalRoute.of(context)?.settings.arguments as Map?;
      if (args != null && args['place'] != null) {
        final place = args['place'] as PlaceMarche;
        setState(() {
          _placeAModifier = place;
          _numeroController.text = place.numero;
          _commercantController.text = place.commercant;
          _loyerController.text = place.loyerMensuel.toString();
          _activiteSelectionnee = place.activite;
          _aJourDePaiement = place.aJourDePaiement;
        });
      }
    });
  }

  @override
  void dispose() {
    _numeroController.dispose();
    _commercantController.dispose();
    _loyerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF3D5A3E),
        title: Text(
          _placeAModifier == null ? 'Ajouter une place' : 'Modifier la place',
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: EdgeInsets.all(16),
          children: [
            // Numéro
            TextFormField(
              controller: _numeroController,
              decoration: InputDecoration(
                labelText: 'Numéro de place',
                hintText: 'ex: A12',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Le numéro est obligatoire !';
                }
                return null;
              },
            ),
            SizedBox(height: 16),

            // Commerçant
            TextFormField(
              controller: _commercantController,
              decoration: InputDecoration(
                labelText: 'Nom du commerçant',
                hintText: 'ex: Mamadou Diallo',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Le nom est obligatoire !';
                }
                return null;
              },
            ),
            SizedBox(height: 16),

            // Activité
            DropdownButtonFormField<Activite>(
              value: _activiteSelectionnee,
              decoration: InputDecoration(
                labelText: 'Activité',
                border: OutlineInputBorder(),
              ),
              items: [
                DropdownMenuItem(
                  value: Activite.legumes,
                  child: Text('🥬 Légumes'),
                ),
                DropdownMenuItem(
                  value: Activite.vetements,
                  child: Text('👗 Vêtements'),
                ),
                DropdownMenuItem(
                  value: Activite.chaussures,
                  child: Text('👟 Chaussures'),
                ),
                DropdownMenuItem(
                  value: Activite.viande,
                  child: Text('🍖 Viande'),
                ),
                DropdownMenuItem(
                  value: Activite.poisson,
                  child: Text('🐟 Poisson'),
                ),
                DropdownMenuItem(
                  value: Activite.autre,
                  child: Text('📦 Autre'),
                ),
              ],
              onChanged: (value) {
                setState(() {
                  _activiteSelectionnee = value!;
                });
              },
            ),
            SizedBox(height: 16),

            // Loyer
            TextFormField(
              controller: _loyerController,
              decoration: InputDecoration(
                labelText: 'Loyer mensuel (FCFA)',
                hintText: 'ex: 15000',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Le loyer est obligatoire !';
                }
                if (int.tryParse(value) == null) {
                  return 'Le loyer doit être un nombre !';
                }
                return null;
              },
            ),
            SizedBox(height: 16),

            // À jour de paiement
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('À jour de paiement', style: TextStyle(fontSize: 16)),
                Switch(
                  value: _aJourDePaiement,
                  activeColor: Color(0xFF3D5A3E),
                  onChanged: (value) {
                    setState(() {
                      _aJourDePaiement = value;
                    });
                  },
                ),
              ],
            ),
            SizedBox(height: 24),

            // Bouton enregistrer
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF3D5A3E),
                padding: EdgeInsets.symmetric(vertical: 16),
              ),
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  if (_placeAModifier != null) {
                    _placeAModifier!.numero = _numeroController.text;
                    _placeAModifier!.commercant = _commercantController.text;
                    _placeAModifier!.activite = _activiteSelectionnee;
                    _placeAModifier!.loyerMensuel = int.parse(
                      _loyerController.text,
                    );
                    _placeAModifier!.aJourDePaiement = _aJourDePaiement;
                    Navigator.pop(context, _placeAModifier);
                  } else {
                    PlaceMarche nouvellPlace = PlaceMarche(
                      numero: _numeroController.text,
                      commercant: _commercantController.text,
                      activite: _activiteSelectionnee,
                      loyerMensuel: int.parse(_loyerController.text),
                      aJourDePaiement: _aJourDePaiement,
                    );
                    Navigator.pop(context, nouvellPlace);
                  }
                }
              },
              child: Text(
                'Enregistrer',
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
