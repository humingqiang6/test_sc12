import Foundation

// Protocolo para dispositivos conectables
protocol Conectable {
    var nombre: String { get set }
    var estado: EstadoConexion { get set }
    
    // Métodos básicos de conexión
    func conectar() throws
    func desconectar()
    func obtenerInformacion() -> [String: Any]
}

// Estado de la conexión
enum EstadoConexion {
    case desconectado
    case conectando
    case conectado
    case error(String)
}

// Extensiones por defecto
extension Conectable {
    func obtenerInformacion() -> [String: Any] {
        return [
            "nombre": self.nombre,
            "estado": "\(self.estado)",
            "tipo": type(of: self).description()
        ]
    }
}

// Protocolo específico para dispositivos IoT
protocol DispositivoIoT: Conectable {
    var idDispositivo: String { get set }
    var macAddress: String { get set }
    
    func enviarDatos(_ datos: Data) throws
    func recibirDatos() throws -> Data
    func actualizarFirmware(_ url: URL) throws
}

// Implementación básica
class DispositivoGenerico: Conectable {
    var nombre: String
    var estado: EstadoConexion
    
    init(nombre: String) {
        self.nombre = nombre
        self.estado = .desconectado
    }
    
    func conectar() throws {
        guard estado != .conectado else {
            throw NSError(domain: "ConectableError", code: 1, userInfo: [
                NSLocalizedDescriptionKey: "El dispositivo ya está conectado"
            ])
        }
        
        estado = .conectando
        
        // Simulación de proceso de conexión
        try simulacionConexion()
        
        estado = .conectado
        print("✓ \(nombre) conectado exitosamente")
    }
    
    func desconectar() {
        guard estado == .conectado else {
            print("⚠ \(nombre) no estaba conectado")
            return
        }
        
        estado = .desconectado
        print("✗ \(nombre) desconectado")
    }
    
    private func simulacionConexion() throws {
        // Aquí iría la lógica real de conexión
        Thread.sleep(forTimeInterval: Double.random(in: 0.5...2.0))
    }
}

// Ejemplo de uso
class Termostato: DispositivoIoT {
    var nombre: String
    var idDispositivo: String
    var macAddress: String
    var temperaturaActual: Double
    var temperaturaObjetivo: Double
    var estado: EstadoConexion
    
    init(nombre: String, idDispositivo: String, macAddress: String) {
        self.nombre = nombre
        self.idDispositivo = idDispositivo
        self.macAddress = macAddress
        self.temperaturaActual = 20.0
        self.temperaturaObjetivo = 22.0
        self.estado = .desconectado
    }
    
    func enviarDatos(_ datos: Data) throws {
        guard estado == .conectado else {
            throw NSError(domain: "DispositivoIoTError", code: 2, userInfo: [
                NSLocalizedDescriptionKey: "Dispositivo no conectado"
            ])
        }
        print("📡 Enviando datos desde \(nombre): \(datos.count) bytes")
    }
    
    func recibirDatos() throws -> Data {
        guard estado == .conectado else {
            throw NSError(domain: "DispositivoIoTError", code: 3, userInfo: [
                NSLocalizedDescriptionKey: "Dispositivo no conectado"
            ])
        }
        let mensaje = "TEMP:\(temperaturaActual),OBJ:\(temperaturaObjetivo)"
        return mensaje.data(using: .utf8)!
    }
    
    func actualizarFirmware(_ url: URL) throws {
        guard estado == .conectado else {
            throw NSError(domain: "DispositivoIoTError", code: 4, userInfo: [
                NSLocalizedDescriptionKey: "Dispositivo no conectado"
            ])
        }
        print("🔄 Actualizando firmware de \(nombre) desde \(url)")
    }
}

// Crear instancia y probar
let termostato = Termostato(
    nombre: "Termostato Sala",
    idDispositivo: "TH-001-SALA",
    macAddress: "AA:BB:CC:DD:EE:FF"
)

do {
    try termostato.conectar()
    
    // Enviar datos
    let datos = "SENSOR:TEMP:22.5".data(using: .utf8)!
    try termostato.enviarDatos(datos)
    
    // Recibir datos
    let recibidos = try termostato.recibirDatos()
    print("📥 Datos recibidos: \(String(data: recibidos, encoding: .utf8)!)")
    
    termostato.desconectar()
} catch {
    print("❌ Error: \(error.localizedDescription)")
}