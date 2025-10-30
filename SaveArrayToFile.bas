Attribute VB_Name = "SaveArrayToFile"
Sub SaveSheetDataToArrayAndFile()
    ' Declaração de variáveis
    Dim dadosArray() As Variant
    Dim ultimaLinha As Long
    Dim ultimaColuna As Long
    Dim i As Long, j As Long
    Dim caminhoArquivo As String
    Dim nomeArquivo As String
    
    ' Define a planilha ativa (pode ser alterada conforme necessário)
    With ActiveSheet
        ' Encontra a última linha e coluna com dados
        ultimaLinha = .Cells(.Rows.Count, 1).End(xlUp).Row
        ultimaColuna = .Cells(1, .Columns.Count).End(xlToLeft).Column
        
        ' Redimensiona o array para armazenar os dados
        ReDim dadosArray(1 To ultimaLinha, 1 To ultimaColuna)
        
        ' Preenche o array com os dados da planilha
        For i = 1 To ultimaLinha
            For j = 1 To ultimaColuna
                dadosArray(i, j) = .Cells(i, j).Value
            Next j
        Next i
    End With
    
    ' Gera um nome de arquivo aleatório
    Randomize
    nomeArquivo = "Dados_" & Format(Now, "yyyymmdd_hhmmss") & "_" & Int(Rnd() * 10000) & ".txt"
    
    ' Define o caminho para salvar o arquivo
    caminhoArquivo = ThisWorkbook.Path & "\" & nomeArquivo
    
    ' Salva os dados do array em um arquivo de texto
    Dim fileNum As Integer
    fileNum = FreeFile
    
    Open caminhoArquivo For Output As #fileNum
    
    ' Escreve os dados do array no arquivo
    For i = 1 To UBound(dadosArray, 1)
        Dim linhaTexto As String
        linhaTexto = ""
        
        For j = 1 To UBound(dadosArray, 2)
            If j = 1 Then
                linhaTexto = dadosArray(i, j)
            Else
                linhaTexto = linhaTexto & vbTab & dadosArray(i, j)
            End If
        Next j
        
        Print #fileNum, linhaTexto
    Next i
    
    Close #fileNum
    
    ' Mensagem de confirmação
    MsgBox "Dados salvos com sucesso em: " & caminhoArquivo, vbInformation, "Concluído"
End Sub