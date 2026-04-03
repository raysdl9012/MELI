import SwiftUI

struct SearchView: View {
    @State private var viewModel = SearchViewModel()
    
    var body: some View {
        ZStack {
            // Fondo general de la vista de Search (AppSurfaceContainerLow - NO es blanco puro)
            Color.appSurfaceContainerLow.ignoresSafeArea()
            
            VStack(alignment: .leading, spacing: 0) {
                // Header editorial
                VStack(alignment: .leading, spacing: AppDesign.space1) {
                    Text("RESULTADOS")
                        .font(Font.appLabelMd)
                        .foregroundColor(.appPrimary)
                        .kerning(0.6) // ALL CAPS y Letter spacing +5% approx
                    
                    Text("Selección Curada")
                        .font(Font.appHeadlineSm)
                        .foregroundColor(.appOnBackground)
                }
                .padding(.horizontal, AppDesign.space4)
                .padding(.bottom, AppDesign.space6)
                .padding(.top, AppDesign.space4)
                
                // Mapeo del estado de UI
                switch viewModel.state {
                case .loading:
                    Spacer()
                    ProgressView()
                        .frame(maxWidth: .infinity, alignment: .center)
                    Spacer()
                    
                case .error(let message):
                    Spacer()
                    Text("Error: \(message)")
                        .foregroundColor(.appTertiary)
                        .frame(maxWidth: .infinity, alignment: .center)
                        .padding()
                    Spacer()
                    
                case .empty(let query):
                    Spacer()
                    VStack(spacing: AppDesign.space3) {
                        Image(systemName: "magnifyingglass")
                            .font(.system(size: 40))
                            .foregroundColor(.appOnSurfaceVariant)
                        Text("No encontramos resultados para\n'\(query)'")
                            .font(Font.appBodyMd)
                            .foregroundColor(.appOnSurfaceVariant)
                            .multilineTextAlignment(.center)
                    }
                    .frame(maxWidth: .infinity, alignment: .center)
                    Spacer()
                    
                case .results(let products):
                    ScrollView {
                        LazyVStack(spacing: AppDesign.space3) {
                            ForEach(products) { product in
                                NavigationLink(value: product) {
                                    ProductCardView(product: product)
                                }
                                .buttonStyle(PlainButtonStyle()) // Evitamos el tint blue the NavigationLink
                            }
                        }
                        .padding(.horizontal, AppDesign.space4)
                        .padding(.bottom, AppDesign.space6)
                    }
                }
            }
        }
        .navigationTitle("MeLi Explorer")
        .navigationBarTitleDisplayMode(.inline)
        // Toolbar background transparency "Glassmorphism"
        .toolbarBackground(.hidden, for: .navigationBar)
        .background(
            GeometryReader { geometry in
                Rectangle()
                    .fill(Color.appSurface.opacity(0.8))
                    .frame(height: geometry.safeAreaInsets.top)
                    .background(.ultraThinMaterial)
                    .ignoresSafeArea()
            },
            alignment: .top
        )
        // Búsqueda integrada
        .searchable(text: $viewModel.searchQuery, prompt: "Buscar en MeLi Explorer")
        // Botón de Bookmarks en Toolbar
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                NavigationLink(value: SavedDestination.list) {
                    Image(systemName: "bookmark")
                        .renderingMode(.template)
                        .foregroundColor(.appPrimary)
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        // En preview correrá con el JSONMockRepository por defecto de su inicializador
        SearchView()
    }
}
