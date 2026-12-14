import 'dart:io';
import 'package:gerenciador_financeiro/models/movimentacao.dart';
import 'package:gerenciador_financeiro/services/financeiro_service.dart';

Future<void> main() async {
  final service = FinanceiroService();
  bool executando = true;

  print('==============================================');
  print('   FINANCE CLI - Meu Gerenciador Financeiro   ');
  print('   Bem-vindo! Controle suas finanças no terminal.');
  print('==============================================');

  while (executando) {
    exibirMenu();
    final opcao = stdin.readLineSync()?.trim();

    switch (opcao) {
      case '1':
        cadastrarMovimentacao(service, TipoMovimentacao.receita);
        break;
      case '2':
        cadastrarMovimentacao(service, TipoMovimentacao.despesa);
        break;
      case '3':
        listarMovimentacoes(service.todas);
        break;
      case '4':
        menuFiltrar(service);
        break;
      case '5':
        removerMovimentacao(service);
        break;
      case '6':
        await exibirResumo(service);
        break;
      case '0':
        print('\nEncerrando o sistema. Até logo!');
        executando = false;
        break;
      default:
        print('\n[Erro] Opção inválida. Escolha um número do menu.');
    }
  }
}

void exibirMenu() {
  print('\n--- MENU PRINCIPAL ---');
  print('1 - Cadastrar Receita');
  print('2 - Cadastrar Despesa');
  print('3 - Listar Todas as Movimentações');
  print('4 - Filtrar Movimentações (Tipo ou Categoria)');
  print('5 - Remover Movimentação por ID');
  print('6 - Consultar Resumo Financeiro');
  print('0 - Sair');
  stdout.write('Escolha uma opção: ');
}

String lerTextoObrigatorio(String prompt) {
  while (true) {
    stdout.write(prompt);
    final entrada = stdin.readLineSync()?.trim() ?? '';
    if (entrada.isNotEmpty) {
      return entrada;
    }
    print('[Aviso] Este campo não pode ficar vazio.');
  }
}

double lerValorPositivo(String prompt) {
  while (true) {
    stdout.write(prompt);
    final entrada = stdin.readLineSync()?.trim().replaceAll(',', '.') ?? '';
    try {
      final valor = double.parse(entrada);
      if (valor.isNaN || valor.isInfinite || valor <= 0) {
        print('[Aviso] Digite um valor numérico positivo e finito.');
        continue;
      }
      return valor;
    } catch (_) {
      print('[Erro] Valor inválido. Use apenas números (ex: 150.50).');
    }
  }
}

void cadastrarMovimentacao(FinanceiroService service, TipoMovimentacao tipo) {
  final rotulo = tipo == TipoMovimentacao.receita ? 'Receita' : 'Despesa';
  print('\n--- Cadastrar $rotulo ---');

  try {
    final descricao = lerTextoObrigatorio('Descrição: ');
    final valor = lerValorPositivo('Valor (R\$): ');
    final categoria = lerTextoObrigatorio(
      'Categoria (ex: Salário, Alimentação, Transporte, Lazer): ',
    );

    service.adicionar(
      descricao: descricao,
      valor: valor,
      tipo: tipo,
      categoria: categoria,
    );
    print('[Sucesso] $rotulo cadastrada com sucesso!');
  } catch (e) {
    print('[Erro ao cadastrar] $e');
  }
}

void listarMovimentacoes(List<Movimentacao> lista) {
  print('\n--- Movimentações ---');
  if (lista.isEmpty) {
    print('Nenhuma movimentação encontrada.');
    return;
  }
  for (final m in lista) {
    print(m);
  }
}

void menuFiltrar(FinanceiroService service) {
  print('\n--- Filtrar Movimentações ---');
  print('1 - Por Tipo (Receita / Despesa)');
  print('2 - Por Categoria');
  stdout.write('Escolha o filtro: ');
  final escolha = stdin.readLineSync()?.trim();

  if (escolha == '1') {
    stdout.write('Digite R para Receita ou D para Despesa: ');
    final tipoStr = stdin.readLineSync()?.trim().toUpperCase();
    if (tipoStr == 'R') {
      listarMovimentacoes(service.filtrarPorTipo(TipoMovimentacao.receita));
    } else if (tipoStr == 'D') {
      listarMovimentacoes(service.filtrarPorTipo(TipoMovimentacao.despesa));
    } else {
      print('[Erro] Tipo inválido. Use R ou D.');
    }
  } else if (escolha == '2') {
    final categoria = lerTextoObrigatorio('Digite o nome da categoria: ');
    listarMovimentacoes(service.filtrarPorCategoria(categoria));
  } else {
    print('[Erro] Opção de filtro inválida.');
  }
}

void removerMovimentacao(FinanceiroService service) {
  print('\n--- Remover Movimentação ---');
  if (service.todas.isEmpty) {
    print('Não há movimentações cadastradas para remover.');
    return;
  }

  listarMovimentacoes(service.todas);
  stdout.write('Digite o ID da movimentação que deseja remover: ');
  final entrada = stdin.readLineSync()?.trim() ?? '';

  try {
    final id = int.parse(entrada);
    final removida = service.removerPorId(id);
    if (removida) {
      print('[Sucesso] Movimentação ID $id removida.');
    } else {
      print('[Aviso] Nenhuma movimentação encontrada com o ID $id.');
    }
  } catch (_) {
    print('[Erro] ID inválido. Digite um número inteiro.');
  }
}

Future<void> exibirResumo(FinanceiroService service) async {
  print('\nCalculando resumo financeiro, aguarde...');
  final resumo = await service.gerarResumoAsync();

  print('\n==============================================');
  print('              RESUMO FINANCEIRO               ');
  print('==============================================');
  print('Total de Receitas : R\$ ${resumo.totalReceitas.toStringAsFixed(2)}');
  print('Total de Despesas : R\$ ${resumo.totalDespesas.toStringAsFixed(2)}');
  print('Saldo Disponível  : R\$ ${resumo.saldo.toStringAsFixed(2)}');
  print('----------------------------------------------');
  print('Gastos por Categoria:');

  if (resumo.gastosPorCategoria.isEmpty) {
    print('  Nenhuma despesa registrada.');
  } else {
    resumo.gastosPorCategoria.forEach((categoria, total) {
      print('  - $categoria: R\$ ${total.toStringAsFixed(2)}');
    });
  }
  print('==============================================');
}