module Main where

import System.Random
import Data.List (intercalate)

-- Función de orden superior que aplica una función a una lista y guarda el resultado en un archivo con nombre aleatorio
applyAndSave :: (Show a, Show b) => (a -> b) -> [a] -> IO ()
applyAndSave f xs = do
    -- Generar un nombre de archivo aleatorio
    randomName <- generateRandomName
    let fileName = "output_" ++ randomName ++ ".txt"
    
    -- Aplicar la función a la lista
    let result = map f xs
    
    -- Guardar el resultado en el archivo
    writeFile fileName (intercalate ", " (map show result))
    putStrLn $ "Resultado guardado en: " ++ fileName

-- Genera un nombre aleatorio de 8 caracteres
generateRandomName :: IO String
generateRandomName = do
    gen <- getStdGen
    let (randomValues, newGen) = splitRandoms gen
    let name = take 8 $ map randomChar randomValues
    setStdGen newGen
    return name
  where
    randomChar n = ['a'..'z'] !! (n `mod` 26)
    splitRandoms g = let (vals, g') = splitRandoms' [] g in (vals, g')
    splitRandoms' acc g = 
        let (n, g') = randomR (0, 25) g
        in if length acc >= 8
           then (acc, g)
           else splitRandoms' (n:acc) g'

-- Ejemplo de uso
main :: IO ()
main = do
    putStrLn "Aplicando función de cuadrados a [1,2,3,4,5] y guardando en archivo aleatorio..."
    applyAndSave (^2) [1,2,3,4,5]
    
    putStrLn "Aplicando función de duplicación a [\"hello\",\"world\"] y guardando en archivo aleatorio..."
    applyAndSave (\x -> x ++ x) ["hello", "world"]