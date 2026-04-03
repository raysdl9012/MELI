import Foundation
import SwiftData

/// Clase responsable de manejar la lógica de persistencia de SwiftData para los productos guardados.
class SavedProductStore {
    
    /// Guarda un producto en el context si no está guardado previamente.
    func save(_ product: Product, context: ModelContext) {
        if isSaved(product, context: context) { return } // Protección contra duplicados
        
        let savedProduct = SavedProduct(from: product)
        context.insert(savedProduct)
    }
    
    /// Elimina un producto del contexto.
    func delete(_ product: Product, context: ModelContext) {
        let id = product.id
        let descriptor = FetchDescriptor<SavedProduct>(predicate: #Predicate { $0.id == id })
        
        do {
            if let toDelete = try context.fetch(descriptor).first {
                context.delete(toDelete)
            }
        } catch {
            print("Error deleting product from SwiftData: \(error)")
        }
    }
    
    /// Verifica si un producto ya se encuentra persistido en el contexto de SwiftData.
    func isSaved(_ product: Product, context: ModelContext) -> Bool {
        let id = product.id
        let descriptor = FetchDescriptor<SavedProduct>(predicate: #Predicate { $0.id == id })
        do {
            let count = try context.fetchCount(descriptor)
            return count > 0
        } catch {
            print("Error checking isSaved from SwiftData: \(error)")
            return false
        }
    }
}
