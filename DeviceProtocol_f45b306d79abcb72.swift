import Foundation

/// Protocolo para dispositivos que pueden conectarse
protocol ConnectableDevice {
    /// Estado de conexión del dispositivo
    var isConnected: Bool { get }
    
    /// Nombre del dispositivo
    var name: String { get }
    
    /// Conecta al dispositivo
    /// - Returns: Booleano indicando si la conexión fue exitosa
    func connect() -> Bool
    
    /// Desconecta del dispositivo
    /// - Returns: Booleano indicando si la desconexión fue exitosa
    func disconnect() -> Bool
    
    /// Verifica si el dispositivo está disponible
    /// - Returns: Booleano indicando si el dispositivo está disponible
    func isAvailable() -> Bool
}

// Ejemplo de implementación
class BluetoothDevice: ConnectableDevice {
    var isConnected: Bool = false
    let name: String
    
    init(name: String) {
        self.name = name
    }
    
    func connect() -> Bool {
        // Lógica de conexión
        print("Conectando al dispositivo \(name)...")
        isConnected = true
        return isConnected
    }
    
    func disconnect() -> Bool {
        // Lógica de desconexión
        print("Desconectando del dispositivo \(name)...")
        isConnected = false
        return !isConnected
    }
    
    func isAvailable() -> Bool {
        // Lógica para verificar disponibilidad
        return true
    }
}