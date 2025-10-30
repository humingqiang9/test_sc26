import System.Random

-- Gera um nome de arquivo aleatório baseado em número aleatório
generateRandomFileName :: IO String
generateRandomFileName = do
    -- Gera um número aleatório para o nome do arquivo
    randomNum1 <- randomRIO (10000, 99999) :: IO Int
    randomNum2 <- randomRIO (10000, 99999) :: IO Int
    return $ "output_" ++ show randomNum1 ++ "_" ++ show randomNum2 ++ ".txt"

-- Função principal
main :: IO ()
main = do
    putStrLn "Digite seu texto (pressione Ctrl+D ou Ctrl+Z para finalizar):"
    
    -- Lê múltiplas linhas de entrada do usuário
    userInput <- getContents
    
    -- Gera nome aleatório para o arquivo
    fileName <- generateRandomFileName
    
    -- Escreve a entrada no arquivo
    writeFile fileName userInput
    
    putStrLn $ "Texto salvo no arquivo: " ++ fileName