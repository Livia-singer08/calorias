class Caminhada {
  String partida;
  String chegada;
  double distanciaEmKm;
  double pesoAtualKg;

  Caminhada({
    required this.partida,
    required this.chegada,
    required this.distanciaEmKm,
    required this.pesoAtualKg,
  });

  double get calorias {
    return 0.7 * pesoAtualKg * distanciaEmKm;
  }
}