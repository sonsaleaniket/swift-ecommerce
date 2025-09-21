import SwiftUI

struct CheckoutView: View {
    @EnvironmentObject var cartViewModel: CartViewModel
    @Environment(\.dismiss) private var dismiss
    @State private var shippingAddress = Address(
        street: "",
        city: "",
        state: "",
        zipCode: "",
        country: "USA"
    )
    @State private var selectedPaymentMethod: PaymentMethod = .creditCard
    @State private var showingOrderConfirmation = false
    @State private var orderNumber = ""
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    // Shipping Address
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Shipping Address")
                            .font(.title2)
                            .fontWeight(.semibold)
                        
                        VStack(spacing: 12) {
                            TextField("Street Address", text: $shippingAddress.street)
                                .textFieldStyle(RoundedBorderTextFieldStyle())
                            
                            HStack(spacing: 12) {
                                TextField("City", text: $shippingAddress.city)
                                    .textFieldStyle(RoundedBorderTextFieldStyle())
                                
                                TextField("State", text: $shippingAddress.state)
                                    .textFieldStyle(RoundedBorderTextFieldStyle())
                                    .frame(width: 80)
                            }
                            
                            HStack(spacing: 12) {
                                TextField("ZIP Code", text: $shippingAddress.zipCode)
                                    .textFieldStyle(RoundedBorderTextFieldStyle())
                                    .frame(width: 100)
                                
                                TextField("Country", text: $shippingAddress.country)
                                    .textFieldStyle(RoundedBorderTextFieldStyle())
                            }
                        }
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                    
                    // Payment Method
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Payment Method")
                            .font(.title2)
                            .fontWeight(.semibold)
                        
                        VStack(spacing: 8) {
                            ForEach(PaymentMethod.allCases, id: \.self) { method in
                                HStack {
                                    Image(systemName: paymentMethodIcon(method))
                                        .foregroundColor(.blue)
                                        .frame(width: 24)
                                    
                                    Text(method.rawValue)
                                        .font(.subheadline)
                                    
                                    Spacer()
                                    
                                    if selectedPaymentMethod == method {
                                        Image(systemName: "checkmark.circle.fill")
                                            .foregroundColor(.blue)
                                    }
                                }
                                .padding()
                                .background(selectedPaymentMethod == method ? Color.blue.opacity(0.1) : Color.clear)
                                .cornerRadius(8)
                                .onTapGesture {
                                    selectedPaymentMethod = method
                                }
                            }
                        }
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                    
                    // Order Summary
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Order Summary")
                            .font(.title2)
                            .fontWeight(.semibold)
                        
                        VStack(spacing: 8) {
                            ForEach(cartViewModel.cartItems) { item in
                                HStack {
                                    Text("\(item.quantity)x \(item.product.name)")
                                        .font(.subheadline)
                                    Spacer()
                                    Text(item.formattedTotalPrice)
                                        .font(.subheadline)
                                        .fontWeight(.medium)
                                }
                            }
                            
                            Divider()
                            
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
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                }
                .padding()
            }
            .navigationTitle("Checkout")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
            .safeAreaInset(edge: .bottom) {
                Button(action: {
                    placeOrder()
                }) {
                    Text("Place Order")
                        .font(.headline)
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                }
                .padding()
                .disabled(!isFormValid)
            }
        }
        .sheet(isPresented: $showingOrderConfirmation) {
            OrderConfirmationView(orderNumber: orderNumber)
                .environmentObject(cartViewModel)
        }
    }
    
    private var isFormValid: Bool {
        !shippingAddress.street.isEmpty &&
        !shippingAddress.city.isEmpty &&
        !shippingAddress.state.isEmpty &&
        !shippingAddress.zipCode.isEmpty
    }
    
    private func paymentMethodIcon(_ method: PaymentMethod) -> String {
        switch method {
        case .creditCard, .debitCard:
            return "creditcard"
        case .paypal:
            return "p.circle"
        case .applePay:
            return "applelogo"
        case .bankTransfer:
            return "building.2"
        }
    }
    
    private func placeOrder() {
        // Generate order number
        orderNumber = "ORD-\(Int.random(in: 100000...999999))"
        
        // In a real app, you would make an API call here
        // For now, we'll just show the confirmation
        showingOrderConfirmation = true
    }
}

struct OrderConfirmationView: View {
    let orderNumber: String
    @EnvironmentObject var cartViewModel: CartViewModel
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationView {
            VStack(spacing: 24) {
                Image(systemName: "checkmark.circle.fill")
                    .font(.system(size: 60))
                    .foregroundColor(.green)
                
                Text("Order Placed Successfully!")
                    .font(.title2)
                    .fontWeight(.bold)
                
                Text("Order Number: \(orderNumber)")
                    .font(.headline)
                    .foregroundColor(.blue)
                
                Text("Thank you for your purchase! You will receive a confirmation email shortly.")
                    .multilineTextAlignment(.center)
                    .foregroundColor(.secondary)
                
                Spacer()
                
                Button(action: {
                    cartViewModel.clearCart()
                    dismiss()
                }) {
                    Text("Continue Shopping")
                        .font(.headline)
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                }
            }
            .padding()
            .navigationTitle("Order Confirmation")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    CheckoutView()
        .environmentObject(CartViewModel())
}


