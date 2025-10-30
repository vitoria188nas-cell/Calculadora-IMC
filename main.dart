import 'package:flutter/material.dart';

void main() {
runApp(IMCApp());
}

class IMCApp extends StatelessWidget {
@override
Widget build(BuildContext context) {
return MaterialApp(
debugShowCheckedModeBanner: false,
title: 'Calculadora de IMC',
theme: ThemeData(
primarySwatch: Colors.red, // Base para tons de bordô
),
home: IMCScreen(),
);
}
}

class IMCScreen extends StatefulWidget {
@override
_IMCScreenState createState() => _IMCScreenState();
}

class _IMCScreenState extends State<IMCScreen> {
final TextEditingController pesoController = TextEditingController();
final TextEditingController alturaController = TextEditingController();
String resultado = '';

void calcularIMC() {
double peso = double.tryParse(pesoController.text) ?? 0;
double altura = double.tryParse(alturaController.text) ?? 0;

if (peso <= 0 || altura <= 0) {
setState(() {
resultado = 'Informe valores válidos!';
});
return;
}

double imc = peso / (altura * altura);

String classificacao;

if (imc < 18.5) {
classificacao = 'Abaixo do peso';
} else if (imc < 25) {
classificacao = 'Peso normal';
} else if (imc < 30) {
classificacao = 'Sobrepeso';
} else {
classificacao = 'Obesidade';
}

setState(() {
resultado = 'IMC: ${imc.toStringAsFixed(2)}\n$classificacao';
});
}

@override
Widget build(BuildContext context) {
return Scaffold(
backgroundColor: Color(0xFFFAEAEA), // Fundo bem clarinho, neutro
appBar: AppBar(
title: Text(
'Calculadora de IMC',
style: TextStyle(
color: Colors.black,
fontWeight: FontWeight.bold,
),
),
backgroundColor: Color(0xFF800000), // Bordô escuro
centerTitle: true,
),
body: Padding(
padding: const EdgeInsets.all(20.0),
child: Column(
mainAxisAlignment: MainAxisAlignment.start,
children: [
// Campo de peso
TextField(
controller: pesoController,
keyboardType: TextInputType.number,
decoration: InputDecoration(
labelText: 'Peso (kg)',
labelStyle: TextStyle(
color: Colors.black,
fontWeight: FontWeight.bold,
),
enabledBorder: OutlineInputBorder(
borderSide: BorderSide(color: Color(0xFFAA0000), width: 2),
borderRadius: BorderRadius.circular(15),
),
focusedBorder: OutlineInputBorder(
borderSide: BorderSide(color: Color(0xFF800000), width: 3),
borderRadius: BorderRadius.circular(15),
),
fillColor: Color(0xFFF5D6D6),
filled: true,
),
),
SizedBox(height: 20),

// Campo de altura
TextField(
controller: alturaController,
keyboardType: TextInputType.number,
decoration: InputDecoration(
labelText: 'Altura (m)',
labelStyle: TextStyle(
color: Colors.black,
fontWeight: FontWeight.bold,
),
enabledBorder: OutlineInputBorder(
borderSide: BorderSide(color: Color(0xFFAA0000), width: 2),
borderRadius: BorderRadius.circular(15),
),
focusedBorder: OutlineInputBorder(
borderSide: BorderSide(color: Color(0xFF800000), width: 3),
borderRadius: BorderRadius.circular(15),
),
fillColor: Color(0xFFF5D6D6),
filled: true,
),
),
SizedBox(height: 30),

// Botão de calcular
ElevatedButton(
onPressed: calcularIMC,
style: ElevatedButton.styleFrom(
backgroundColor: Color(0xFFAA0000),
padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
shape: RoundedRectangleBorder(
borderRadius: BorderRadius.circular(20),
side: BorderSide(color: Color(0xFF800000), width: 2),
),
),
child: Text(
'Calcular IMC',
style: TextStyle(
color: Colors.black,
fontWeight: FontWeight.bold,
fontSize: 18,
),
),
),
SizedBox(height: 30),

// Resultado
Container(
padding: EdgeInsets.all(20),
decoration: BoxDecoration(
color: Color(0xFFF5D6D6),
borderRadius: BorderRadius.circular(20),
border: Border.all(color: Color(0xFFAA0000), width: 2),
),
child: Text(
resultado,
textAlign: TextAlign.center,
style: TextStyle(
color: Colors.black,
fontWeight: FontWeight.bold,
fontSize: 20,
),
),
),
],
),
),
);
}
}
