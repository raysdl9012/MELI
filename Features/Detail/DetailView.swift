import SwiftUI
import SwiftData

struct DetailView: View {
    let product: Product
    @Environment(\.modelContext) private var context
    @State private var viewModel: DetailViewModel?
    
    var body: some View {
        Group {
            if let vm = viewModel {
                ScrollView {
                    VStack(alignment: .leading, spacing: 0) {
                        heroImage
                        
                        VStack(alignment: .leading, spacing: AppDesign.space4) {
                            headerSection
                            priceAndRatingSection
                            infoCardsSection
                            descriptionSection
                            sellerSection
                            Spacer().frame(height: AppDesign.space8)
                        }
                        .padding(AppDesign.space4)
                    }
                }
                .navigationBarTitleDisplayMode(.inline)
                .safeAreaInset(edge: .bottom) {
                    floatingBottomBar(for: vm)
                }
            } else {
                ProgressView()
                    .onAppear {
                        viewModel = DetailViewModel(product: product, context: context)
                    }
            }
        }
        .background(Color.appSurface)
    }
    
    // MARK: - Subviews
    
    @ViewBuilder
    private var heroImage: some View {
        AsyncImage(url: URL(string: product.imageURL ?? "")) { phase in
            switch phase {
            case .empty:
                Rectangle()
                    .fill(Color.appSurfaceContainerLow)
                    .aspectRatio(16/9, contentMode: .fill)
                    .overlay(ProgressView())
            case .success(let image):
                image
                    .resizable()
                    .aspectRatio(16/9, contentMode: .fill)
            case .failure(_):
                Rectangle()
                    .fill(Color.appSurfaceContainerLow)
                    .aspectRatio(16/9, contentMode: .fill)
                    .overlay(Image(systemName: "photo.badge.exclamationmark").foregroundColor(.appOnSurfaceVariant))
            @unknown default:
                EmptyView()
            }
        }
        .clipped()
    }
    
    @ViewBuilder
    private var headerSection: some View {
        HStack(spacing: AppDesign.space2) {
            Text("TOP RATED")
                .font(Font.appLabelSm)
                .kerning(0.6)
                .padding(.vertical, AppDesign.space1)
                .padding(.horizontal, AppDesign.space2)
                .background(Color.appSurfaceContainerLow)
                .foregroundColor(.appPrimary)
                .cornerRadius(AppDesign.radiusSm)
            
            Text("\(product.category.uppercased()) • \(product.seller.uppercased())")
                .font(Font.appLabelSm)
                .foregroundColor(.appOnSurfaceVariant)
        }
        
        Text(product.name)
            .font(Font.appHeadlineSm)
            .foregroundColor(.appOnBackground)
    }
    
    @ViewBuilder
    private var priceAndRatingSection: some View {
        HStack(alignment: .center, spacing: AppDesign.space3) {
            Text("$\(Int(product.price))")
                .font(Font.appPriceHero)
                .foregroundColor(.appOnBackground)
            
            Text("15% OFF")
                .font(Font.appLabelSm)
                .padding(.vertical, AppDesign.space1)
                .padding(.horizontal, AppDesign.space2)
                .background(Color.appPrimaryContainer)
                .foregroundColor(.white)
                .cornerRadius(AppDesign.radiusSm)
        }
        
        HStack(spacing: AppDesign.space1) {
            Image(systemName: "star.fill")
                .foregroundColor(.yellow)
            Text(String(format: "%.1f", product.rating))
                .font(Font.appTitleMd)
                .foregroundColor(.appOnBackground)
            Text("(\(product.reviewCount) opiniones)")
                .font(Font.appBodySm)
                .foregroundColor(.appOnSurfaceVariant)
        }
    }
    
