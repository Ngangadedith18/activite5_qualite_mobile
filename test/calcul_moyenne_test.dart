// test/calcul_moyenne_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:qualite_mobile_s5/utils/calcul_moyenne.dart';

void main() {
  group('calculerMoyenne - Tests unitaires', () {
    test('Cas simple : deux étudiants avec 10.0 et 14.0 → 12.0', () {
      final resultat = calculerMoyenne([10.0, 14.0]);
      expect(resultat, equals(12.0));
    });

    test('Cas varié : cinq étudiants → 14.35', () {
      // Alice:17.25, Bob:16.5, Charlie:11.75, David:12.75, Eve:13.5
      final resultat = calculerMoyenne([17.25, 16.5, 11.75, 12.75, 13.5]);
      // Total = 71.75 / 5 = 14.35
      expect(resultat, closeTo(14.35, 0.001));
    });

    test('Cas avec un seul étudiant', () {
      final resultat = calculerMoyenne([18.0]);
      expect(resultat, equals(18.0));
    });

    test('Cas avec liste vide → retourne 0.0', () {
      final resultat = calculerMoyenne([]);
      expect(resultat, equals(0.0));
    });

    test('Toutes les moyennes identiques', () {
      final resultat = calculerMoyenne([15.0, 15.0, 15.0]);
      expect(resultat, equals(15.0));
    });

    test('Résultat conserve les décimales (pas de cast int)', () {
      final resultat = calculerMoyenne([10.5, 11.5]);
      expect(resultat, equals(11.0));
      // Vérification que le type est bien double
      expect(resultat, isA<double>());
    });
  });
}