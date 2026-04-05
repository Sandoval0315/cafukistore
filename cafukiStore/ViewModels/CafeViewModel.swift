import Foundation
import Combine

class CafeViewModel: ObservableObject {
    //Productos
    @Published var cafes: [Cafe] = [
        Cafe(nombre: "Espresso", descripcion: "Café concentrado y intenso con notas achocolatadas", precio: 3.50, imagenURL: "https://images.unsplash.com/photo-1510591509098-f4fdc6d0ff04?w=400", categoria: "Clásicos"),
        Cafe(nombre: "Cappuccino", descripcion: "Espresso con leche vaporizada y espuma sedosa", precio: 4.50, imagenURL: "https://images.unsplash.com/photo-1572442388796-11668a67e53d?w=400", categoria: "Clásicos"),
        Cafe(nombre: "Cold Brew", descripcion: "Café frío de extracción lenta, suave y refrescante", precio: 5.00, imagenURL: "https://images.unsplash.com/photo-1461023058943-07fcbe16d735?w=400", categoria: "Fríos"),
        Cafe(nombre: "Matcha Latte", descripcion: "Té matcha japonés con leche vaporizada", precio: 5.50, imagenURL: "https://images.unsplash.com/photo-1536256263959-770b48d82b0a?w=400", categoria: "Especiales")
    ]
    
    //Carrito
    @Published var carrito: [CartItem] = []
    var total: Double {
        carrito.reduce(0) { $0 + $1.subtotal }
    }
    func agregarAlCarrito(cafe: Cafe, cantidad: Int) {
        if let index = carrito.firstIndex(where: { $0.cafe.id == cafe.id }) {
            carrito[index].cantidad += cantidad
        } else {
            carrito.append(CartItem(cafe: cafe, cantidad: cantidad))
        }
    }
    func eliminarDelCarrito(item: CartItem) {
        carrito.removeAll { $0.id == item.id }
    }
}


