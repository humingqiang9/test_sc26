/**
 * Classe selada para representar diferentes estados
 */
sealed class Estado {
    object Carregando : Estado()
    object Sucesso : Estado()
    object Erro : Estado()
    
    data class ComMensagem(val mensagem: String) : Estado()
    data class ComDados<T>(val dados: T) : Estado()
}

// Exemplo de uso
fun main() {
    val estado: Estado = Estado.Sucesso
    
    when (estado) {
        is Estado.Carregando -> println("Estado de carregamento")
        is Estado.Sucesso -> println("Operação bem sucedida")
        is Estado.Erro -> println("Ocorreu um erro")
        is Estado.ComMensagem -> println("Mensagem: ${estado.mensagem}")
        is Estado.ComDados<*> -> println("Dados recebidos")
    }
}