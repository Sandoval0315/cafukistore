import SwiftUI

struct HomeView: View {
    @ObservedObject var viewModel: CafeViewModel
    @State private var aparecer = false

    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 28) {

                    // Header
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Buenos días ☕")
                                .font(.system(size: 14, weight: .regular, design: .rounded))
                                .foregroundStyle(.gray)
                            Text("Cafuki Store")
                                .font(.system(size: 28, weight: .bold, design: .rounded))
                                .foregroundStyle(.primary)
                        }
                        Spacer()
                        // Espacio para logo
                        ZStack {
                            Circle()
                                .fill(Color(.systemRed).opacity(0.1))
                                .frame(width: 48, height: 48)
                            Text("☕")
                                .font(.title2)
                        }
                    }
                    .padding(.horizontal)
                    .padding(.top, 8)
                    .opacity(aparecer ? 1 : 0)
                    .offset(y: aparecer ? 0 : -10)
                    .animation(.easeOut(duration: 0.5), value: aparecer)

                    // Catálogo
                    Text("Catálogo")
                        .font(.system(size: 18, weight: .semibold, design: .rounded))
                        .padding(.horizontal)
                        .opacity(aparecer ? 1 : 0)
                        .animation(.easeOut(duration: 0.6).delay(0.1), value: aparecer)

                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
                        ForEach(Array(viewModel.cafes.enumerated()), id: \.offset) { index, cafe in
                            CafeCardView(cafe: cafe, viewModel: viewModel)                                .opacity(aparecer ? 1 : 0)
                                .offset(y: aparecer ? 0 : 20)
                                .animation(.easeOut(duration: 0.5).delay(Double(index) * 0.1), value: aparecer)
                        }
                    }
                    .padding(.horizontal)
                }
                .padding(.bottom, 32)
            }
            .background(Color(.systemBackground))
            .onAppear {
                aparecer = true
            }
        }
    }
}

#Preview {
    HomeView(viewModel: CafeViewModel())
}

