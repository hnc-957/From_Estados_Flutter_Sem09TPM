import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(
      home: contador(),
    ),
  );
}

class contador extends StatefulWidget {
  const contador({super.key});

  @override
  State<contador> createState() => _contadorState();
}

class _contadorState extends State<contador> {

  int contador = 0;

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          'Contador Aumentando',
        ),
      ),

      body: Center(
        child: Text(
          '$contador',
          style: const TextStyle(
            fontSize: 40,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton(

        onPressed: () {

          setState(() {
            contador++;
          });

        },

        child: const Icon(Icons.add),
      ),
    );
  }
}