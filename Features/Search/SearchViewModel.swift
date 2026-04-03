import Foundation
import Observation

enum SearchViewState: Equatable {
    case loading
    case results([Product])
    case empty(query: String)
    case error(message: String)
}

@Observable
class SearchViewModel {
    var state: SearchViewState = .loading
    
    var searchQuery: String = "" {
        didSet {
            filterProducts()
        }
    }
    
    private let repository: ProductRepository
    private var allProducts: [Product] = []
    
    init(repository: ProductRepository = JSONProductRepository()) {
        self.repository = repository
        Task {
            await loadProducts()
        }
    }
    
    @MainActor
    private func loadProducts() async {
        state = .loading
        do {
            allProducts = try await repository.fetchAll()
            filterProducts()
        } catch {
            state = .error(message: error.localizedDescription)
        }
    }
    
    private func filterProducts() {
        if searchQuery.count >= 3 {
            let filtered = allProducts.filter {
                $0.name.localizedCaseInsensitiveContains(searchQuery)
            }
            state = filtered.isEmpty ? .empty(query: searchQuery) : .results(filtered)
        } else {
            state = allProducts.isEmpty ? .loading : .results(allProducts)
        }
    }
}
