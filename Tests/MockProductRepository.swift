import Foundation
@testable import MeLiExplorer

// Mock de nuestro repositorio para pruebas que no requieran sistema de archivos
class MockProductRepository: ProductRepository {
    var productsToReturn: [Product] = []
    var shouldFail = false
    
    func fetchAll() async throws -> [Product] {
        // Simulamos retardo mínimo asíncrono
        try await Task.sleep(nanoseconds: 10_000)
        
        if shouldFail {
            throw NSError(domain: "TestError", code: 404, userInfo: nil)
        }
        return productsToReturn
    }
}
