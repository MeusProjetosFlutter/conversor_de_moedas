import 'package:flutter/material.dart';
import "package:http/http.dart" as http;
import "dart:convert";
import "package:async/async.dart";
import 'package:conversor_de_moedas/main.dart';

class ConversorDeMoeda extends StatefulWidget {
  const ConversorDeMoeda({super.key, required this.title});

  final String title;

  @override
  State<ConversorDeMoeda> createState() => _ConversorDeMoedaState();
}

class _ConversorDeMoedaState extends State<ConversorDeMoeda> {
  TextEditingController dolarController = TextEditingController();
  TextEditingController realController = TextEditingController();
  TextEditingController euroController = TextEditingController();

  void clarAll() {
    dolarController.text = "";
    euroController.text = "";
    realController.text = "";
  }

  void _realChanged(String text) {
    if (text.isEmpty) {
      clarAll();
      return;
    }
    double real = double.parse(text);
    dolarController.text = (real / dolar).toStringAsFixed(2);
    euroController.text = (real / euro).toStringAsFixed(2);
  }

  void _dolarChanged(String text) {
    if (text.isEmpty) {
      clarAll();
      return;
    }

    double dolarvalue = double.parse(text);
    realController.text = (dolarvalue * dolar).toStringAsFixed(2);
    euroController.text = (dolarvalue * dolar / euro).toStringAsFixed(2);
  }

  void _euroChanged(String text) {
    if (text.isEmpty) {
      clarAll();
      return;
    }

    double eurovalue = double.parse(text);
    realController.text = (eurovalue * euro).toStringAsFixed(2);
    dolarController.text = (eurovalue * euro / dolar).toStringAsFixed(2);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.monetization_on, size: 150, color: Colors.amber),
        buildTextField("Reais", "R\$", " R\$", realController, _realChanged),
        buildTextField("Dólares", "US\$", "\$", dolarController, _dolarChanged),
        buildTextField("Euros", "€", "€", euroController, _euroChanged),
      ],
    );
  }
}

Widget buildTextField(
  String label,
  String iconText,
  String prefixo,
  TextEditingController controller,
  Function(String) f,
) {
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: TextField(
      controller: controller,
      onChanged: f,
      style: TextStyle(color: Colors.amber),
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        icon: CircleAvatar(
          backgroundColor: Colors.amber,
          radius: 18,
          child: Text(
            iconText,
            style: TextStyle(fontSize: 15, color: Colors.black),
          ),
        ),
        labelText: label,
        labelStyle: TextStyle(color: Colors.amber.shade200),
        prefixText: prefixo,
        prefixStyle: TextStyle(color: Colors.amber),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.amber.shade200),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.amber),
        ),
      ),
    ),
  );
}
