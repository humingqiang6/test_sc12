// Ejemplo de uso del tipo Option en F# para manejar valores nulos

// Definir una función que puede devolver un valor o nada
let divide x y =
    if y <> 0 then
        Some (x / y)
    else
        None

// Usar el tipo Option para manejar posibles valores nulos
let safeStringLength (str: string option) =
    match str with
    | Some s -> s.Length
    | None -> 0

// Ejemplo de uso
let result1 = divide 10 2  // Devuelve Some 5
let result2 = divide 10 0  // Devuelve None

printfn "Resultado 1: %A" result1  // Imprime: Some 5
printfn "Resultado 2: %A" result2  // Imprime: None

let length1 = safeStringLength (Some "Hola")
let length2 = safeStringLength None

printfn "Longitud 1: %d" length1  // Imprime: 4
printfn "Longitud 2: %d" length2  // Imprime: 0

// Ejemplo con una lista de opciones
let numbers = [Some 1; None; Some 3; Some 4; None; Some 6]

// Filtrar solo los valores que no son None y sumarlos
let sumOfSome = 
    numbers
    |> List.choose id  // Esto elimina los None y extrae los Some
    |> List.sum

printfn "Suma de valores Some: %d" sumOfSome  // Imprime: 14