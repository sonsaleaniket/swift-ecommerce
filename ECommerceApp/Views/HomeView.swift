import SwiftUI

struct HomeView: View {
    @EnvironmentObject var productViewModel: ProductViewModel
    @EnvironmentObject var cartViewModel: CartViewModel
    @State private var searchText = ""
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // Header
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Welcome to")
                            .font(.title2)
                            .foregroundColor(.secondary)
                        Text("E-Commerce Store")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                    }
                    .padding(.horizontal)
                    
                    // Search Bar
                    SearchBar(text: $searchText)
                        .onChange(of: searchText) { newValue in
                            productViewModel.setSearchText(newValue)
                        }
                        .padding(.horizontal)
                    
                    // Categories
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 12) {
                            CategoryChip(
                                title: "All",
                                isSelected: productViewModel.selectedCategory == nil
                            ) {
                                productViewModel.setCategory(nil)
                            }
                            
                            ForEach(ProductCategory.allCases, id: \.self) { category in
                                CategoryChip(
                                    title: category.rawValue,
                                    isSelected: productViewModel.selectedCategory == category
                                ) {
                                    productViewModel.setCategory(category)
                                }
                            }
                        }
                        .padding(.horizontal)
                    }
                    
                    // Featured Products
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Featured Products")
                            .font(.title2)
                            .fontWeight(.semibold)
                            .padding(.horizontal)
                        
                        if productViewModel.isLoading {
                            ProgressView()
                                .frame(maxWidth: .infinity)
                                .padding()
                        } else {
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 16) {
                                    ForEach(productViewModel.filteredProducts.prefix(5)) { product in
                                        ProductCard(product: product)
                                            .environmentObject(cartViewModel)
                                    }
                                }
                                .padding(.horizontal)
                            }
                        }
                    }
                    
                    // All Products
                    VStack(alignment: .leading, spacing: 12) {
                        Text("All Products")
                            .font(.title2)
                            .fontWeight(.semibold)
                            .padding(.horizontal)
                        
                        LazyVGrid(columns: [
                            GridItem(.flexible()),
                            GridItem(.flexible())
                        ], spacing: 16) {
                            ForEach(productViewModel.filteredProducts) { product in
                                ProductCard(product: product)
                                    .environmentObject(cartViewModel)
                            }
                        }
                        .padding(.horizontal)
                    }
                }
            }
            .navigationBarHidden(true)
        }
        .onAppear {
            if productViewModel.products.isEmpty {
                productViewModel.loadProducts()
            }
        }
    }
}

struct SearchBar: View {
    @Binding var text: String
    
    var body: some View {
        HStack {
            Image(systemName: "magnifyingglass")
                .foregroundColor(.secondary)
            
            TextField("Search products...", text: $text)
                .textFieldStyle(PlainTextFieldStyle())
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(10)
    }
}

struct CategoryChip: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.subheadline)
                .fontWeight(.medium)
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(isSelected ? Color.blue : Color(.systemGray5))
                .foregroundColor(isSelected ? .white : .primary)
                .cornerRadius(20)
        }
    }
}

#Preview {
    HomeView()
        .environmentObject(ProductViewModel())
        .environmentObject(CartViewModel())
}


