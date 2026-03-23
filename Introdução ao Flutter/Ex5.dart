//O exercício 5 foi desenvolvido com ajuda da Inteligência Artificial Gemini 3.1 Pro no modo 
//Aprendizado guiado pois o link de ajuda fornecido no exercício não funcionou para mim

import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {   
    Color corPrincipal = Colors.blue; 
    return MaterialApp(
      title: 'Flutter layout demo',
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Flutter layout demo'),
        ),       
        body: ListView(
          children: [           
            Image.network(
              'https://picsum.photos/id/1018/600/400', 
              width: 600,
              height: 240,
              fit: BoxFit.cover, 
            ),          
            Padding(
              padding: const EdgeInsets.all(32),
              child: Row(
                children: [                
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start, 
                      children: [
                        Container(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: const Text(
                            'Oeschinen Lake Campground',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        Text(
                          'Kandersteg, Switzerland',
                          style: TextStyle(color: Colors.grey[500]), // Cinza claro
                        ),
                      ],
                    ),
                  ),
                                   
                  Icon(Icons.star, color: Colors.red[500]),
                  const Text('41'),
                ],
              ),
            ),           
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _construirBotao(corPrincipal, Icons.call, 'CALL'),
                _construirBotao(corPrincipal, Icons.near_me, 'ROUTE'),
                _construirBotao(corPrincipal, Icons.share, 'SHARE'),
              ],
            ),         
            const Padding(
              padding: EdgeInsets.all(32),
              child: Text(
                'Lake Oeschinen lies at the foot of the Blüemlisalp in the Bernese '
                'Alps. Situated 1,578 meters above sea level, it is one of the '
                'larger Alpine Lakes. A gondola ride from Kandersteg, followed by a '
                'half-hour walk through pastures and pine forest, leads you to the '
                'lake, which warms to 20 degrees Celsius in the summer. Activities '
                'enjoyed here include rowing, and riding the summer toboggan run.',
                softWrap: true, 
              ),
            ),
          ],
        ),
      ),
    );
  }
  Widget _construirBotao(Color cor, IconData icone, String texto) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icone, color: cor),
        Container(
          margin: const EdgeInsets.only(top: 8),
          child: Text(
            texto,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: cor,
            ),
          ),
        ),
      ],
    );
  }
}