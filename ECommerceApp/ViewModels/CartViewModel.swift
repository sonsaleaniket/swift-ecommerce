import Foundation
import SwiftUI

@MainActor
class CartViewModel: ObservableObject {
    @Published var cartItems: [CartItem] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    
    var totalItems: Int {
        cartItems.reduce(0) { $0 + $1.quantity }
    }
    
    var subtotal: Double {
        cartItems.reduce(0) { $0 + $1.totalPrice }
    }
    
    var tax: Double {
        subtotal * 0.08 // 8% tax
    }
    
    var shipping: Double {
        subtotal > 50 ? 0 : 9.99 // Free shipping over $50
    }
    
    var total: Double {
        subtotal + tax + shipping
    }
    
    var formattedSubtotal: String {
        String(format: "$%.2f", subtotal)
    }
    
    var formattedTax: String {
        String(format: "$%.2f", tax)
    }
    
    var formattedShipping: String {
        String(format: "$%.2f", shipping)
    }
    
    var formattedTotal: String {
        String(format: "$%.2f", total)
    }
    
    func addToCart(_ product: Product, quantity: Int = 1) {
        if let existingIndex = cartItems.firstIndex(where: { $0.product.id == product.id }) {
            cartItems[existingIndex].quantity += quantity
        } else {
            let newItem = CartItem(product: product, quantity: quantity)
            cartItems.append(newItem)
        }
    }
    
    func removeFromCart(_ product: Product) {
        cartItems.removeAll { $0.product.id == product.id }
    }
    
    func updateQuantity(for product: Product, to quantity: Int) {
        if let index = cartItems.firstIndex(where: { $0.product.id == product.id }) {
            if quantity <= 0 {
                cartItems.remove(at: index)
            } else {
                cartItems[index].quantity = quantity
            }
        }
    }
    
    func clearCart() {
        cartItems.removeAll()
    }
    
    func isInCart(_ product: Product) -> Bool {
        cartItems.contains { $0.product.id == product.id }
    }
    
    func quantityInCart(for product: Product) -> Int {
        cartItems.first { $0.product.id == product.id }?.quantity ?? 0
    }
}

