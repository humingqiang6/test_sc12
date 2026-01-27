{-# LANGUAGE OverloadedStrings #-}

import System.Random (randomRIO)
import Data.List (intercalate)
import Control.Monad (replicateM)

-- Gera uma string aleatória de caracteres alfanuméricos
generateRandomString :: Int -> IO String
generateRandomString n = replicateM n randomChar
  where
    randomChar = do
      r <- randomRIO (0, 61)
      return $ "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz" !! r

-- Função principal
main :: IO ()
main = do
  putStrLn "Digite o conteúdo que deseja salvar:"
  content <- getLine
  
  -- Gera um nome de arquivo aleatório com extensão .txt
  randomName <- generateRandomString 10
  let fileName = randomName ++ ".txt"
  
  -- Salva o conteúdo no arquivo
  writeFile fileName content
  
  putStrLn $ "\nConteúdo salvo com sucesso!"
  putStrLn $ "Nome do arquivo: " ++ fileName
  putStrLn $ "Conteúdo salvo: " ++ content