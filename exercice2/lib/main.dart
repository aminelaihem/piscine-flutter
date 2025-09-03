import 'package:flutter/material.dart';

/// enum au TOP-LEVEL (hors classe) -> sinon Dart râle
enum Op { add, sub, mul, div }

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // on enlève la bannière debug
      title: 'Flutter Form',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.blue,   // fond bleu derrière "Flutter Form"
          foregroundColor: Colors.white,  // texte + icônes en blanc (contraste)
          elevation: 0,                   // propre, sans grosse ombre
        ),
      ),
      // V2
      home: const MiniCalculetteInline(),
      // V1
      // home: const MiniCalculetteDialog(),
    );
  }
}

/*  ──────────────────────────────────────────────────────────────────────────
    V1 — Résultat dans une AlertDialog
──────────────────────────────────────────────────────────────────────────────

class MiniCalculetteDialog extends StatefulWidget {
  const MiniCalculetteDialog({super.key});

  @override
  State<MiniCalculetteDialog> createState() => _MiniCalculetteDialogState();
}

class _MiniCalculetteDialogState extends State<MiniCalculetteDialog> {
  // contrôleurs pour récupérer le texte des inputs
  final _c1 = TextEditingController();
  final _c2 = TextEditingController();

  // parse sécurisé -> on gère proprement les erreurs d’input
  double? _parse(String v) => double.tryParse(v.trim());

  // fonction centrale : je calcule puis j’ouvre la boîte de dialogue
  void _computeAndShow(Op op) {
    final a = _parse(_c1.text);
    final b = _parse(_c2.text);

    // validation simple
    if (a == null || b == null) {
      _showDialog('Entrée invalide', 'Merci de saisir des nombres valides.');
      return;
    }
    if (op == Op.div && b == 0) {
      _showDialog('Oups', 'Division par zéro impossible.');
      return;
    }

    double res = 0;
    switch (op) {
      case Op.add: res = a + b; break;
      case Op.sub: res = a - b; break;
      case Op.mul: res = a * b; break;
      case Op.div: res = a / b; break;
    }

    _showDialog('Résultat', _format(res));
  }

  String _format(double v) {
    if (v == v.roundToDouble()) return v.toInt().toString();
    return v.toStringAsFixed(2);
  }

  void _showDialog(String title, String message) {
    FocusScope.of(context).unfocus(); // on ferme le clavier
    showDialog<void>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK')),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _c1.dispose();
    _c2.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter Form')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ListView(
            children: [
              const Text('Nombre 1'),
              TextField(
                controller: _c1,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(hintText: 'Ex: 22'),
              ),
              const SizedBox(height: 16),
              const Text('Nombre 2'),
              TextField(
                controller: _c2,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(hintText: 'Ex: 44'),
              ),
              const SizedBox(height: 24),
              Wrap(
                spacing: 8, runSpacing: 8,
                children: [
                  FilledButton(onPressed: () => _computeAndShow(Op.add), child: const Text('Addition')),
                  OutlinedButton(onPressed: () => _computeAndShow(Op.sub), child: const Text('Soustraction')),
                  OutlinedButton(onPressed: () => _computeAndShow(Op.mul), child: const Text('Multiplication')),
                  OutlinedButton(onPressed: () => _computeAndShow(Op.div), child: const Text('Division')),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
────────────────────────────────────────────────────────────────────────────── */

/*  ──────────────────────────────────────────────────────────────────────────
    V2 — Résultat SOUS les champs (ACTIVE)
────────────────────────────────────────────────────────────────────────────── */

class MiniCalculetteInline extends StatefulWidget {
  const MiniCalculetteInline({super.key});

  @override
  State<MiniCalculetteInline> createState() => _MiniCalculetteInlineState();
}

class _MiniCalculetteInlineState extends State<MiniCalculetteInline> {
  final _c1 = TextEditingController();
  final _c2 = TextEditingController();

  String _resultText = ''; // ici on affiche le résultat

  double? _parse(String v) => double.tryParse(v.trim());

  void _compute(Op op) {
    final a = _parse(_c1.text);
    final b = _parse(_c2.text);

    if (a == null || b == null) {
      setState(() => _resultText = 'Entrée invalide');
      return;
    }
    if (op == Op.div && b == 0) {
      setState(() => _resultText = 'Division par zéro impossible');
      return;
    }

    double res = 0;
    switch (op) {
      case Op.add: res = a + b; break;
      case Op.sub: res = a - b; break;
      case Op.mul: res = a * b; break;
      case Op.div: res = a / b; break;
    }

    // format propre (ex: 66 au lieu de 66.0)
    final text = (res == res.roundToDouble())
        ? res.toInt().toString()
        : res.toStringAsFixed(2);

    setState(() => _resultText = text);
    FocusScope.of(context).unfocus(); // bonus UX : on ferme le clavier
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

    return Scaffold(
      appBar: AppBar(title: const Text('Flutter Form')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ListView(
            children: [
              const Text('Nombre 1'),
              TextField(
                controller: _c1,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(hintText: 'Ex: 22'),
              ),
              const SizedBox(height: 16),
              const Text('Nombre 2'),
              TextField(
                controller: _c2,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(hintText: 'Ex: 44'),
              ),
              const SizedBox(height: 16),

              // Résultat sous les champs (fond bleu + texte blanc)
              if (_resultText.isNotEmpty) ...[
                Text(
                  'Résultat',
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: Colors.green,
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.green, // fond vert
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    _resultText,
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: Colors.white, // texte blanc
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ],

              // Boutons d’actions : tous bleus
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  Material(
                    color: Colors.transparent,
                    child: Ink(
                      decoration: BoxDecoration(color: Colors.blue, borderRadius: BorderRadius.circular(8)),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(8),
                        onTap: () => _compute(Op.add),
                        child: const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          child: Text(
                            'Addition',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),                        ),
                      ),
                    ),
                  ),
                  Material(
                    color: Colors.transparent,
                    child: Ink(
                      decoration: BoxDecoration(color: Colors.blue, borderRadius: BorderRadius.circular(8)),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(8),
                        onTap: () => _compute(Op.sub),
                        child: const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          child: Text(
                            'Soustraction',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),                        ),
                      ),
                    ),
                  ),
                  Material(
                    color: Colors.transparent,
                    child: Ink(
                      decoration: BoxDecoration(color: Colors.blue, borderRadius: BorderRadius.circular(8)),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(8),
                        onTap: () => _compute(Op.mul),
                        child: const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          child: Text(
                            'Multiplication',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),                        ),
                      ),
                    ),
                  ),
                  Material(
                    color: Colors.transparent,
                    child: Ink(
                      decoration: BoxDecoration(color: Colors.blue, borderRadius: BorderRadius.circular(8)),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(8),
                        onTap: () => _compute(Op.div),
                        child: const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          child: Text(
                            'Division',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),                        ),
                      ),
                    ),
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
