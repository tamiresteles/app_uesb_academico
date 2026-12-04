/// 1. CLASSE ABSTRATA PESSOA
/// Serve como modelo para outras classes.
abstract class Pessoa {
  // Atributo privado que armazena o identificador/matrícula.
  late int _id;

  // Nome da pessoa.
  String nome;

  // Construtor da classe Pessoa.
  Pessoa(this.nome);

  // Getter: permite consultar o identificador.
  int get id => _id;

  // Setter: permite alterar o identificador com validação.
  set id(int novoId) {
    if (novoId > 0) {
      _id = novoId;
    } else {
      throw ArgumentError('O identificador deve ser positivo.');
    }
  }
}

/// 2. MIXIN ANO
/// Reaproveita atributos e métodos relacionados ao ano letivo.
mixin Ano {
  late int _ano;

  // Getter do ano letivo.
  int get ano => _ano;

  // Setter com validação do ano.
  set ano(int novoAno) {
    if (novoAno >= 2020 && novoAno <= DateTime.now().year + 1) {
      _ano = novoAno;
    } else {
      throw ArgumentError(
        'Ano letivo inválido. Informe um ano entre 2020 e o próximo ano.',
      );
    }
  }
}

/// 3. CLASSE ALUNO
/// Herda de Pessoa e utiliza o mixin Ano.
class Aluno extends Pessoa with Ano {
  // Notas do aluno.
  double nota1;
  double nota2;

  // Construtor com parâmetros nomeados.
  Aluno({
    required String nome,
    required int id,
    required int anoLetivo,
    this.nota1 = 0.0,
    this.nota2 = 0.0,
  }) : super(nome) {
    // Inicializa os atributos usando os setters.
    this.id = id;
    ano = anoLetivo;

    // Valida as notas recebidas.
    _validarNota(nota1);
    _validarNota(nota2);
  }

  // Valida se a nota está entre 0 e 10.
  void _validarNota(double nota) {
    if (!nota.isFinite || nota < 0 || nota > 10) {
      throw ArgumentError('A nota deve estar entre 0 e 10.');
    }
  }

  // Getter que calcula a média das duas notas.
  double get media => (nota1 + nota2) / 2;

  // Converte o objeto Aluno para Map.
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nome': nome,
      'ano': ano,
      'nota1': nota1,
      'nota2': nota2,
      'media': media,
    };
  }

  // Factory: reconstrói um objeto Aluno a partir de um Map.
  factory Aluno.fromMap(Map<String, dynamic> map) {
    return Aluno(
      nome: map['nome'] as String? ?? 'Sem nome',
      id: (map['id'] as num?)?.toInt() ?? 1,
      anoLetivo: (map['ano'] as num?)?.toInt() ?? DateTime.now().year,
      nota1: (map['nota1'] as num?)?.toDouble() ?? 0.0,
      nota2: (map['nota2'] as num?)?.toDouble() ?? 0.0,
    );
  }
}
