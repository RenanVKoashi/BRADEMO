import 'package:flutter/material.dart';

void main() {
  runApp(const MeuApp());
}

class MeuApp extends StatelessWidget {
  const MeuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TelaEmpilhada(),
    );
  }
}

class TelaEmpilhada extends StatelessWidget {
  const TelaEmpilhada({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Stack & Positioned Widget'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),   
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        
        child: Stack(
          children: [  
            
            Positioned(
              top: 0,
              left: 0,
              child: _construirCaixa(Colors.green[400]!, 'Green'),
            ),            
            
            Positioned(
              top: 40,
              left: 40,
              child: _construirCaixa(Colors.redAccent, 'Red'),
            ),            
            
            Positioned(
              top: 80,
              left: 80,
              child: _construirCaixa(Colors.purple[300]!, 'Purple'),
            ),
            
          ],
        ),
      ),
    );
  }
  
  Widget _construirCaixa(Color cor, String texto) {
    return Container(
      width: 150, 
      height: 150, 
      color: cor,
      padding: const EdgeInsets.all(8.0), 
      child: Text(
        texto,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
        ),
      ),
    );
  }
}