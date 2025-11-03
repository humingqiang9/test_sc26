import Foundation

/// Protocolo que define la funcionalidad básica para dispositivos conectables
protocol ConnectableDevice {
    /// Nombre del dispositivo
    var name: String { get }
    
    /// Estado de conexión del dispositivo
    var isConnected: Bool { get }
    
    /// Conecta al dispositivo
    /// - Returns: `true` si la conexión fue exitosa, `false` en caso contrario
    func connect() -> Bool
    
    /// Desconecta del dispositivo
    /// - Returns: `true` si la desconexión fue exitosa, `false` en caso contrario
    func disconnect() -> Bool
    
    /// Verifica si el dispositivo está disponible
    /// - Returns: `true` si el dispositivo está disponible, `false` en caso contrario
    func isAvailable() -> Bool
}

/// Ejemplo de implementación del protocolo
class SampleDevice: ConnectableDevice {
    let name: String
    var isConnected: Bool = false
    private var available: Bool = true
    
    init(name: String) {
        self.name = name
    }
    
    func connect() -> Bool {
        if isAvailable() {
            isConnected = true
            print("Conectado al dispositivo: \(name)")
            return true
        }
        return false
    }
    
    func disconnect() -> Bool {
        isConnected = false
        print("Desconectado del dispositivo: \(name)")
        return true
    }
    
    func isAvailable() -> Bool {
        return available
    }
}