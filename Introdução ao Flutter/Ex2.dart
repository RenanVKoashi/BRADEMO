import 'package:flutter/material.dart';

void main(){
  runApp(const MeuApp());
}


class MeuApp extends StatelessWidget {
  const MeuApp({super.key});
  
  @override
  
  Widget build(BuildContext context ){
    return MaterialApp(debugShowCheckedModeBanner: false, title: 'Estudo Flutter', home: const TelaDeBotoes(),);
  }
}

class TelaDeBotoes extends StatelessWidget {
  const TelaDeBotoes({super.key});
  
  @override
  Widget build(BuildContext context){
    Color corPrincipal = Colors.deepPurple;
    
    return Scaffold( 
      body: Center( 
        child: Row( 
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _construirBotao(corPrincipal, Icons.call, 'CALL'),
            _construirBotao(corPrincipal, Icons.near_me, 'ROUTE'),
            _construirBotao(corPrincipal, Icons.share, 'SHARE'),
          ]
        )
      )
    );
  }
  
  Widget _construirBotao(Color cor,IconData icone, String texto ){
    return Column(  
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icone, color: cor, size: 35),
        Container( 
          margin: const EdgeInsets.only(top: 8),
          child: Text( 
            texto,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: cor,
            ),
          )
        )
        
      ]
    );
  }
}
