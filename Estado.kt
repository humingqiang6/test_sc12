/**
 * Classe selada para representar diferentes estados
 */
sealed class Estado {
    object Carregando : Estado()
    object Sucesso : Estado()
    object Erro : Estado()
    
    // Classe para estado com dados
    data class ComDados<T>(val dados: T) : Estado()
    
    // Classe para estado com erro específico
    data class ComErro(val mensagem: String) : Estado()
}