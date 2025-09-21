import SwiftUI

struct CartView: View {
    @EnvironmentObject var cartViewModel: CartViewModel
    @State private var showingCheckout = false
    
    var body: some View {
        NavigationView {
            VStack {
                if cartViewModel.cartItems.isEmpty {
                    // Empty Cart
                    VStack(spacing: 20) {
                        Image(systemName: "cart")
                            .font(.system(size: 60))
                            .foregroundColor(.secondary)
                        
                        Text("Your cart is empty")
                            .font(.title2)
                            .fontWeight(.medium)
                        
                        Text("Add some products to get started")
                            .foregroundColor(.secondary)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else {
                    // Cart Items
                    ScrollView {
                        LazyVStack(spacing: 12) {
                            ForEach(cartViewModel.cartItems) { item in
                                CartItemRow(item: item)
                                    .environmentObject(cartViewModel)
                            }
                        }
                        .padding()
                    }
                    
                    // Order Summary
                    VStack(spacing: 12) {
                        Divider()
                        
                        VStack(spacing: 8) {
                            HStack {
                                Text("Subtotal")
                                Spacer()
                                Text(cartViewModel.formattedSubtotal)
                            }
                            
                            HStack {
                                Text("Tax")
                                Spacer()
                                Text(cartViewModel.formattedTax)
                            }
                            
                            HStack {
                                Text("Shipping")
                                Spacer()
                                Text(cartViewModel.formattedShipping)
                            }
                            
                            if cartViewModel.shipping == 0 {
                                HStack {
                                    Text("Free Shipping")
                                        .foregroundColor(.green)
                                        .font(.caption)
                                    Spacer()
                                }
                            }
                            
                            Divider()
                            
                            HStack {
                                Text("Total")
                                    .font(.headline)
                                    .fontWeight(.bold)
                                Spacer()
                                Text(cartViewModel.formattedTotal)
                                    .font(.headline)
                                    .fontWeight(.bold)
                            }
                        }
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(12)
                        .padding(.horizontal)
                    }
                    
                    // Checkout Button
                    Button(action: {
                        showingCheckout = true
                    }) {
                        Text("Proceed to Checkout")
                            .font(.headline)
                            .fontWeight(.semibold)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(12)
                    }
                    .padding()
                }
            }
            .navigationTitle("Cart")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                if !cartViewModel.cartItems.isEmpty {
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button("Clear") {
                            cartViewModel.clearCart()
                        }
                        .foregroundColor(.red)
                    }
                }
            }
        }
        .sheet(isPresented: $showingCheckout) {
            CheckoutView()
                .environmentObject(cartViewModel)
        }
    }
}

struct CartItemRow: View {
    let item: CartItem
    @EnvironmentObject var cartViewModel: CartViewModel
    
    var body: some View {
        HStack(spacing: 12) {
            // Product Image
            AsyncImage(url: URL(string: item.product.imageURL)) { image in
                image
                    .resizable()
                    .aspectRatio(contentMode: .fill)
            } placeholder: {
                Rectangle()
                    .fill(Color(.systemGray5))
            }
            .frame(width: 80, height: 80)
            .clipped()
            .cornerRadius(8)
            
            // Product Info
            VStack(alignment: .leading, spacing: 4) {
                Text(item.product.name)
                    .font(.headline)
                    .lineLimit(2)
                
                Text(item.product.category.rawValue)
                    .font(.caption)
                    .foregroundColor(.secondary)
                
                HStack {
                    if let discount = item.product.discountPercentage {
                        Text(item.product.formattedPrice)
                            .font(.caption)
                            .strikethrough()
                            .foregroundColor(.secondary)
                        
                        Text(item.product.formattedDiscountedPrice)
                            .font(.subheadline)
                            .fontWeight(.semibold)
                            .foregroundColor(.red)
                    } else {
                        Text(item.product.formattedPrice)
                            .font(.subheadline)
                            .fontWeight(.semibold)
                    }
                }
            }
            
            Spacer()
            
            // Quantity Controls
            VStack(spacing: 8) {
                HStack {
                    Button(action: {
                        cartViewModel.updateQuantity(for: item.product, to: item.quantity - 1)
                    }) {
                        Image(systemName: "minus.circle.fill")
                            .font(.title2)
                            .foregroundColor(item.quantity > 1 ? .blue : .gray)
                    }
                    .disabled(item.quantity <= 1)
                    
                    Text("\(item.quantity)")
                        .font(.headline)
                        .fontWeight(.medium)
                        .frame(minWidth: 30)
                    
                    Button(action: {
                        cartViewModel.updateQuantity(for: item.product, to: item.quantity + 1)
                    }) {
                        Image(systemName: "plus.circle.fill")
                            .font(.title2)
                            .foregroundColor(.blue)
                    }
                }
                
                Text(item.formattedTotalPrice)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .foregroundColor(.blue)
            }
            
            // Remove Button
            Button(action: {
                cartViewModel.removeFromCart(item.product)
            }) {
                Image(systemName: "trash")
                    .font(.title3)
                    .foregroundColor(.red)
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: .black.opacity(0.1), radius: 2, x: 0, y: 1)
    }
}

#Preview {
    CartView()
        .environmentObject(CartViewModel())
}


