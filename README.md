# COBOL Finance

Pequeno projeto em COBOL que lê um CSV de transações, calcula totais e gera um relatório por mês. Ideal para demonstrar COBOL moderno (GnuCOBOL) no GitHub e LinkedIn.

## Funcionalidades
- Leitura de CSV (`LINE SEQUENTIAL`) com `UNSTRING`
- Conversão segura de valores com `FUNCTION NUMVAL`
- Totais gerais, contagem de transações e agregação por mês (`OCCURS 12`)
- Subprograma de relatório separado (`REPORTS`)

## Requisitos
- GnuCOBOL (cobc)
  - Windows: baixe o instalador do GnuCOBOL ou use MSYS2/Chocolatey
  - Linux/macOS: use o gerenciador de pacotes da sua distribuição

## Estrutura
```
cobol-finance/
├─ src/
│  ├─ main.cbl        # Leitura do CSV e agregação
│  └─ reports.cbl     # Exibição dos relatórios
├─ data/
│  └─ transactions.csv # Dataset de exemplo
├─ build.ps1          # Script de build em PowerShell (Windows)
└─ .gitignore
```

## Build (Windows)
- Abra o PowerShell na pasta do projeto e execute:
```
powershell -ExecutionPolicy Bypass -File build.ps1
```
- Saída esperada:
```
Build OK
Run: bin\finance.exe data/transactions.csv
```

## Execução
- Usando o dataset de exemplo:
```
bin\finance.exe data\transactions.csv
```
- Com um CSV próprio:
```
bin\finance.exe C:\caminho\para\seu.csv
```

## Exemplo de saída
```
Resumo de Transacoes
Total de Itens: 20
Valor Total:   3.XXX,XX

Mes 1:   XXX,XX
Mes 2:   XXX,XX
Mes 3:   XXX,XX
...
Mes 12:  XXX,XX
```

## Como compartilhar
- GitHub: inclua este README, uma captura do terminal e o dataset de exemplo.
- LinkedIn: destaque aprendizado com COBOL, parsing de CSV e relatórios mensais.

## Licença
MIT
