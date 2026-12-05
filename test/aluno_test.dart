import 'package:flutter_test/flutter_test.dart';
import 'package:app_uesb_academico/models/aluno.dart';

void main() {
  group('Testes da classe Aluno', () {
    // Teste 1: verificar a criação de um aluno.
    test('Deve criar um aluno corretamente', () {
      final aluno = Aluno(
        nome: 'Maria',
        id: 1234,
        anoLetivo: DateTime.now().year,
        nota1: 8.0,
        nota2: 6.0,
      );

      expect(aluno.nome, 'Maria');
      expect(aluno.id, 1234);
    });

    // Teste 2: verificar o cálculo da média.
    test('Deve calcular a média corretamente', () {
      final aluno = Aluno(
        nome: 'Maria',
        id: 1234,
        anoLetivo: DateTime.now().year,
        nota1: 8.0,
        nota2: 6.0,
      );

      expect(aluno.media, 7.0);
    });

    // Teste 3: rejeitar matrícula inválida.
    test('Deve rejeitar matrícula inválida', () {
      expect(
        () => Aluno(nome: 'Maria', id: -1, anoLetivo: DateTime.now().year),
        throwsA(isA<ArgumentError>()),
      );
    });

    // Teste 4: rejeitar ano letivo inválido.
    test('Deve rejeitar ano letivo inválido', () {
      expect(
        () => Aluno(nome: 'Maria', id: 1234, anoLetivo: 2010),
        throwsA(isA<ArgumentError>()),
      );
    });

    // Teste 5: rejeitar nota fora do intervalo.
    test('Deve rejeitar nota inválida', () {
      expect(
        () => Aluno(
          nome: 'Maria',
          id: 1234,
          anoLetivo: DateTime.now().year,
          nota1: 11.0,
          nota2: 6.0,
        ),
        throwsA(isA<ArgumentError>()),
      );
    });

    // Teste 6: converter objeto para Map e reconstruir.
    test('Deve converter e reconstruir um aluno', () {
      final original = Aluno(
        nome: 'Maria',
        id: 1234,
        anoLetivo: DateTime.now().year,
        nota1: 8.0,
        nota2: 6.0,
      );

      final mapa = original.toMap();
      final reconstruido = Aluno.fromMap(mapa);

      print('--- DEMONSTRAÇÃO DO MARCO 2.1 ---');
print('Nome: ${original.nome}');
print('Matrícula: ${original.id}');
print('Ano letivo: ${original.ano}');
print('Nota 1: ${original.nota1}');
print('Nota 2: ${original.nota2}');
print('Média: ${original.media}');
print('Objeto convertido para Map: $mapa');
print('Aluno reconstruído: ${reconstruido.nome}');
print('Média do aluno reconstruído: ${reconstruido.media}');

      expect(reconstruido.nome, 'Maria');
      expect(reconstruido.id, 1234);
      expect(reconstruido.ano, DateTime.now().year);
      expect(reconstruido.media, 7.0);
    });

    // Teste 7: rejeitar alteração de nota inválida pelo setter.
    test('Deve rejeitar alteração de nota inválida pelo setter', () {
      final aluno = Aluno(
        nome: 'Maria',
        id: 1234,
        anoLetivo: DateTime.now().year,
        nota1: 8.0,
        nota2: 6.0,
      );

      expect(() => aluno.nota1 = 11.0, throwsA(isA<ArgumentError>()));

      expect(() => aluno.nota2 = -1.0, throwsA(isA<ArgumentError>()));
    });
  });
}
