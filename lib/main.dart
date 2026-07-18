import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(MaterialApp(
    title: "App 1: Frase do dia",
    debugShowCheckedModeBanner: false,
    home: HomeStateful(),
  ));
}

class HomeStateful extends StatefulWidget {
  const HomeStateful({super.key});

  @override
  State<HomeStateful> createState() => _HomeStatefulState();
}
class _HomeStatefulState extends State<HomeStateful> {
var _titulo = "FRASE DO DIA";
var _texto = "GregMaster";

//  Deixe sem o <String> para o Dart gerenciar dinamicamente sem travar
List _frases = [
  "Doutor eu não me engano, meu coracão é Corinthiano.",
  "Não se vira Corinthiano, se nasce Corinthiano.",
  "Ser corintiano é um sentimento que não se explica, apenas se vive intensamente",
  "O Corinthians não e um time que tem uma torcida, e uma torcida que tem um time",
];

//  Defina explicitamente como String aqui
String _fraseGerada = "Clique abaixo para gerar uma frase!";

void _gerarFrase(){
  var numeroSorteado = Random().nextInt(_frases.length);
  print(numeroSorteado);

  setState(() {
    _fraseGerada = _frases[numeroSorteado].toString(); //  Garante que o valor seja convertido para texto puro
  });
}
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text(_titulo),
        backgroundColor: Colors.deepPurpleAccent,
      ),
      //para centralizar o conteudo
      body:Center(
        child: Container(
          padding: EdgeInsets.all(16),
          //width: double.infinity,
          decoration: BoxDecoration(
              border: Border.all(width: 3, color: Colors.red)
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(
                "imagens/logo-frases-do-dia.png",
              ),
              Text(
                _fraseGerada,//"Clique no botão abaixo para gerar uma frase",
                textAlign: TextAlign.justify,
                style: TextStyle(
                    fontSize: 25,
                    fontStyle: FontStyle.italic,
                    color: Colors.black54

                ),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.black87,
                  backgroundColor: Colors.greenAccent,
                  minimumSize: Size(88, 36),
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(2)),
                  ),
                ),
                onPressed: (){
                  _gerarFrase();

                  print("Clicado");
                },

                child: Text("Gerar uma nova frase maneira"),
              ),
              Text("$_texto")
            ],
          ),
        ),

      ),

      bottomNavigationBar: BottomAppBar(
          color: Colors.amber,
          child: Padding(
              padding: EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text("BOTÃO 1"),
                  Text("BOTÃO 2"),
                  Text("BOTÃO 3"),
                ],
              )
          )

      ),

    );
  }
}

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    var _titulo = "FRASE DO DIA";
    return Scaffold(
      appBar: AppBar(
        title: Text(_titulo),
        backgroundColor: Colors.deepPurpleAccent,
      ),
      body:
      Padding(
        padding: EdgeInsets.all(16),
        child:Text("Conteúdo Principal"),
      ),

      bottomNavigationBar: BottomAppBar(
          color: Colors.amber,
          child: Padding(
              padding: EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text("BOTÃO 1"),
                  Text("BOTÃO 2"),
                  Text("BOTÃO 3"),
                ],
              )
          )

      ),

    );
  }
}
