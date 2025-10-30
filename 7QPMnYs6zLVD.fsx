// Função F# com pipeline para processar dados
let processData data =
    data
    |> List.filter (fun x -> x > 0)  // Filtra números positivos
    |> List.map (fun x -> x * x)     // Eleva ao quadrado
    |> List.sort                     // Ordena
    |> List.rev                      // Inverte a ordem
    |> List.take 5                   // Pega os 5 primeiros elementos

// Exemplo de uso
let sampleData = [-2; 5; -1; 8; 3; 0; 9; -5; 12; 4]
let result = processData sampleData

// Imprime o resultado
printfn "Dados originais: %A" sampleData
printfn "Dados processados: %A" result

// Salva o resultado em um arquivo
let outputFile = "processed_data_output.txt"
System.IO.File.WriteAllText(outputFile, sprintf "Dados originais: %A\r\nDados processados: %A" sampleData result)
printfn "Resultado salvo em %s" outputFile