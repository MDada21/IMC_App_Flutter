import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const IMCPage(),
    );
  }
}

class IMCPage extends StatefulWidget {
  const IMCPage({super.key});

  @override
  State<IMCPage> createState() => _IMCPageState();
}

class _IMCPageState extends State<IMCPage> {
  final poids = TextEditingController();
  final taille = TextEditingController();

  String result = "";
  String image = "";

  void calcul() {
    if (poids.text.isEmpty || taille.text.isEmpty) {
      setState(() => result = "Remplir tous les champs");
      return;
    }

    double p = double.parse(poids.text);
    double t = double.parse(taille.text);

    double imc = p / (t * t);

    String cat;

    if (imc < 18.5) {
      cat = "Maigreur";
      image = "assets/images/maigre.png";
    } else if (imc < 25) {
      cat = "Normal";
      image = "assets/images/normal.png";
    } else if (imc < 30) {
      cat = "Surpoids";
      image = "assets/images/surpoids.png";
    } else if (imc < 35) {
      cat = "Obèse";
      image = "assets/images/obese.png";
    } else {
      cat = "Obésité sévère";
      image = "assets/images/t_obese.png";
    }

    setState(() {
      result = "IMC = ${imc.toStringAsFixed(2)}\n$cat";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("IMC App")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(controller: poids, decoration: const InputDecoration(labelText: "Poids")),
            TextField(controller: taille, decoration: const InputDecoration(labelText: "Taille")),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: calcul, child: const Text("Calculer")),
            const SizedBox(height: 20),
            Text(result, style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 20),
            image.isNotEmpty ? Image.asset(image, height:150) : Container()
          ],
        ),
      ),
    );
  }
}
