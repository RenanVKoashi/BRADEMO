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
      home: TelaDeImagens(),
    );
  }
}

class TelaDeImagens extends StatelessWidget {
  const TelaDeImagens({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Imagens de celular ao passar dos anos'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      
      
      body: Center(        
        child: Column(          
          mainAxisAlignment: MainAxisAlignment.center, 
          children: [                        
            SizedBox(
              width: 300,
              height: 150,             
              child: FittedBox(               
                fit: BoxFit.cover, 
                child: Image.network(
                  'https://imagens.ebc.com.br/assH5CfSBLgwC-zg7rI_V1SL3pw=/1170x700/smart/https://agenciabrasil.ebc.com.br/sites/default/files/atoms/image/celular6.jpg?itok=ow9JQd74', 
                ),
              ),
            ),            
            const SizedBox(height: 40),
            SizedBox(
              width: 300,
              height: 300, 
              child: FittedBox(
                fit: BoxFit.cover,
                child: Image.network(
                  'https://upload.wikimedia.org/wikipedia/commons/thumb/6/66/Wikipedia_homepage_on_a_large_Android_phone%2C_2015-04-16.jpg/250px-Wikipedia_homepage_on_a_large_Android_phone%2C_2015-04-16.jpg', 
                ),
              ),
            ),
            
          ],
        ),
      ),
    );
  }
}