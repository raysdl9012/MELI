import Foundation
import SwiftData
import Observation

@Observable
class DetailViewModel {
    let product: Product
    var isSaved: Bool
    
    // El store que gestionará la subida a SwiftData
    private let store = SavedProductStore()
    
    init(product: Product, context: ModelContext) {
        self.product = product
        self.isSaved = store.isSaved(product, context: context)
    }
    
    func toggleSave(context: ModelContext) {
        if isSaved {
            store.delete(product, context: context)
            isSaved = false
        } else {
            store.save(product, context: context)
            isSaved = true
        }
    }
}
