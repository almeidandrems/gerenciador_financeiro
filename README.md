# Desafio 3 — Meu Gerenciador Financeiro (Finance CLI)

- **Trilha:** Desenvolvimento Mobile — Programa Trilhas Inova (SECTI-MA / FAPEMA / +Robotic)
- **Integrante:** André Pereira Rodrigues Almeida

## Sobre o Projeto
O **Finance CLI** é um sistema de gerenciamento financeiro pessoal desenvolvido em **Dart** para execução via linha de comando (terminal). O objetivo da aplicação é permitir o controle prático de finanças em memória durante a execução, oferecendo registro de receitas e despesas, filtros personalizados, exclusão por identificador e geração de resumo financeiro consolidado.

## Funcionalidades
- **Menu Interativo:** Navegação contínua via terminal (`stdin.readLineSync()`) até que o usuário opte por encerrar o programa.
- **Cadastro de Movimentações:** Registro de receitas e despesas com geração automática de ID único, descrição, valor em reais (`R$`) e categoria.
- **Listagem e Filtros:** Visualização de todas as movimentações registradas (`List<Movimentacao>`) e filtros específicos por tipo (Receita ou Despesa) ou por categoria.
- **Remoção de Registros:** Exclusão de movimentações a partir do ID, recalculando automaticamente os totais financeiros.
- **Resumo Financeiro Assíncrono:** Simulação de processamento assíncrono (`Future`, `async`, `await` e `Future.delayed`) com mensagem de carregamento antes de exibir o total de receitas, total de despesas, saldo disponível (incluindo saldo negativo) e o agrupamento de gastos por categoria (`Map<String, double>`).
- **Tratamento de Erros e Validações:** Bloqueio de campos vazios e valores não numéricos, negativos ou infinitos, utilizando `try/catch` para evitar interrupções inesperadas.

## Estrutura do Projeto
```text
gerenciador_financeiro/
├── bin/
│   └── gerenciador_financeiro.dart   # Ponto de entrada, interface no terminal e validações
├── lib/
│   ├── models/
│   │   └── movimentacao.dart         # Classe Movimentacao e enum TipoMovimentacao
│   └── services/
│       └── financeiro_service.dart   # Regras de negócio, manipulação de List/Map e cálculo assíncrono
├── pubspec.yaml
└── README.md

Uso de Inteligência Artificial
Como ajudou: Ferramentas de Inteligência Artificial foram utilizadas como apoio técnico para esclarecer dúvidas de sintaxe em Dart, organizar a arquitetura do projeto entre as pastas bin/ e lib/ (models e services), compreender o funcionamento da programação assíncrona (Future.delayed, async e await), estruturar o tratamento de exceções com try/catch e auxiliar na revisão da documentação e dos comandos de versionamento com Git/GitHub.

O que foi adaptado: A organização das opções do menu, as mensagens exibidas no terminal, as categorias financeiras sugeridas, o fluxo de interação com o usuário e a formatação dos valores em reais (R$) foram ajustados manualmente para refletir os requisitos específicos do desafio e facilitar o uso no terminal.

Como o resultado foi verificado: Todo o código foi revisado e testado na prática via terminal com o comando dart run, utilizando dados fictícios para validar cada funcionalidade: cadastro de receitas e despesas, listagem geral, filtros por tipo e categoria, remoção por ID com recálculo imediato, pausa de carregamento do resumo financeiro e resistência a entradas inválidas (textos em campos numéricos, valores negativos, campos vazios e IDs inexistentes).
