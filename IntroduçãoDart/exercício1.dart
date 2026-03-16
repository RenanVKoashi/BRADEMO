

void main() {
  var equipamento = "Impressora 3D";
  String local = "Laboratório de Protótipos"; //quando se cria uma variável String ela só permite a definição de dados em forma de String
  
  dynamic patrimonio = 12345; //Dinamic permite que o tipo da varíavel seja definido de acordo com a necessidade
  
  Patrimonio = "12345-A";
  
  print("$equipamento é uma String?");
  print(equipamento is String);
  print("$local é uma String?");
  print(local is String);
  print("$patrimonio é uma String?");
  print(patrimonio is String);
  print("$patrimonio é um número?");
  print(patrimonio is int);
}
