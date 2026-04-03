import Foundation

/// Errores específicos para el repositorio de productos
enum ProductRepositoryError: Error, LocalizedError {
    case fileNotFound
    case decodingFailed(Error)
    
    var errorDescription: String? {
        switch self {
        case .fileNotFound:
            return "No se pudo encontrar el archivo de productos."
        case .decodingFailed(let error):
            return "Error al decodificar los datos: \(error.localizedDescription)"
        }
    }
}

/// Implementación del repositorio de productos que carga los datos desde un archivo JSON local en el Bundle.
struct JSONProductRepository: ProductRepository {
    
    func fetchAll() async throws -> [Product] {
        // Obtenemos la URL del archivo JSON dentro del bundle principal
        guard let url = Bundle.main.url(forResource: "products", withExtension: "json") else {
            throw ProductRepositoryError.fileNotFound
        }
        
        do {
            let data = try Data(contentsOf: url)
            let decoder = JSONDecoder()
            let products = try decoder.decode([Product].self, from: data)
            return products
        } catch {
            throw ProductRepositoryError.decodingFailed(error)
        }
    }
}
