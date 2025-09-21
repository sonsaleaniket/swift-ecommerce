import SwiftUI

struct MainTabView: View {
    @StateObject private var cartViewModel = CartViewModel()
    @StateObject private var productViewModel = ProductViewModel()
    @StateObject private var userViewModel = UserViewModel()
    
    var body: some View {
        TabView {
            HomeView()
                .environmentObject(productViewModel)
                .environmentObject(cartViewModel)
                .tabItem {
                    Image(systemName: "house.fill")
                    Text("Home")
                }
            
            ProductListView()
                .environmentObject(productViewModel)
                .environmentObject(cartViewModel)
                .tabItem {
                    Image(systemName: "square.grid.2x2.fill")
                    Text("Products")
                }
            
            CartView()
                .environmentObject(cartViewModel)
                .tabItem {
                    ZStack {
                        Image(systemName: "cart.fill")
                        if cartViewModel.totalItems > 0 {
                            Text("\(cartViewModel.totalItems)")
                                .font(.caption2)
                                .foregroundColor(.white)
                                .background(Circle().fill(Color.red))
                                .offset(x: 8, y: -8)
                        }
                    }
                    Text("Cart")
                }
            
            ProfileView()
                .environmentObject(userViewModel)
                .tabItem {
                    Image(systemName: "person.fill")
                    Text("Profile")
                }
        }
        .accentColor(.blue)
    }
}


