import SwiftUI
import SDWebImageSwiftUI

struct CafeCardView: View {
    var cafe: Cafe
    var viewModel: CafeViewModel
    @State private var presionado = false

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {

            NavigationLink(destination: CafeDetailView(cafe: cafe, viewModel: viewModel)) {
                VStack(alignment: .leading, spacing: 10) {
                    
            // Imagen placeholder
                    WebImage(url: URL(string: cafe.imagenURL)) { image in
                        image
                            .resizable()
                            .scaledToFill()
                    } placeholder: {
                        ZStack {
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color(.systemGray5))
                            ProgressView()
                        }
                    }
                    .frame(height: 110)
                    .clipShape(RoundedRectangle(cornerRadius: 12))

            VStack(alignment: .leading, spacing: 4) {
                Text(cafe.nombre)
                    .font(.system(size: 14, weight: .semibold, design: .rounded))
                    .foregroundStyle(.primary)

                Text(cafe.categoria)
                    .font(.system(size: 11, weight: .regular, design: .rounded))
                    .foregroundStyle(.gray)

                HStack {
                    Text("$\(cafe.precio, specifier: "%.2f")")
                        .font(.system(size: 13, weight: .bold, design: .rounded))
                        .foregroundStyle(Color(.systemRed))
                    Spacer()
                    ZStack {
                        Circle()
                            .fill(Color(.systemBlue))
                            .frame(width: 26, height: 26)
                        Image(systemName: "plus")
                            .font(.system(size: 11, weight: .bold))
                            .foregroundStyle(.white)
                    }
                }
            }
            .padding(.horizontal, 8)
            .padding(.bottom, 10)
        }
            }
           }
        .buttonStyle(PlainButtonStyle())
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .shadow(color: .black.opacity(0.07), radius: 10, x: 0, y: 4)
        .scaleEffect(presionado ? 0.96 : 1)
        .animation(.spring(response: 0.3, dampingFraction: 0.6), value: presionado)
        .onTapGesture {
            presionado = true
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) {
                presionado = false
            }
        }
    }
            
}
