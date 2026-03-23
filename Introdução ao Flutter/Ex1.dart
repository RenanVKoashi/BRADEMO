import 'package:flutter/material.dart';

void main(){
  runApp(const MeuApp());
}


class MeuApp extends StatelessWidget {
  const MeuApp({super.key});
  
  @override
  
  Widget build(BuildContext context ){
    return MaterialApp(debugShowCheckedModeBanner: true, title: 'Estudo Flutter', home: const TelaPrincipal(),);
  }
}

class TelaPrincipal extends StatelessWidget {
  const TelaPrincipal({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Flutter is fun!"),
        backgroundColor: Colors.green,
         foregroundColor: Colors.white,
      ),
      body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient( 
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Colors.white, Color(0xFFE0E0E0)],
            ),
          ),
        width: double.infinity,
        
        child: Padding(
          padding: const EdgeInsets.only(top: 120.0, left: 70.0),
          
          child: Align( 
            alignment: Alignment.topLeft,
            child: Container( 
              width: 120,
              height: 120,
              color: Colors.red,
              
              padding: const EdgeInsets.all(8.0),
              
              child: const Text(  
                "Hi Mom 🐣", 
                style: TextStyle( 
                  color: Colors.black,
                  fontSize: 16
                ),
              ),
            ),
          ),
        ),
      ),
    ); 
  }
}