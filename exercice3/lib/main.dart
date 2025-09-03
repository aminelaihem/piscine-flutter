import 'package:flutter/material.dart';

// enum propre pour les 4 opérations
enum Op { add, sub, mul, div }

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Calculatrice',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.blue,   // bandeau bleu comme sur ta capture
          foregroundColor: Colors.white,  // texte en blanc
        ),
      ),
      home: const CalculatricePage(),
    );
  }
}

class CalculatricePage extends StatefulWidget {
  const CalculatricePage({super.key});

  @override
  State<CalculatricePage> createState() => _CalculatricePageState();
}

class _CalculatricePageState extends State<CalculatricePage> {
  final _c1 = TextEditingController();
  final _c2 = TextEditingController();
  Op _op = Op.add;              // radio sélectionnée (par défaut Addition)
  String _result = '';          // texte "Résultat : ..."

  // parse tranquille (évite les crash si l'user tape n'importe quoi)
  double? _parse(String v) => double.tryParse(v.trim());

  // petit helper pour un affichage propre (pas de .0 si entier)
  String _fmt(double x) =>
      (x == x.roundToDouble()) ? x.toInt().toString() : x.toStringAsFixed(2);

  void _compute() {
    final a = _parse(_c1.text);
    final b = _parse(_c2.text);

    if (a == null || b == null) {
      setState(() => _result = 'Entrée invalide');
      return;
    }
    if (_op == Op.div && b == 0) {
      setState(() => _result = 'Division par zéro impossible');
      return;
    }

    final res = switch (_op) {
      Op.add => a + b,
      Op.sub => a - b,
      Op.mul => a * b,
      Op.div => a / b,
    };

    setState(() => _result = _fmt(res));
    FocusScope.of(context).unfocus(); // on ferme le clavier pour bien voir le résultat
  }

  @override
  void dispose() {
    _c1.dispose();
    _c2.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // style du bouton "Calculer" (bleu, centré)
    final btnStyle = FilledButton.styleFrom(
      backgroundColor: Colors.blue,
      foregroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
      elevation: 0,
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Calculatrice')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // TextField 1
            TextField(
              controller: _c1,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                hintText: '1',
                border: UnderlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),

            // TextField 2
            TextField(
              controller: _c2,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                hintText: '2',
                border: UnderlineInputBorder(),
              ),
            ),

            const SizedBox(height: 12),
            const SizedBox(height: 8),

            // Radios à l’horizontale — texte PUIS rond
            Wrap(
              spacing: 16,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                _radioLabel('Addition', Op.add),
                _radioLabel('Soustraction', Op.sub),
                _radioLabel('Multiplication', Op.mul),
                _radioLabel('division', Op.div), // minuscule pour coller à l’image
              ],
            ),

            const SizedBox(height: 20),

            // Bouton Calculer centré
            Center(
              child: FilledButton(
                style: btnStyle,
                onPressed: _compute,
                child: const Text(
                  'Calculer',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Résultat sous le bouton
            if (_result.isNotEmpty)
              Center(
                child: Text(
                  'Résultat : $_result',
                  style: theme.textTheme.titleMedium,
                ),
              ),
          ],
        ),
      ),
    );
  }

  // petit widget : "label + radio" (ordre = label puis rond)
  Widget _radioLabel(String label, Op value) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(label),
        const SizedBox(width: 6),
        Radio<Op>(
          value: value,
          groupValue: _op,
          onChanged: (v) => setState(() => _op = v ?? _op),
          visualDensity: VisualDensity.compact, // rond un peu plus compact
        ),
      ],
    );
  }
}
