/**
 * Classe selada para representar diferentes estados
 */
sealed class Estado {
    object Carregando : Estado()
    object Sucesso : Estado()
    object Erro : Estado()
    
    // Estado com dados associados
    data class ComDado(val dado: String) : Estado()
    
    // Estado com múltiplos dados
    data class ComMultiplosDados(val mensagem: String, val codigo: Int) : Estado()
}

// Exemplo de uso com when
fun exibirEstado(estado: Estado) {
    when (estado) {
        is Estado.Carregando -> println("Carregando...")
        is Estado.Sucesso -> println("Operação bem-sucedida!")
        is Estado.Erro -> println("Ocorreu um erro!")
        is Estado.ComDado -> println("Dado recebido: ${estado.dado}")
        is Estado.ComMultiplosDados -> println("Mensagem: ${estado.mensagem}, Código: ${estado.codigo}")
    }
}