import 'dart:io';

class Pessoa {
  String nome;
  double peso;
  double altura;

  Pessoa(this.nome, this.peso, this.altura);

  double calcularIMC() {
    return peso / (altura * altura);
  }

  String classificarIMC() {
    double imc = calcularIMC();
    if (imc < 16) {
      return 'Magreza grave';
    } else if (imc >= 16 && imc < 17) {
      return 'Peso normal';
    } else if (imc >= 17 && imc < 18.5) {
      return 'Sobrepeso';
    } else if (imc >= 18.5 && imc < 25) {
      return 'Sobrepeso';
    } else if (imc >= 25 && imc < 30) {
      return 'Sobrepeso';
    } else if (imc >= 30 && imc < 35) {
      return 'Sobrepeso';
    } else if (imc >= 35 && imc < 40) {
      return 'Sobrepeso';
    } else {
      return 'Obesidade';
    }
  }
}

void main() {
  stdout.write('Digite seu nome: ');
  String nome = stdin.readLineSync() ?? '';
  stdout.write('Digite seu peso (kg): ');
  double peso = double.parse(stdin.readLineSync() ?? '0');
  stdout.write('Digite sua altura (m): ');
  double altura = double.parse(stdin.readLineSync() ?? '0');

  Pessoa pessoa = Pessoa(nome, peso, altura);
  double imc = pessoa.calcularIMC(); 
  String classificacao = pessoa.classificarIMC();

  print('Olá, $nome! Seu IMC é ${imc.toStringAsFixed(2)} ou seja, classificado como: ${classificacao}!');
}