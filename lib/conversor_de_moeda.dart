import 'package:flutter/material.dart';
import "package:http/http.dart" as http;
import "dart:convert";
import "package:async/async.dart";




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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        title: Text(
          "Conversor de Moedas",
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
      ),
      backgroundColor: Colors.black,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.monetization_on, size: 150, color: Colors.amber),
          buildTextField("Reais", "R\$", realController),
          buildTextField("Dólares", "US\$", dolarController),
          buildTextField("Euros", "€", euroController),
        ],
      ),
    );
  }
}

Widget buildTextField(
  String label,
  String iconText,
  TextEditingController controller,
) {
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: TextField(
      controller: controller,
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
