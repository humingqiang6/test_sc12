/**
 * Sealed class to represent different states in the application
 */
sealed class State {
    object Loading : State()
    object Success : State()
    object Error : State()
    data class Data(val message: String) : State()
}

// Example usage
fun main() {
    val state: State = State.Loading
    
    when (state) {
        is State.Loading -> println("Loading...")
        is State.Success -> println("Success!")
        is State.Error -> println("Error occurred!")
        is State.Data -> println("Data: ${state.message}")
    }
}