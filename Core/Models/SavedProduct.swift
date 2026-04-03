import Foundation
import SwiftData

/// Modelo de base de datos para almacenar los productos guardados.
@Model
class SavedProduct {
    @Attribute(.unique) var id: String
    var name: String
    var price: Double
    var imageURL: String?
    var productDescription: String
    var category: String
    var seller: String
    var rating: Double
    var reviewCount: Int
    var stock: Int
    var savedAt: Date
    
    init(id: String, name: String, price: Double, imageURL: String?, productDescription: String, category: String, seller: String, rating: Double, reviewCount: Int, stock: Int, savedAt: Date = Date()) {
        self.id = id
        self.name = name
        self.price = price
        self.imageURL = imageURL
        self.productDescription = productDescription
        self.category = category
        self.seller = seller
        self.rating = rating
        self.reviewCount = reviewCount
        self.stock = stock
        self.savedAt = savedAt
    }
    
    /// Inicializador de conveniencia para convertir un Product del dominio en un SavedProduct
    convenience init(from product: Product) {
        self.init(
            id: product.id,
            name: product.name,
            price: product.price,
            imageURL: product.imageURL,
            productDescription: product.description,
            category: product.category,
            seller: product.seller,
            rating: product.rating,
            reviewCount: product.reviewCount,
            stock: product.stock,
            savedAt: Date()
        )
    }
}
