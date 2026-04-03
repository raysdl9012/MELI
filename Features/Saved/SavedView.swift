import SwiftUI
import SwiftData

struct SavedView: View {
    @Query(sort: \SavedProduct.savedAt, order: .reverse) private var savedProducts: [SavedProduct]
    @Environment(\.modelContext) private var context
    @State private var viewModel = SavedViewModel()
    
    var body: some View {
        ZStack {
            Color.appSurfaceContainerLow.ignoresSafeArea()
            
            if savedProducts.isEmpty {
                EmptyStateView(
                    systemImage: "bookmark.slash",
                    title: "Aún no guardaste nada",
                    subtitle: "Los productos que marques para más tarde aparecerán aquí."
                )
            } else {
                VStack(alignment: .leading, spacing: 0) {
                    
                    // Header editorial
                    VStack(alignment: .leading, spacing: AppDesign.space2) {
                        Text("Tu Selección")
                            .font(Font.appDisplayMd)
                            .foregroundColor(.appOnBackground)
                        Text("\(savedProducts.count) artículos guardados para más tarde.")
                            .font(Font.appBodyMd)
                            .foregroundColor(.appOnSurfaceVariant)
                    }
                    .padding(.horizontal, AppDesign.space4)
                    .padding(.bottom, AppDesign.space6)
                    .padding(.top, AppDesign.space4)
                    
                    List {
                        ForEach(savedProducts) { savedProduct in
                            let product = savedProduct.toProduct()
                            
                            ZStack {
                                ProductCardView(product: product)
                                    // Acento de color izquierdo pedido en el prompt
                                    .overlay(
                                        Rectangle()
                                            .fill(Color.appPrimary)
                                            .frame(width: 3)
                                            .frame(maxWidth: .infinity, alignment: .leading),
                                        alignment: .leading
                                    )
                                    .clipShape(RoundedRectangle(cornerRadius: AppDesign.radiusLg)) // Re-clip para no perder bordes
                                    // Ícono bookmark en la tarjeta
                                    .overlay(
                                        Image(systemName: "bookmark.fill")
                                            .foregroundColor(.appPrimary)
                                            .padding(AppDesign.space3),
                                        alignment: .topTrailing
                                    )
                                
                                // Ocultar NavigationLink row native chevron
                                NavigationLink(value: product) {
                                    EmptyView()
                                }
                                .opacity(0)
                            }
                            .listRowBackground(Color.clear)
                            .listRowSeparator(.hidden)
                            .listRowInsets(EdgeInsets(top: 0, leading: AppDesign.space4, bottom: AppDesign.space5, trailing: AppDesign.space4))
                        }
                        .onDelete(perform: deleteItems)
                    }
                    .listStyle(.plain) // Borra estilos de celda por default
                }
            }
        }
        .navigationTitle("")
        .navigationBarTitleDisplayMode(.inline)
    }
    
    private func deleteItems(offsets: IndexSet) {
        for index in offsets {
            let product = savedProducts[index].toProduct()
            viewModel.delete(product, from: context)
        }
    }
}

// Transformador requerido por el prompt para reconvertir de DB al Dominio
extension SavedProduct {
    func toProduct() -> Product {
        Product(
            id: id,
            name: name,
            price: price,
            imageURL: imageURL,
            description: productDescription,
            category: category,
            seller: seller,
            rating: rating,
            reviewCount: reviewCount,
            stock: stock
        )
    }
}

#Preview {
    NavigationStack {
        SavedView()
    }
}
