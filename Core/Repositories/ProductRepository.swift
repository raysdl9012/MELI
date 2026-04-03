import Foundation

/// Protocolo que define el acceso a los datos de productos.
/// Sirve como abstracción para permitir inyección de dependencias y testing.
protocol ProductRepository {
    /// Obtiene todos los productos disponibles de forma asíncrona.
    func fetchAll() async throws -> [Product]
}
