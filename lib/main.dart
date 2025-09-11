import 'package:flutter/material.dart';
import 'conversor_de_moeda.dart';
import "package:http/http.dart" as http;
import "dart:convert";
import "package:async/async.dart";

const request = "https://api.hgbrasil.com/finance?key=2aa864ab"; //link da api

var dolar;
var euro;

Future<Map> getData() async {
  //função para pegar os dados da api
  http.Response response = await http.get(
    Uri.parse(request),
  ); //solicitando resposta da api
  return json.decode(response.body);
}

void main() async {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});



  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      home: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.amber,
          title: Text(
            "Conversor de Moedas",
            style: TextStyle(color: Colors.black),
          ),
          centerTitle: true,
        ),
        body: FutureBuilder<Map>(
          future: getData(),
          builder: (context, snapshot) {
            switch (snapshot.connectionState) {
              case ConnectionState.none:
              case ConnectionState.waiting:
                return Center(
                  child: Text(
                    "Carregando dados...",
                    style: TextStyle(
                      color: Colors.amber,
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                );
              default:
                if (snapshot.hasError) {
                  return const Center(child: Text("Erro ao carregar dados"));
                } else {
                  dolar = snapshot.data!["results"]["currencies"]["USD"]["buy"];
                  euro = snapshot.data!["results"]["currencies"]["EUR"]["buy"];
                  return const ConversorDeMoeda(title: "Conversor de Moeda");
                }
            }
          },
        ),
      ),
    );
  }
}
