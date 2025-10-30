# Macro VBA para Armazenar Dados de Planilha em Array e Salvar em Arquivo

Este projeto contém uma macro VBA que demonstra como:

1. Armazenar dados de uma planilha Excel em um array
2. Salvar esses dados em um arquivo com nome aleatório

## Conteúdo

- `SaveArrayToFile.bas`: Arquivo contendo o código VBA da macro

## Como usar

1. Abra o Excel e pressione `ALT + F11` para abrir o Editor do VBA
2. Vá para `Inserir > Módulo`
3. Cole o código da macro no módulo
4. Execute a macro `SaveSheetDataToArrayAndFile()` pressionando `F5` ou vá até `Executar`

## Funcionalidades

- Lê todos os dados da planilha ativa
- Armazena os dados em um array bidimensional
- Gera um nome de arquivo aleatório baseado na data/hora atual
- Salva os dados em um arquivo de texto (.txt) separado por tabulações
- Exibe uma mensagem de confirmação com o caminho do arquivo salvo

## Observações

- O nome do arquivo gerado terá o formato: `Dados_yyyymmdd_hhmmss_nnnn.txt`
- Onde `yyyymmdd` é a data, `hhmmss` é a hora e `nnnn` é um número aleatório
- O arquivo será salvo no mesmo diretório do arquivo Excel atual