Sub ArmazenarDadosEmArray()
    ' Declaração de variáveis
    Dim dadosArray() As Variant
    Dim ultimaLinha As Long
    Dim ultimaColuna As Long
    Dim i As Long, j As Long
    Dim nomeArquivo As String
    Dim caminhoArquivo As String
    
    ' Encontrar o intervalo de dados
    ultimaLinha = Cells(Rows.Count, 1).End(xlUp).Row
    ultimaColuna = Cells(1, Columns.Count).End(xlToLeft).Column
    
    ' Redimensionar o array para armazenar os dados
    ReDim dadosArray(1 To ultimaLinha, 1 To ultimaColuna)
    
    ' Preencher o array com os dados da planilha
    For i = 1 To ultimaLinha
        For j = 1 To ultimaColuna
            dadosArray(i, j) = Cells(i, j).Value
        Next j
    Next i
    
    ' Gerar nome aleatório para o arquivo
    Randomize
    nomeArquivo = "Dados_" & Format(Now, "ddmmyyyy_hhmmss") & "_" & Int(Rnd() * 10000) & ".txt"
    caminhoArquivo = ThisWorkbook.Path & "\" & nomeArquivo
    
    ' Salvar os dados do array em um arquivo de texto
    Dim fileNum As Integer
    fileNum = FreeFile
    
    Open caminhoArquivo For Output As #fileNum
    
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
    
    ' Mostrar mensagem de confirmação
    MsgBox "Dados salvos com sucesso no arquivo: " & nomeArquivo
End Sub

Sub ExemploUso()
    ' Preencher alguns dados de exemplo na planilha
    Dim i As Integer, j As Integer
    
    For i = 1 To 5
        For j = 1 To 3
            Cells(i, j).Value = "Dado_" & i & "_" & j
        Next j
    Next i
    
    ' Chamar a função para armazenar dados em array e salvar em arquivo
    ArmazenarDadosEmArray
End Sub