
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

import 'firebase_options.dart';
import 'models/aluno.dart';
import 'services/database_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Marco 2.2',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
        ),
        useMaterial3: true,
      ),
      home: const DemonstracaoPage(),
    );
  }
}

class DemonstracaoPage extends StatefulWidget {
  const DemonstracaoPage({super.key});

  @override
  State<DemonstracaoPage> createState() => _DemonstracaoPageState();
}

class _DemonstracaoPageState extends State<DemonstracaoPage> {
  final DatabaseService _database = DatabaseService();

  String mensagem = 'Escolha uma operação para começar.';
  List<Aluno> alunos = [];
  bool carregando = false;

  // Dados utilizados na demonstração.
  Aluno criarMaria() {
    return Aluno(
      nome: 'Maria',
      id: 1234,
      anoLetivo: DateTime.now().year,
      nota1: 8.0,
      nota2: 6.0,
    );
  }

  // Cadastra Maria no Firestore.
  Future<void> cadastrarAluno() async {
    setState(() {
      carregando = true;
      mensagem = 'Cadastrando aluno...';
    });

    try {
      await _database.salvarAluno(criarMaria());

      setState(() {
        mensagem = 'Aluno Maria cadastrado com sucesso!';
      });
    } catch (e) {
      setState(() {
        mensagem = 'Não foi possível cadastrar: $e';
      });
    } finally {
      setState(() {
        carregando = false;
      });
    }
  }

  // Consulta os alunos cadastrados.
  Future<void> listarAlunos() async {
    setState(() {
      carregando = true;
      mensagem = 'Consultando alunos...';
    });

    try {
      final resultado = await _database.listarAlunos();

      setState(() {
        alunos = resultado;
        mensagem = 'Consulta realizada com sucesso!';
      });
    } catch (e) {
      setState(() {
        mensagem = 'Erro na consulta: $e';
      });
    } finally {
      setState(() {
        carregando = false;
      });
    }
  }

  // Tenta cadastrar novamente a mesma matrícula.
  Future<void> testarDuplicidade() async {
    setState(() {
      carregando = true;
      mensagem = 'Testando matrícula duplicada...';
    });

    try {
      await _database.salvarAluno(criarMaria());

      setState(() {
        mensagem = 'Atenção: o cadastro foi realizado.';
      });
    } on StateError catch (e) {
      setState(() {
        mensagem = 'Duplicidade impedida corretamente: ${e.message}';
      });
    } catch (e) {
      setState(() {
        mensagem = 'Erro durante o teste: $e';
      });
    } finally {
      setState(() {
        carregando = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Demonstração - Marco 2.2'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Camada de Acesso a Dados',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: carregando ? null : cadastrarAluno,
              child: const Text('Cadastrar Maria'),
            ),

            ElevatedButton(
              onPressed: carregando ? null : listarAlunos,
              child: const Text('Listar alunos'),
            ),

            ElevatedButton(
              onPressed: carregando ? null : testarDuplicidade,
              child: const Text('Testar matrícula duplicada'),
            ),

            const SizedBox(height: 20),

            if (carregando)
              const Center(child: CircularProgressIndicator()),

            const Text(
              'Resultado:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),
            Text(mensagem),

            const Divider(height: 30),

            const Text(
              'Alunos cadastrados:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            Expanded(
              child: ListView.builder(
                itemCount: alunos.length,
                itemBuilder: (context, index) {
                  final aluno = alunos[index];

                  return ListTile(
                    leading: const Icon(Icons.person),
                    title: Text(aluno.nome),
                    subtitle: Text(
                      'Matrícula: ${aluno.id} | Média: ${aluno.media}',
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
