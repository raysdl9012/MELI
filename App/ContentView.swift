import SwiftUI
import SwiftData

// MARK: - Navigation Destinations

/// Enum para navegar a la pantalla de productos guardados ("Saved") sin necesidad de pasar datos extra.
enum SavedDestination: Hashable {
    case list
}

/// Vista principal que maneja la estructura de navegación raíz (NavigationStack).
struct ContentView: View {
    var body: some View {
        NavigationStack {
            // SearchView es la nueva raíz e inyecta la cabecera / barra principal.
            SearchView()
            
            // NavigationDestination para el modelo Product (Detail visual)
            .navigationDestination(for: Product.self) { product in
                DetailView(product: product)
            }
            // NavigationDestination para la vista de guardados
            .navigationDestination(for: SavedDestination.self) { destination in
                switch destination {
                case .list:
                    SavedView()
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
