import java.io.FileWriter;
import java.io.IOException;
import java.util.Random;

public class ExceptionToFile {
    public static void main(String[] args) {
        try {
            // Forçando uma exceção de divisão por zero
            int resultado = 10 / 0;
        } catch (ArithmeticException e) {
            System.out.println("Exceção capturada: " + e.getMessage());
            
            // Gerando um nome de arquivo aleatório
            String nomeArquivo = gerarNomeArquivoAleatorio();
            
            // Salvando a mensagem da exceção em um arquivo
            try (FileWriter writer = new FileWriter(nomeArquivo)) {
                writer.write("Exceção capturada: " + e.getClass().getSimpleName() + "\n");
                writer.write("Mensagem: " + e.getMessage() + "\n");
                writer.write("Data e hora: " + java.time.LocalDateTime.now() + "\n");
                
                System.out.println("Exceção salva no arquivo: " + nomeArquivo);
            } catch (IOException ioException) {
                System.err.println("Erro ao escrever no arquivo: " + ioException.getMessage());
            }
        }
    }
    
    private static String gerarNomeArquivoAleatorio() {
        String caracteres = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789";
        StringBuilder nomeArquivo = new StringBuilder();
        Random random = new Random();
        
        // Gerando um nome com 10 caracteres aleatórios
        for (int i = 0; i < 10; i++) {
            nomeArquivo.append(caracteres.charAt(random.nextInt(caracteres.length())));
        }
        
        return nomeArquivo.toString() + ".txt";
    }
}