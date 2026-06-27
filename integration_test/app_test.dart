// integration_test/app_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:qualite_mobile_s5/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Tests d\'intégration - Scénario complet', () {
    testWidgets(
        'Scénario 1 : Navigation vers la page de détails d\'un étudiant',
            (tester) async {
          // ÉTAPE 1 : Lancer l'application
          app.main();
          await tester.pumpAndSettle();

          // ÉTAPE 2 : Vérifier que la page d'accueil est affichée
          expect(find.text('Liste des étudiants'), findsOneWidget);
          expect(find.text('Nom: Alice'), findsOneWidget);

          // ÉTAPE 3 : Taper sur l'étudiant Alice
          await tester.tap(find.text('Nom: Alice'));
          await tester.pumpAndSettle();

          // ÉTAPE 4 : Vérifier que la page de détails s'ouvre
          expect(find.text('Détails de l\'étudiant'), findsOneWidget);
          expect(find.text('Nom de l\'étudiant : Alice'), findsOneWidget);
          expect(find.text('Moyenne : 17.25'), findsOneWidget);
        });

    testWidgets('Scénario 2 : Retour à la page principale depuis les détails',
            (tester) async {
          // ÉTAPE 1 : Lancer l'application
          app.main();
          await tester.pumpAndSettle();

          // ÉTAPE 2 : Naviguer vers les détails de Bob
          await tester.tap(find.text('Nom: Bob'));
          await tester.pumpAndSettle();

          // ÉTAPE 3 : Vérifier les données de Bob
          expect(find.text('Nom de l\'étudiant : Bob'), findsOneWidget);
          expect(find.text('Moyenne : 16.5'), findsOneWidget);

          // ÉTAPE 4 : Revenir en arrière
          await tester.pageBack();
          await tester.pumpAndSettle();

          // ÉTAPE 5 : Vérifier que la page principale est de retour
          expect(find.text('Liste des étudiants'), findsOneWidget);
          expect(find.text('Calculer la moyenne de la classe'), findsOneWidget);
        });

    testWidgets(
        'Scénario 3 : Calcul de la moyenne de la classe depuis la page principale',
            (tester) async {
          // ÉTAPE 1 : Lancer l'application
          app.main();
          await tester.pumpAndSettle();

          // ÉTAPE 2 : Appuyer sur le bouton de calcul
          await tester.tap(find.text('Calculer la moyenne de la classe'));
          await tester.pumpAndSettle();

          // ÉTAPE 3 : Vérifier l'affichage du dialog avec la bonne moyenne
          expect(find.byType(AlertDialog), findsOneWidget);
          expect(find.textContaining('14.35'), findsOneWidget);

          // ÉTAPE 4 : Fermer le dialog
          await tester.tap(find.text('OK'));
          await tester.pumpAndSettle();

          // ÉTAPE 5 : Vérifier que le dialog est fermé et qu'on est encore sur la page principale
          expect(find.byType(AlertDialog), findsNothing);
          expect(find.text('Liste des étudiants'), findsOneWidget);
        });
  });
}