import SwiftUI

struct ProductCardView: View {
    let product: Product
    @Environment(\.colorScheme) var colorScheme
    
    var body: some View {
        HStack(spacing: AppDesign.space3) {
            // Image
            AsyncImage(url: URL(string: product.imageURL ?? "")) { phase in
                switch phase {
                case .empty:
                    Rectangle()
                        .fill(Color.appSurfaceContainerLow)
                        .overlay {
                            ProgressView()
                        }
                case .success(let image):
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                case .failure(_):
                    Rectangle()
                        .fill(Color.appSurfaceContainerLow)
                        .overlay {
                            Image(systemName: "photo.badge.exclamationmark")
                                .foregroundColor(.appOnSurfaceVariant)
                        }
                @unknown default:
                    EmptyView()
                }
            }
            .frame(width: 80, height: 80)
            .clipShape(RoundedRectangle(cornerRadius: AppDesign.radiusLg))
            
            // Text Info
            VStack(alignment: .leading, spacing: AppDesign.space1) {
                Text(product.name)
                    .font(Font.appTitleMd)
                    .foregroundColor(.appOnBackground)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)
                
                Text("\(product.category) • \(product.seller)")
                    .font(Font.appBodySm)
                    .foregroundColor(.appOnSurfaceVariant)
                    .lineLimit(1)
                
                // Formateo de precio básico, idealmente usado NumberFormatter nativo
                Text("$\(Int(product.price))")
                    .font(Font.appPriceLg)
                    .foregroundColor(.appOnBackground)
                    .padding(.top, AppDesign.space1)
            }
            Spacer()
        }
        .padding(AppDesign.space4)
        .background(Color.appSurfaceContainerLowest)
        .clipShape(RoundedRectangle(cornerRadius: AppDesign.radiusLg))
        .overlay(
            RoundedRectangle(cornerRadius: AppDesign.radiusLg)
                .stroke(colorScheme == .dark ? Color.white.opacity(0.15) : Color.clear, lineWidth: 1) // The Ghost Border
        )
        // La single-layer shadow sugerida por el design system.
        .shadow(color: Color.black.opacity(0.06), radius: 8, x: 0, y: 2)
    }
}

#Preview {
    ProductCardView(product: Product.mock)
        .padding()
        .background(Color.appSurfaceContainerLow)
}
