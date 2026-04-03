import Foundation

/// Modelo principal del dominio que representa un producto del catálogo.
struct Product: Identifiable, Codable, Hashable {
    let id: String
    let name: String
    let price: Double
    let imageURL: String?
    let description: String
    let category: String
    let seller: String
    let rating: Double
    let reviewCount: Int
    let stock: Int
}

extension Product {
    /// Mock estático para usar en previews y tests
    static var mock: Product {
        Product(
            id: "MLA001",
            name: "iPhone 15 Pro 256GB - Titanio Natural",
            price: 2499990.0,
            imageURL: "https://picsum.photos/seed/iphone15/800/800",
            description: "El iPhone 15 Pro es el primer iPhone diseñado con calidad aeroespacial, usando la misma aleación que las naves enviadas a Marte. Cuenta con un chip A17 Pro superpotente, diseño de titanio resistente y cámara de 48 MP.",
            category: "Celulares",
            seller: "TiendaApple Oficial",
            rating: 4.9,
            reviewCount: 342,
            stock: 15
        )
    }
}