    @ViewBuilder
    private var infoCardsSection: some View {
        HStack(spacing: AppDesign.space3) {
            VStack(alignment: .leading, spacing: AppDesign.space1) {
                Image(systemName: "cube.box.fill")
                    .foregroundColor(.appPrimary)
                Text("Stock local")
                    .font(Font.appBodySm)
                    .foregroundColor(.appOnBackground)
                Text("\(product.stock) disp.")
                    .font(Font.appLabelMd)
                    .foregroundColor(.appOnSurfaceVariant)
            }
            .padding(AppDesign.space3)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color.appSurfaceContainerLow)
            .cornerRadius(AppDesign.radiusLg)
            
            VStack(alignment: .leading, spacing: AppDesign.space1) {
                Image(systemName: "truck.box.fill")
                    .foregroundColor(.appPrimary)
                Text("Envío gratis")
                    .font(Font.appBodySm)
                    .foregroundColor(.appOnBackground)
                Text("Llega mañana")
                    .font(Font.appLabelMd)
                    .foregroundColor(.appTertiary)
            }
            .padding(AppDesign.space3)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color.appSurfaceContainerLow)
            .cornerRadius(AppDesign.radiusLg)
        }
    }
    
    @ViewBuilder
    private var descriptionSection: some View {
        VStack(alignment: .leading, spacing: AppDesign.space2) {
            Text("Descripción")
                .font(Font.appTitleMd)
                .foregroundColor(.appOnBackground)
            
            Text(product.description)
                .font(Font.appBodyMd)
                .foregroundColor(.appOnSurfaceVariant)
                .lineSpacing(4)
        }
        .padding(.top, AppDesign.space2)
    }
    
    @ViewBuilder
    private var sellerSection: some View {
        VStack(alignment: .leading, spacing: AppDesign.space4) {
            Text("Acerca del vendedor")
                .font(Font.appTitleMd)
                .foregroundColor(.appOnBackground)
            
            VStack(spacing: AppDesign.space4) {
                HStack(spacing: AppDesign.space3) {
                    Circle()
                        .fill(Color.appOnSurfaceVariant.opacity(0.1))
                        .frame(width: 48, height: 48)
                        .overlay(
                            Text(String(product.seller.prefix(1)))
                                .font(Font.appTitleMd)
                                .foregroundColor(.appOnBackground)
                        )
                    
                    VStack(alignment: .leading) {
                        HStack(spacing: 4) {
                            Text(product.seller)
                                .font(Font.appTitleMd)
                            Image(systemName: "checkmark.seal.fill")
                                .foregroundColor(.appPrimary)
                        }
                        Text("MercadoLíder Platinum")
                            .font(Font.appLabelMd)
                            .foregroundColor(.appOnSurfaceVariant)
                    }
                    Spacer()
                }
                
                HStack {
                    VStack {
                        Text("99%").font(Font.appTitleMd)
                        Text("Positivas").font(Font.appLabelSm).foregroundColor(.appOnSurfaceVariant)
                    }
                    Spacer()
                    Divider().frame(height: 30)
                    Spacer()
                    VStack {
                        Text("+10k").font(Font.appTitleMd)
                        Text("Ventas").font(Font.appLabelSm).foregroundColor(.appOnSurfaceVariant)
                    }
                    Spacer()
                    Divider().frame(height: 30)
                    Spacer()
                    VStack {
                        Text("24h").font(Font.appTitleMd)
                        Text("A tiempo").font(Font.appLabelSm).foregroundColor(.appOnSurfaceVariant)
                    }
                }
            }
            .padding(AppDesign.space4)
            .background(Color.appSurfaceContainerLow)
            .cornerRadius(AppDesign.radiusLg)
        }
    }
    
    @ViewBuilder
    private func floatingBottomBar(for vm: DetailViewModel) -> some View {
        VStack {
            Button(action: {
                if !vm.isSaved {
                    withAnimation {
                        vm.toggleSave(context: context)
                    }
                }
            }) {
                Text(vm.isSaved ? "Guardado ✓" : "Guardar")
                    .font(Font.appTitleMd)
                    .frame(maxWidth: .infinity)
                    .frame(height: 52)
            }
            .buttonStyle(.borderedProminent)
            .tint(vm.isSaved ? Color.appSecondaryContainer : Color.appPrimary)
            .foregroundColor(vm.isSaved ? .appOnSecondaryContainer : .white)
            .disabled(vm.isSaved)
            .cornerRadius(AppDesign.radiusMd)
            .padding(.horizontal, AppDesign.space4)
            .padding(.vertical, AppDesign.space3)
        }
        .background(
            Color.appSurface.opacity(0.8)
                .background(.ultraThinMaterial)
                .ignoresSafeArea(edges: .bottom)
                .shadow(color: Color.black.opacity(0.04), radius: 10, x: 0, y: -4)
                .shadow(color: Color.black.opacity(0.08), radius: 20, x: 0, y: -8)
        )
    }
}

#Preview {
    NavigationStack {
        // En preview correrá con el Product.mock default
        DetailView(product: Product.mock)
    }
}
