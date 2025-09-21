import SwiftUI

struct ProductCard: View {
    let product: Product
    @EnvironmentObject var cartViewModel: CartViewModel
    @State private var showingProductDetail = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            // Product Image
            AsyncImage(url: URL(string: product.imageURL)) { image in
                image
                    .resizable()
                    .aspectRatio(contentMode: .fill)
            } placeholder: {
                Rectangle()
                    .fill(Color(.systemGray5))
                    .overlay(
                        ProgressView()
                    )
            }
            .frame(height: 150)
            .clipped()
            .cornerRadius(8)
            .onTapGesture {
                showingProductDetail = true
            }
            
            // Product Info
            VStack(alignment: .leading, spacing: 4) {
                Text(product.name)
                    .font(.headline)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)
                
                HStack {
                    ForEach(0..<5) { index in
                        Image(systemName: index < Int(product.rating) ? "star.fill" : "star")
                            .foregroundColor(.yellow)
                            .font(.caption)
                    }
                    Text("(\(product.reviewCount))")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                
                HStack {
                    if let discount = product.discountPercentage {
                        Text(product.formattedPrice)
                            .font(.caption)
                            .strikethrough()
                            .foregroundColor(.secondary)
                        
                        Text(product.formattedDiscountedPrice)
                            .font(.headline)
                            .fontWeight(.semibold)
                            .foregroundColor(.red)
                    } else {
                        Text(product.formattedPrice)
                            .font(.headline)
                            .fontWeight(.semibold)
                    }
                    
                    Spacer()
                    
                    if !product.isInStock {
                        Text("Out of Stock")
                            .font(.caption)
                            .foregroundColor(.red)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(Color.red.opacity(0.1))
                            .cornerRadius(4)
                    }
                }
            }
            
            // Add to Cart Button
            Button(action: {
                cartViewModel.addToCart(product)
            }) {
                HStack {
                    Image(systemName: "cart.badge.plus")
                    Text("Add to Cart")
                        .fontWeight(.medium)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 8)
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(6)
            }
            .disabled(!product.isInStock)
            .opacity(product.isInStock ? 1.0 : 0.6)
        }
        .padding(8)
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: .black.opacity(0.1), radius: 2, x: 0, y: 1)
        .sheet(isPresented: $showingProductDetail) {
            ProductDetailView(product: product)
                .environmentObject(cartViewModel)
        }
    }
}

#Preview {
    ProductCard(product: SampleData.products[0])
        .environmentObject(CartViewModel())
        .padding()
}


