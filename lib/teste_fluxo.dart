import 'models/restaurante.dart';
import 'models/usuario.dart';

void main() {
  // ==========================================================
  // TESTE 1: Restaurantes (switch/case + for-in) — já existente
  // ==========================================================

  List<Restaurante> listaDeRestaurantes = [
    Restaurante(1, 'Sushi House', '-23.5', '-46.6', 'Japonesa'),
    Restaurante(2, 'Cantina Bella', '-23.6', '-46.7', 'Italiana'),
    Restaurante(3, 'Boi Bom', '-23.7', '-46.8', 'Brasileira'),
  ];

  print('--- CATÁLOGO DE RESTAURANTES ---');

  for (Restaurante res in listaDeRestaurantes) {
    print('Nome: ${res.nomeRestaurante} | Tipo: ${res.tipoCulinaria}');
    res.exibirCategoriaCulinaria();
    print('---------------------------------');
  }

  // ==========================================================
  // TESTE 2: Validação da senha do usuário (if/else)
  // ==========================================================

  print('\n--- TESTE DE VALIDACAO DE SENHA ---');

  // Cria um usuario com uma senha inicial valida
  Usuario usuario1 = Usuario(1, 'Carlos Silva', 'carlos@email.com', '123456');

  print('Tentando trocar para uma senha curta ("123"):');
  usuario1.senha = '123'; // Deve exibir mensagem de erro (menos de 6 caracteres)

  print('\nTentando trocar para uma senha valida ("senhaForte99"):');
  usuario1.senha = 'senhaForte99'; // Deve salvar com sucesso

  print('\nSenha atual armazenada: ${usuario1.senha}');
}