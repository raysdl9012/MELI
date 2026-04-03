import XCTest
@testable import MeLiExplorer

@MainActor // El ViewModel manipula UI por lo cual usa el MainActor
final class SearchViewModelTests: XCTestCase {

    var viewModel: SearchViewModel!
    var mockRepository: MockProductRepository!

    override func setUp() {
        super.setUp()
        mockRepository = MockProductRepository()
        
        let p1 = Product.mock
        let p2 = Product(id: "2", name: "iPhone 15 Pro Max", price: 1000, imageURL: nil, description: "Apple Phone", category: "Celulares", seller: "Apple", rating: 4.9, reviewCount: 200, stock: 10)
        let p3 = Product(id: "3", name: "Samsung Galaxy S24 Ultra", price: 900, imageURL: nil, description: "Samsung Phone", category: "Celulares", seller: "Samsung", rating: 4.8, reviewCount: 150, stock: 5)
        
        mockRepository.productsToReturn = [p1, p2, p3]
        
        viewModel = SearchViewModel(repository: mockRepository)
    }
    
    // Al ser el load() un Task desatado, usamos sleep de 0.1s para permitir al encolador asíncrono resolver (en apps productivas usaríamos waitForExpectations)
    func testInitializationLoadingState() {
        XCTAssertEqual(viewModel.state, .loading)
    }
    
    func testSearchWithLessThan3Characters_ShowsAllProducts() async throws {
        // Permitimos que la carga inicial ficticia termine
        try await Task.sleep(nanoseconds: 100_000_000)
        
        viewModel.searchQuery = "ip" // Solo 2 letras
        
        if case .results(let products) = viewModel.state {
            XCTAssertEqual(products.count, 3, "Menos de 3 letras debería devolver la lista entera según la lógica de negocio.")
        } else {
            XCTFail("El estado debería estar en .results y encontrar todo")
        }
    }
    
    func testSearchWith3OrMoreCharacters_FiltersCorrectly() async throws {
        try await Task.sleep(nanoseconds: 100_000_000)
        
        viewModel.searchQuery = "S24" // Usamos un término único para evitar duplicados en el mock
        
        if case .results(let products) = viewModel.state {
            XCTAssertEqual(products.count, 1)
            XCTAssertEqual(products.first?.name, "Samsung Galaxy S24 Ultra")
        } else {
            XCTFail("La búsqueda no filtró correctamente ni colocó en results")
        }
    }
    
    func testSearchWithNoMatchingResults_YieldsEmptyState() async throws {
        try await Task.sleep(nanoseconds: 100_000_000)
        
        viewModel.searchQuery = "Motorola" // No existe en nuestro mock repo
        
        if case .empty(let query) = viewModel.state {
            XCTAssertEqual(query, "Motorola", "Debería retornar el query ingresado en el empty state para ser mostrado en pantalla.")
        } else {
            XCTFail("Debería haber caido en Empty state.")
        }
    }
}
