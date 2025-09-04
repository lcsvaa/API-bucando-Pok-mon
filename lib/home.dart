import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class Casa extends StatefulWidget {
  const Casa({super.key, required this.title});

  final String title;

  @override
  State<Casa> createState() => _CasaState();
}

class _CasaState extends State<Casa> {
  TextEditingController pokemonDigitado = TextEditingController();
  String resultado = "Informe o Pokemon Desejado";
  String pokemon = "Pikachu";
  void retornarDados() async{
    pokemon = pokemonDigitado.text;
    String url = "https://pokeapi.co/api/v2/pokemon/$pokemon";
    http.Response response;
    response = await http.get(Uri.parse(url));
    if(response.statusCode != 200){
      print("Erro ao buscar Pokémon");
    }
    Map<String, dynamic> retorno = json.decode(response.body);
    setState(() {
      resultado = "Nome: ${retorno['name']}, ID na Pokédex: ${retorno['id']}, ${retorno['type']}";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Pokédex"),
        backgroundColor: const Color.fromARGB(255, 221, 17, 17),
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(8),
            child: TextField(
              keyboardType: TextInputType.number,
              controller: pokemonDigitado,
              decoration: InputDecoration(labelText: "Busque o Pokémon Desejado"),
              style: TextStyle(fontSize: 20),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(8),
            child: ElevatedButton(
              onPressed: () => {
                //Algo vai acontecer
                retornarDados()

              },
              child: Text("Buscar"),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(8),
            child: Text(resultado),
          ),
        ],
      ),
    );
  }
}
