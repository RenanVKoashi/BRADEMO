class Laptop {
  int id;
  String nome;
  int ram;
  double clockCpu

  Laptop(this.id, this.nome, this.ram, this.clockCpu);

  Laptop.navegacao(this.id, this.nome) 
      : ram = 4, 
        clockCpu = 1.5;


  Laptop.escritorio(this.id, this.nome) 
      : ram = 8, 
        clockCpu = 2.4;

  Laptop.programacao(this.id, this.nome) 
      : ram = 16, 
        clockCpu = 3.5;

  
  @override
  String toString() {
    return 'Laptop [ID: $id | Nome: $nome | RAM: ${ram}GB | CPU: ${clockCpu}GHz]';
  }
}

void main(){

  Laptop lapNavegacao = Laptop.navegacao(4, "Positivo notebook");
  Laptop lapEscritorio = Laptop.escritorio(5, "HP Office");
  Laptop lapProgramacao = Laptop.programacao(6, "MacBook Pro M3");

  print("-> Internet: $lapNavegacao");
  print("-> Escritório: $lapEscritorio");
  print("-> Dev: $lapProgramacao");
}