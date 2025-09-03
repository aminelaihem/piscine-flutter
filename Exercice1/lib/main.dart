import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // toujours désactiver la bannière debug
      title: 'Types de boutons',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white70, // fond clair pour rester fidèle au design
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      ),
      home: const ButtonsDemoPage(),
    );
  }
}

class ButtonsDemoPage extends StatefulWidget {
  const ButtonsDemoPage({super.key});

  @override
  State<ButtonsDemoPage> createState() => _ButtonsDemoPageState();
}

class _ButtonsDemoPageState extends State<ButtonsDemoPage> {
  String? _selected; // valeur choisie dans le Dropdown

  // fonction pour afficher un SnackBar
  void _showSnack(String label) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar() // on ferme d'abord le précédent SnackBar
      ..showSnackBar(
        SnackBar(
          content: Text('Vous avez cliqué sur: $label'),
          duration: const Duration(seconds: 2), // court pour pas gêner
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    // pour éviter de répéter SizedBox(height)
    final spacer = SizedBox(height: 14);

    return Scaffold(
      appBar: AppBar(
        centerTitle: true, // centrer le titre (plus joli ici)
        elevation: 0.5, // légère ombre discrète
        title: const Text('Types de boutons en Flutter'),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            // bonne pratique : scroll en cas d’écran petit
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // ElevatedButton (style pilule)
                ElevatedButton(
                  onPressed: () => _showSnack('Elevated Button'),
                  style: ElevatedButton.styleFrom(
                    elevation: 2, // petite ombre pour relief
                    backgroundColor: const Color(0xFFEFF1FF), // couleur claire
                    foregroundColor: Colors.indigo, // couleur du texte
                    padding:
                    const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
                    shape: const StadiumBorder(), // arrondi type pilule
                  ),
                  child: const Text('Elevated Button'),
                ),
                spacer,

                // TextButton (simple lien)
                TextButton(
                  onPressed: () => _showSnack('Text Button'),
                  child: const Text('Text Button'),
                ),
                spacer,

                // OutlinedButton (contour + pilule)
                OutlinedButton(
                  onPressed: () => _showSnack('Outlined Button'),
                  style: OutlinedButton.styleFrom(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
                    shape: const StadiumBorder(),
                  ),
                  child: const Text('Outlined Button'),
                ),
                const SizedBox(height: 22),

                // Icône cœur (juste déco)
                const Icon(Icons.favorite, color: Colors.red, size: 48),

                const SizedBox(height: 12),

                // petit bouton carré arrondi avec un +
                _PurpleSquarePlus(
                  onTap: () => _showSnack('Bouton +'),
                ),

                const SizedBox(height: 18),

                // DropdownButton (sélecteur d’options)
                DropdownButton<String>(
                  value: _selected,
                  hint: const Text('Select an option'), // texte par défaut
                  underline: const SizedBox.shrink(), // enlever le trait moche
                  items: const [
                    DropdownMenuItem(value: 'Option 1', child: Text('Option 1')),
                    DropdownMenuItem(value: 'Option 2', child: Text('Option 2')),
                    DropdownMenuItem(value: 'Option 3', child: Text('Option 3')),
                  ],
                  onChanged: (v) {
                    setState(() => _selected = v); // on met à jour l’état
                    _showSnack('Dropdown: $v');
                  },
                ),

                const SizedBox(height: 22),

                // CupertinoButton (style iOS rempli)
                SizedBox(
                  width: 260, // largeur fixe comme sur la maquette
                  child: CupertinoButton.filled(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    onPressed: () => _showSnack('Cupertino Button'),
                    child: const Text('Cupertino Button'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// petit bouton carré/lilas avec + et une ombre douce
class _PurpleSquarePlus extends StatelessWidget {
  const _PurpleSquarePlus({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFFEDE7F6), // fond violet clair
      borderRadius: BorderRadius.circular(16), // arrondi des coins
      elevation: 8, // ombre visible
      shadowColor: const Color(0xFF7E57C2).withOpacity(0.35), // ombre douce
      child: InkWell(
        borderRadius: BorderRadius.circular(16), // effet ripple arrondi
        onTap: onTap,
        child: const SizedBox(
          width: 56,
          height: 56,
          child: Icon(Icons.add, size: 24, color: Color(0xFF6A1B9A)),
        ),
      ),
    );
  }
}
