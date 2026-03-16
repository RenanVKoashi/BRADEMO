class Laptop {
  int id;
  String nome;
  int ram;
  double clockCpu


  @override
  String toString() {
    return 'Laptop [ID: $id | Nome: $nome | RAM: ${ram}GB | CPU: ${clockCpu}GHz]';
  }
}

void main(){

  Laptop lap1 = Laptop(1, "Dell Inspiron", 8, 2.5);
  Laptop lap2 = Laptop(2, "Acer Aspire", 4, 1.8);
  Laptop lap3 = Laptop(3, "Lenovo Legion", 32, 4.2);

  print(lap1);
  print(lap2);
  print(lap3);
}