import Foundation

struct Cafe: Identifiable {
    let id: UUID = UUID()
    var nombre: String
    var descripcion: String
    var precio: Double
    var imagenURL: String
    var categoria: String
}

struct CartItem: Identifiable {
    let id: UUID = UUID()
    var cafe: Cafe
    var cantidad: Int
    
    var subtotal: Double {
        cafe.precio * Double(cantidad)
    }
}
