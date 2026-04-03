import SwiftUI
import SwiftData

/// Punto de entrada de la aplicación MeLi Explorer.
@main
struct MeLiExplorerApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        // Configuración de SwiftData para guardar los productos.
        // Se inyectará el contenedor en el environment automáticamente.
        .modelContainer(for: SavedProduct.self)
    }
}
