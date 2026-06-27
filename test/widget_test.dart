// test/widget_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qualite_mobile_s5/main.dart';

void main() {
  group('Tests de widgets - PageAccueil', () {
    testWidgets('Affiche le titre "Liste des étudiants"', (tester) async {
      await tester.pumpWidget(const MonApplication());
      expect(find.text('Liste des étudiants'), findsOneWidget);
    });

    testWidgets('Affiche le texte d\'introduction', (tester) async {
      await tester.pumpWidget(const MonApplication());
      expect(
        find.text('Liste des étudiants et de leurs moyennes :'),
        findsOneWidget,
      );
    });

    testWidgets('Liste des 5 étudiants est affichée', (tester) async {
      await tester.pumpWidget(const MonApplication());
      await tester.pump();

      expect(find.text('Nom: Alice'), findsOneWidget);
      expect(find.text('Nom: Bob'), findsOneWidget);
      expect(find.text('Nom: Charlie'), findsOneWidget);
      expect(find.text('Nom: David'), findsOneWidget);
      expect(find.text('Nom: Eve'), findsOneWidget);
    });

    testWidgets('Les moyennes des étudiants sont affichées', (tester) async {
      await tester.pumpWidget(const MonApplication());
      await tester.pump();

      expect(find.text('Moyenne : 17.25'), findsOneWidget);
      expect(find.text('Moyenne : 16.5'), findsOneWidget);
    });

    testWidgets('Le bouton "Calculer la moyenne de la classe" est présent',
            (tester) async {
          await tester.pumpWidget(const MonApplication());
          expect(
            find.text('Calculer la moyenne de la classe'),
            findsOneWidget,
          );
        });

    testWidgets(
        'Appui sur le bouton → boîte de dialogue avec la moyenne correcte',
            (tester) async {
          await tester.pumpWidget(const MonApplication());
          await tester.pump();

          // Tap sur le bouton
          await tester.tap(find.text('Calculer la moyenne de la classe'));
          await tester.pumpAndSettle();

          // Vérifier que l'AlertDialog apparaît
          expect(find.byType(AlertDialog), findsOneWidget);
          expect(find.text('Moyenne des étudiants'), findsOneWidget);

          // Vérifier que la moyenne affichée contient la valeur attendue (14.35)
          expect(
            find.textContaining('14.35'),
            findsOneWidget,
          );
        });

    testWidgets('La boîte de dialogue se ferme au clic sur OK', (tester) async {
      await tester.pumpWidget(const MonApplication());
      await tester.pump();

      await tester.tap(find.text('Calculer la moyenne de la classe'));
      await tester.pumpAndSettle();

      expect(find.byType(AlertDialog), findsOneWidget);

      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();

      expect(find.byType(AlertDialog), findsNothing);
    });
  });
}