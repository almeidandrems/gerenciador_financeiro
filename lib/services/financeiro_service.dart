import '../models/movimentacao.dart';

class ResumoFinanceiro {
  final double totalReceitas;
  final double totalDespesas;
  final double saldo;
  final Map<String, double> gastosPorCategoria;

  ResumoFinanceiro({
    required this.totalReceitas,
    required this.totalDespesas,
    required this.saldo,
    required this.gastosPorCategoria,
  });
}

class FinanceiroService {
  final List<Movimentacao> _movimentacoes = [];
  int _proximoId = 1;

  List<Movimentacao> get todas => List.unmodifiable(_movimentacoes);

  void adicionar({
    required String descricao,
    required double valor,
    required TipoMovimentacao tipo,
    required String categoria,
  }) {
    if (descricao.trim().isEmpty) {
      throw ArgumentError('A descrição não pode ficar vazia.');
    }
    if (categoria.trim().isEmpty) {
      throw ArgumentError('A categoria não pode ficar vazia.');
    }
    if (valor.isNaN || valor.isInfinite || valor <= 0) {
      throw ArgumentError('O valor deve ser numérico, positivo e finito.');
    }

    final mov = Movimentacao(
      id: _proximoId++,
      descricao: descricao.trim(),
      valor: valor,
      tipo: tipo,
      categoria: categoria.trim(),
    );
    _movimentacoes.add(mov);
  }

  List<Movimentacao> filtrarPorTipo(TipoMovimentacao tipo) {
    return _movimentacoes.where((m) => m.tipo == tipo).toList();
  }

  List<Movimentacao> filtrarPorCategoria(String categoria) {
    final termo = categoria.trim().toLowerCase();
    return _movimentacoes
        .where((m) => m.categoria.toLowerCase() == termo)
        .toList();
  }

  bool removerPorId(int id) {
    final tamanhoAntes = _movimentacoes.length;
    _movimentacoes.removeWhere((m) => m.id == id);
    return _movimentacoes.length < tamanhoAntes;
  }

  Future<ResumoFinanceiro> gerarResumoAsync() async {
    // Simula processamento assíncrono conforme exigido
    await Future.delayed(const Duration(seconds: 2));

    double totalReceitas = 0.0;
    double totalDespesas = 0.0;
    final Map<String, double> gastosPorCategoria = {};

    for (final m in _movimentacoes) {
      if (m.tipo == TipoMovimentacao.receita) {
        totalReceitas += m.valor;
      } else {
        totalDespesas += m.valor;
        gastosPorCategoria[m.categoria] =
            (gastosPorCategoria[m.categoria] ?? 0.0) + m.valor;
      }
    }

    return ResumoFinanceiro(
      totalReceitas: totalReceitas,
      totalDespesas: totalDespesas,
      saldo: totalReceitas - totalDespesas,
      gastosPorCategoria: gastosPorCategoria,
    );
  }
}