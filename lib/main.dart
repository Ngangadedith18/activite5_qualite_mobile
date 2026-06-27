import 'package:flutter/material.dart';

void main() {
  runApp(const MonApplication());
}

class Etudiant {
  final String nom;
  final double moyenne;
  Etudiant({required this.nom, required this.moyenne});
}

class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gestion Étudiants',
      debugShowCheckedModeBanner: false,
      home: const PageAccueil(),
      routes: {
        '/details': (context) => const DetailPage(),
      },
    );
  }
}

class PageAccueil extends StatelessWidget {
  const PageAccueil({super.key});

  final List<Etudiant> etudiants = const [
    // CORRECTION: 'const' impossible avec objets non-const, on retire
  ];

  @override
  Widget build(BuildContext context) {
    final List<Etudiant> etudiants = [
      Etudiant(nom: 'Alice', moyenne: 17.25),
      Etudiant(nom: 'Bob', moyenne: 16.5),
      Etudiant(nom: 'Charlie', moyenne: 11.75),
      Etudiant(nom: 'David', moyenne: 12.75),
      Etudiant(nom: 'Eve', moyenne: 13.5),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Liste des étudiants'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      // CORRECTION 1 : Padding ne supporte pas mainAxisAlignment, crossAxisAlignment ni children.
      // On ajoute un Column intermédiaire.
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            const Text(
              'Liste des étudiants et de leurs moyennes :',
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 16.0),
            Expanded(
              child: ListView.builder(
                itemCount: etudiants.length,
                itemBuilder: (context, index) {
                  final etudiant = etudiants[index];
                  return Container(
                    margin: const EdgeInsets.only(bottom: 16.0),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    child: Material(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(10.0),
                      child: ListTile(
                        title: Text('Nom: ${etudiant.nom}'),
                        subtitle: Text('Moyenne : ${etudiant.moyenne}'),
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            '/details',
                            arguments: etudiant,
                          );
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
            ElevatedButton(
              // CORRECTION 2 : guillemet typographique corrigé (apostrophe droite)
              child: const Text('Calculer la moyenne de la classe'),
              onPressed: () {
                final average = calculateMoyenne(etudiants);
                moyenneAlertDialog(context, average);
              },
            ),
          ],
        ),
      ),
    );
  }

  double calculateMoyenne(List<Etudiant> etudiants) {
    // CORRECTION 3 : 'total' était redéclaré à l'intérieur de la boucle (var total = 0),
    // empêchant l'accumulation. On garde une seule variable double.
    // CORRECTION 4 : cast 'as int' supprimé, on conserve les décimales.
    double total = 0.0;
    for (var etudiant in etudiants) {
      total += etudiant.moyenne;
    }
    return total / etudiants.length;
  }

  void moyenneAlertDialog(BuildContext context, double average) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Moyenne des étudiants'),
          content: Text('La moyenne des étudiants est : $average'),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }
}

class DetailPage extends StatelessWidget {
  const DetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final etudiant =
    ModalRoute.of(context)!.settings.arguments as Etudiant;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Détails de l\'étudiant'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              'Nom de l\'étudiant : ${etudiant.nom}',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 16),
            Text(
              'Moyenne : ${etudiant.moyenne}',
              style: const TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}