//
//  ContentView.swift
//  cafukiStore
//
//  Created by Nelson Aguilar on 5/4/26.
//

import SwiftUI

struct ContentView: View {
    @StateObject var viewModel = CafeViewModel()

    var body: some View {
        TabView {
            HomeView(viewModel: viewModel)
                .tabItem {
                    Label("Inicio", systemImage: "house")
                }

            CartView(viewModel: viewModel)
                .tabItem {
                    Label("Carrito", systemImage: "cart")
                }
        }
        .tint(Color(.systemBlue))
    }
}

#Preview {
    ContentView()
}

