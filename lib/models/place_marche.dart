enum Activite { legumes, vetements, chaussures, viande, poisson, autre }

class PlaceMarche {
  String numero;
  String commercant;
  Activite activite;
  int loyerMensuel;
  bool aJourDePaiement;

  PlaceMarche({
    required this.numero,
    required this.commercant,
    required this.activite,
    required this.loyerMensuel,
    required this.aJourDePaiement,
  });
}