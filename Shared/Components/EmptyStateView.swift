import SwiftUI

struct EmptyStateView: View {
    let systemImage: String
    let title: String
    let subtitle: String?
    
    var body: some View {
        VStack(spacing: AppDesign.space6) {
            Image(systemName: systemImage)
                .font(.system(size: 64, weight: .light))
                .foregroundColor(.appOnSurfaceVariant)
            
            VStack(spacing: AppDesign.space2) {
                Text(title)
                    .font(Font.appHeadlineSm)
                    .foregroundColor(.appOnBackground)
                    .multilineTextAlignment(.center)
                
                if let subtitle {
                    Text(subtitle)
                        .font(Font.appBodyMd)
                        .foregroundColor(.appOnSurfaceVariant)
                        .multilineTextAlignment(.center)
                }
            }
        }
        .padding(AppDesign.space8)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
    }
}

#Preview {
    EmptyStateView(
        systemImage: "bookmark.slash",
        title: "Aún no guardaste nada",
        subtitle: "Tus productos favoritos aparecerán aquí."
    )
}
