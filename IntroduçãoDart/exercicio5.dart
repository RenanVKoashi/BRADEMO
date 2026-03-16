import 'dart.io';

class Casa{
  int id;
  String nome;
  double preco;

  Casa(this.id, this.nome, this.preco);


  @override
  String toString() {
    return 'ID: $id | Nome: $nome | Preço: R\$ $preco';
  }
}

void main(){
  List<Casa> listaDeCasas = [];

  print("Portal de cadastro de casas a venda");

  for(i = 1; i<=3 ; i++)++{

    print("Id:");
    int idDigitado = int.parse(stdin.readLineSync()!);

    print("Nome da residência:");
    String nomeDigitado = stdin.readLineSync()!;

    print("preco da residência:");
    Double precoDigitado = double.parse(stdin.readLineSync()!);

    Casa(idDigitado, nomeDigitado, precoDigitado)
    ..nome = "$nomeDigitado (Cadastrada)";

    listaDeCasas.add(novaCasa);
  }

  print("Lista de Casas cadastradas");

  for(Casa casa in listaDeCasas){
    print(casa)
  }
}