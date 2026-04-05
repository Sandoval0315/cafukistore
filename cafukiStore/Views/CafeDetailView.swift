//
//  CafeDetailView.swift
//  cafukiStore
//
//  Created by Nelson Aguilar on 5/4/26.
//

import SwiftUI
import SDWebImageSwiftUI

struct CafeDetailView: View {
    var cafe: Cafe
    @ObservedObject var viewModel: CafeViewModel
    @State private var aparecer = false
    @State private var cantidad = 1

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 24) {

                // Hero image
                WebImage(url: URL(string: cafe.imagenURL)) { image in
                    image
                        .resizable()
                        .scaledToFill()
                } placeholder: {
                    ZStack {
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color(.systemGray5))
                            .frame(height: 260)
                        ProgressView()
                    }
                }
                .frame(height: 260)
                .clipShape(RoundedRectangle(cornerRadius: 24))
                .padding(.horizontal)

                VStack(alignment: .leading, spacing: 12) {

                    // Nombre y categoria
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(cafe.nombre)
                                .font(.system(size: 26, weight: .bold, design: .rounded))
                            Text(cafe.categoria)
                                .font(.system(size: 13, weight: .regular, design: .rounded))
                                .foregroundStyle(.gray)
                        }
                        Spacer()
                        Text("$\(cafe.precio, specifier: "%.2f")")
                            .font(.system(size: 22, weight: .bold, design: .rounded))
                            .foregroundStyle(Color(.systemRed))
                    }

                    Divider()

                    // Descripcion
                    Text("Descripción")
                        .font(.system(size: 15, weight: .semibold, design: .rounded))
                    Text(cafe.descripcion)
                        .font(.system(size: 14, weight: .regular, design: .rounded))
                        .foregroundStyle(.gray)
                        .lineSpacing(4)

                    Divider()

                    // Cantidad
                    HStack {
                        Text("Cantidad")
                            .font(.system(size: 15, weight: .semibold, design: .rounded))
                        Spacer()
                        HStack(spacing: 16) {
                            Button {
                                if cantidad > 1 { cantidad -= 1 }
                            } label: {
                                ZStack {
                                    Circle()
                                        .fill(Color(.systemGray5))
                                        .frame(width: 32, height: 32)
                                    Image(systemName: "minus")
                                        .font(.system(size: 12, weight: .bold))
                                        .foregroundStyle(.primary)
                                }
                            }
                            Text("\(cantidad)")
                                .font(.system(size: 16, weight: .bold, design: .rounded))
                                .frame(width: 24)
                            Button {
                                cantidad += 1
                            } label: {
                                ZStack {
                                    Circle()
                                        .fill(Color(.systemBlue))
                                        .frame(width: 32, height: 32)
                                    Image(systemName: "plus")
                                        .font(.system(size: 12, weight: .bold))
                                        .foregroundStyle(.white)
                                }
                            }
                        }
                    }
                }
                .padding(.horizontal)
                .opacity(aparecer ? 1 : 0)
                .offset(y: aparecer ? 0 : 20)
                .animation(.easeOut(duration: 0.4).delay(0.2), value: aparecer)

                // Botón agregar al carrito
                Button {
                    viewModel.agregarAlCarrito(cafe: cafe, cantidad: cantidad)
                } label: {
                    HStack {
                        Image(systemName: "cart.badge.plus")
                        Text("Agregar al carrito — $\(cafe.precio * Double(cantidad), specifier: "%.2f")")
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
                .opacity(aparecer ? 1 : 0)
                .animation(.easeOut(duration: 0.4).delay(0.3), value: aparecer)
            }
            .padding(.vertical)
        }
        .navigationBarTitleDisplayMode(.inline)
        .onAppear { aparecer = true }
    }
}


#Preview {
    NavigationStack {
        CafeDetailView(
            cafe: Cafe(nombre: "Espresso", descripcion: "Café concentrado y intenso con notas achocolatadas", precio: 3.50, imagenURL: "https://images.unsplash.com/photo-1510591509098-f4fdc6d0ff04?w=400", categoria: "Clásicos"),
            viewModel: CafeViewModel()
        )
    }
}
