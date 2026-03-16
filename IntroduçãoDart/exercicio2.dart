void main() {
  
  cadastrarFunc(nome: "Pedro Gonçalves", cargo: "Secretário");

  print("--------");

  cadastrarFunc(nome: "Luana Almeida");

}


void cadastrarFunc({required String nome, String cargo}){
  if (cargo != null) {
    print("Seja bem vindo ao IFSP de Bragança Paulista, $nome! A partir de hoje você é nosso novo $cargo.");
  }else{
    print("Seja bem vindo ao IFSP de Bragança Paulista, $nome!");
  }

}