import SwiftUI

struct ProductDetailView: View {
    let product: Product
    @EnvironmentObject var cartViewModel: CartViewModel
    @Environment(\.dismiss) private var dismiss
    @State private var selectedQuantity = 1
    @State private var showingImageFullscreen = false
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // Product Image
                    AsyncImage(url: URL(string: product.imageURL)) { image in
                        image
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                    } placeholder: {
                        Rectangle()
                            .fill(Color(.systemGray5))
                            .overlay(
                                ProgressView()
                            )
                    }
                    .frame(height: 300)
                    .clipped()
                    .cornerRadius(12)
                    .onTapGesture {
                        showingImageFullscreen = true
                    }
                    
                    VStack(alignment: .leading, spacing: 16) {
                        // Product Name and Rating
                        VStack(alignment: .leading, spacing: 8) {
                            Text(product.name)
                                .font(.title2)
                                .fontWeight(.bold)
                            
                            HStack {
                                ForEach(0..<5) { index in
                                    Image(systemName: index < Int(product.rating) ? "star.fill" : "star")
                                        .foregroundColor(.yellow)
                                }
                                Text("\(product.rating, specifier: "%.1f")")
                                    .fontWeight(.medium)
                                Text("(\(product.reviewCount) reviews)")
                                    .foregroundColor(.secondary)
                            }
                        }
                        
                        // Price
                        HStack {
                            if let discount = product.discountPercentage {
                                VStack(alignment: .leading, spacing: 4) {
                                    HStack {
                                        Text(product.formattedPrice)
                                            .font(.title3)
                                            .strikethrough()
                                            .foregroundColor(.secondary)
                                        
                                        Text(product.formattedDiscountedPrice)
                                            .font(.title)
                                            .fontWeight(.bold)
                                            .foregroundColor(.red)
                                        
                                        Text("\(Int(discount))% OFF")
                                            .font(.caption)
                                            .fontWeight(.bold)
                                            .foregroundColor(.white)
                                            .padding(.horizontal, 8)
                                            .padding(.vertical, 4)
                                            .background(Color.red)
                                            .cornerRadius(4)
                                    }
                                }
                            } else {
                                Text(product.formattedPrice)
                                    .font(.title)
                                    .fontWeight(.bold)
                            }
                            
                            Spacer()
                            
                            if !product.isInStock {
                                Text("Out of Stock")
                                    .font(.caption)
                                    .foregroundColor(.red)
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 6)
                                    .background(Color.red.opacity(0.1))
                                    .cornerRadius(6)
                            }
                        }
                        
                        // Description
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Description")
                                .font(.headline)
                            
                            Text(product.description)
                                .font(.body)
                                .foregroundColor(.secondary)
                        }
                        
                        // Category
                        HStack {
                            Text("Category:")
                                .fontWeight(.medium)
                            Text(product.category.rawValue)
                                .foregroundColor(.blue)
                        }
                        
                        // Quantity Selector
                        if product.isInStock {
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Quantity")
                                    .font(.headline)
                                
                                HStack {
                                    Button(action: {
                                        if selectedQuantity > 1 {
                                            selectedQuantity -= 1
                                        }
                                    }) {
                                        Image(systemName: "minus.circle.fill")
                                            .font(.title2)
                                            .foregroundColor(selectedQuantity > 1 ? .blue : .gray)
                                    }
                                    .disabled(selectedQuantity <= 1)
                                    
                                    Text("\(selectedQuantity)")
                                        .font(.title2)
                                        .fontWeight(.medium)
                                        .frame(minWidth: 40)
                                    
                                    Button(action: {
                                        selectedQuantity += 1
                                    }) {
                                        Image(systemName: "plus.circle.fill")
                                            .font(.title2)
                                            .foregroundColor(.blue)
                                    }
                                }
                            }
                        }
                    }
                    .padding(.horizontal)
                }
            }
            .navigationTitle("Product Details")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Close") {
                        dismiss()
                    }
                }
            }
            .safeAreaInset(edge: .bottom) {
                // Add to Cart Button
                if product.isInStock {
                    Button(action: {
                        cartViewModel.addToCart(product, quantity: selectedQuantity)
                        dismiss()
                    }) {
                        HStack {
                            Image(systemName: "cart.badge.plus")
                            Text("Add to Cart")
                                .fontWeight(.semibold)
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                    }
                    .padding()
                }
            }
        }
        .sheet(isPresented: $showingImageFullscreen) {
            ImageFullscreenView(imageURL: product.imageURL)
        }
    }
}

struct ImageFullscreenView: View {
    let imageURL: String
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationView {
            AsyncImage(url: URL(string: imageURL)) { image in
                image
                    .resizable()
                    .aspectRatio(contentMode: .fit)
            } placeholder: {
                ProgressView()
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
        }
    }
}

#Preview {
    ProductDetailView(product: SampleData.products[0])
        .environmentObject(CartViewModel())
}


