import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculator IMC',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: const ImcScreen(),
    );
  }
}

class ImcScreen extends StatefulWidget {
  const ImcScreen({super.key});

  @override
  State<ImcScreen> createState() => _ImcScreenState();
}

class _ImcScreenState extends State<ImcScreen> {
  final TextEditingController _greutateController = TextEditingController();
  final TextEditingController _inaltimeController = TextEditingController();

  String _rezultat = '';

  @override
  void dispose() {
    _greutateController.dispose();
    _inaltimeController.dispose();
    super.dispose();
  }

  void _calculeazaImc() {
    final double? greutate = double.tryParse(_greutateController.text);
    final double? inaltimeCm = double.tryParse(_inaltimeController.text);

    if (greutate == null || inaltimeCm == null || greutate <= 0 || inaltimeCm <= 0) {
      setState(() {
        _rezultat = 'Introduceți valori numerice valide.';
      });
      return;
    }

    final double inaltimeM = inaltimeCm / 100;
    final double imc = greutate / (inaltimeM * inaltimeM);

    String categorie;
    if (imc < 18.5) {
      categorie = 'Subponderal';
    } else if (imc < 25) {
      categorie = 'Normal';
    } else if (imc < 30) {
      categorie = 'Supraponderal';
    } else {
      categorie = 'Obezitate';
    }

    setState(() {
      _rezultat = 'IMC: ${imc.toStringAsFixed(2)}\nCategorie: $categorie';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Calculator IMC')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _greutateController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Greutate (kg)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _inaltimeController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Înălțime (cm)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _calculeazaImc,
              child: const Text('Calculează IMC'),
            ),
            const SizedBox(height: 24),
            Text(
              _rezultat,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}