// lib/utils/calcul_moyenne.dart
// Fonction extraite pour faciliter les tests unitaires

double calculerMoyenne(List<double> moyennes) {
  if (moyennes.isEmpty) return 0.0;
  double total = 0.0;
  for (var m in moyennes) {
    total += m;
  }
  return total / moyennes.length;
}