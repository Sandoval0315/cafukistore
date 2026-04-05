//
//  CartView.swift
//  cafukiStore
//
//  Created by Nelson Aguilar on 5/4/26.
//

import SwiftUI

struct CartView: View {
    @ObservedObject var viewModel: CafeViewModel
    @State private var aparecer = false

    var body: some View {
        NavigationStack {
            Group {
                if viewModel.carrito.isEmpty {
                    VStack(spacing: 16) {
                        Text("🛒")
                            .font(.system(size: 60))
                        Text("Tu carrito está vacío")
                            .font(.system(size: 18, weight: .semibold, design: .rounded))
                        Text("Agregá tus cafés favoritos")
                            .font(.system(size: 14, design: .rounded))
                            .foregroundStyle(.gray)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else {
                    VStack(spacing: 0) {
                        ScrollView(showsIndicators: false) {
                            VStack(spacing: 12) {
                                ForEach(Array(viewModel.carrito.enumerated()), id: \.offset) { index, item in
                                    HStack(spacing: 14) {
                                        ZStack {
                                            RoundedRectangle(cornerRadius: 12)
                                                .fill(
                                                    LinearGradient(
                                                        colors: [Color(.systemBlue).opacity(0.15), Color(.systemRed).opacity(0.1)],
                                                        startPoint: .topLeading,
                                                        endPoint: .bottomTrailing
                                                    )
                                                )
                                                .frame(width: 64, height: 64)
                                            Text("☕")
                                                .font(.title)
                                        }

                                        VStack(alignment: .leading, spacing: 4) {
                                            Text(item.cafe.nombre)
                                                .font(.system(size: 15, weight: .semibold, design: .rounded))
                                            Text(item.cafe.categoria)
                                                .font(.system(size: 12, design: .rounded))
                                                .foregroundStyle(.gray)
                                            Text("$\(item.subtotal, specifier: "%.2f")")
                                                .font(.system(size: 14, weight: .bold, design: .rounded))
                                                .foregroundStyle(Color(.systemRed))
                                        }

                                        Spacer()

                                        VStack(spacing: 8) {
                                            Text("x\(item.cantidad)")
                                                .font(.system(size: 14, weight: .bold, design: .rounded))
                                            Button {
                                                withAnimation(.easeOut) {
                                                    viewModel.eliminarDelCarrito(item: item)
                                                }
                                            } label: {
                                                Image(systemName: "trash")
                                                    .font(.system(size: 13))
                                                    .foregroundStyle(Color(.systemRed))
                                            }
                                        }
                                    }
                                    .padding(14)
                                    .background(Color(.systemBackground))
                                    .clipShape(RoundedRectangle(cornerRadius: 16))
                                    .shadow(color: .black.opacity(0.06), radius: 8, x: 0, y: 3)
                                    .opacity(aparecer ? 1 : 0)
                                    .offset(y: aparecer ? 0 : 20)
                                    .animation(.easeOut(duration: 0.4).delay(Double(index) * 0.08), value: aparecer)
                                }
                            }
                            .padding()
                        }

                        // Total y botón
                        VStack(spacing: 12) {
                            Divider()
                            HStack {
                                Text("Total")
                                    .font(.system(size: 16, weight: .semibold, design: .rounded))
                                Spacer()
                                Text("$\(viewModel.total, specifier: "%.2f")")
                                    .font(.system(size: 20, weight: .bold, design: .rounded))
                                    .foregroundStyle(Color(.systemRed))
                            }
                            .padding(.horizontal)

                            Button {
                            } label: {
                                HStack {
                                    Image(systemName: "creditcard")
                                    Text("Proceder al pago")
                                        .font(.system(size: 15, weight: .semibold, design: .rounded))
                                }
                                .foregroundStyle(.white)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 16)
                                .background(
                                    LinearGradient(
                                        colors: [Color(.systemBlue), Color(.systemRed)],
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    )
                                )
                                .clipShape(RoundedRectangle(cornerRadius: 16))
                                .padding(.horizontal)
                            }
                            .padding(.bottom, 8)
                        }
                        .background(Color(.systemBackground))
                    }
                }
            }
            .navigationTitle("Mi Carrito")
            .navigationBarTitleDisplayMode(.inline)
            .onAppear { aparecer = true }
        }
    }
}

#Preview {
    CartView(viewModel: CafeViewModel())
}
