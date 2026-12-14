enum TipoMovimentacao { receita, despesa }

class Movimentacao {
  final int id;
  final String descricao;
  final double valor;
  final TipoMovimentacao tipo;
  final String categoria;

  Movimentacao({
    required this.id,
    required this.descricao,
    required this.valor,
    required this.tipo,
    required this.categoria,
  });

  String get tipoFormatado =>
      tipo == TipoMovimentacao.receita ? 'Receita' : 'Despesa';

  @override
  String toString() {
    final sinal = tipo == TipoMovimentacao.receita ? '+' : '-';
    return 'ID: $id | [$tipoFormatado] $descricao | Categoria: $categoria | $sinal R\$ ${valor.toStringAsFixed(2)}';
  }
}