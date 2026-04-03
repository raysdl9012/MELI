import XCTest
import SwiftData
@testable import MeLiExplorer

@MainActor
final class DetailViewModelTests: XCTestCase {

    var context: ModelContext!
    var container: ModelContainer!
    var viewModel: DetailViewModel!

    override func setUpWithError() throws {
        // Magia negra de SwiftData: usar base temporal en memoria
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        container = try ModelContainer(for: SavedProduct.self, configurations: config)
        context = ModelContext(container)
        
        let product = Product.mock
        viewModel = DetailViewModel(product: product, context: context)
    }

    func testInitialStateIsNotSaved() {
        XCTAssertFalse(viewModel.isSaved, "Debería iniciar con isSaved = false")
    }

    func testToggleSave_AddsProductToDatabase() throws {
        viewModel.toggleSave(context: context)
        
        XCTAssertTrue(viewModel.isSaved, "Al apretar Save, la propiedad observada debe volverse True")
        
        let descriptor = FetchDescriptor<SavedProduct>()
        let dbRows = try context.fetch(descriptor)
        
        XCTAssertEqual(dbRows.count, 1, "Debería persistir exactamente 1 fila en la DB (en memoria)")
        XCTAssertEqual(dbRows.first?.id, Product.mock.id)
    }

    func testToggleSave_DeletesProductWhenAlreadySaved() throws {
        // Step 1: Guardamos
        viewModel.toggleSave(context: context)
        XCTAssertTrue(viewModel.isSaved)
        
        // Step 2: Hacemos dismiss/quitar
        viewModel.toggleSave(context: context)
        XCTAssertFalse(viewModel.isSaved)
        
        let descriptor = FetchDescriptor<SavedProduct>()
        let dbRows = try context.fetch(descriptor)
        
        XCTAssertEqual(dbRows.count, 0, "Debería haber borrado el registro correctamente de la base de datos")
    }
}
