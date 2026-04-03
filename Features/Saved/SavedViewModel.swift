import Foundation
import SwiftData
import Observation

@Observable
class SavedViewModel {
    private let store = SavedProductStore()
    
    func delete(_ product: Product, from context: ModelContext) {
        store.delete(product, context: context)
    }
}
