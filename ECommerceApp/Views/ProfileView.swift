import SwiftUI

struct ProfileView: View {
    @EnvironmentObject var userViewModel: UserViewModel
    @State private var showingEditProfile = false
    @State private var showingOrders = false
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    // Profile Header
                    VStack(spacing: 16) {
                        // Profile Image
                        Circle()
                            .fill(Color.blue.opacity(0.2))
                            .frame(width: 100, height: 100)
                            .overlay(
                                Text(userViewModel.currentUser?.initials ?? "U")
                                    .font(.title)
                                    .fontWeight(.bold)
                                    .foregroundColor(.blue)
                            )
                        
                        VStack(spacing: 4) {
                            Text(userViewModel.currentUser?.fullName ?? "User")
                                .font(.title2)
                                .fontWeight(.bold)
                            
                            Text(userViewModel.currentUser?.email ?? "user@example.com")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                    
                    // Quick Stats
                    HStack(spacing: 20) {
                        StatCard(
                            title: "Orders",
                            value: "\(userViewModel.orders.count)",
                            icon: "bag"
                        )
                        
                        StatCard(
                            title: "Total Spent",
                            value: "$\(Int(userViewModel.orders.reduce(0) { $0 + $1.totalAmount }))",
                            icon: "dollarsign.circle"
                        )
                        
                        StatCard(
                            title: "Member Since",
                            value: "\(Calendar.current.component(.month, from: userViewModel.currentUser?.joinDate ?? Date()))/\(Calendar.current.component(.year, from: userViewModel.currentUser?.joinDate ?? Date()))",
                            icon: "calendar"
                        )
                    }
                    
                    // Menu Items
                    VStack(spacing: 12) {
                        ProfileMenuItem(
                            title: "My Orders",
                            icon: "bag",
                            action: { showingOrders = true }
                        )
                        
                        ProfileMenuItem(
                            title: "Edit Profile",
                            icon: "person.circle",
                            action: { showingEditProfile = true }
                        )
                        
                        ProfileMenuItem(
                            title: "Settings",
                            icon: "gear",
                            action: { }
                        )
                        
                        ProfileMenuItem(
                            title: "Help & Support",
                            icon: "questionmark.circle",
                            action: { }
                        )
                        
                        ProfileMenuItem(
                            title: "Sign Out",
                            icon: "arrow.right.square",
                            action: { userViewModel.logout() },
                            isDestructive: true
                        )
                    }
                }
                .padding()
            }
            .navigationTitle("Profile")
            .navigationBarTitleDisplayMode(.large)
        }
        .sheet(isPresented: $showingEditProfile) {
            EditProfileView()
                .environmentObject(userViewModel)
        }
        .sheet(isPresented: $showingOrders) {
            OrdersView()
                .environmentObject(userViewModel)
        }
    }
}

struct StatCard: View {
    let title: String
    let value: String
    let icon: String
    
    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(.blue)
            
            Text(value)
                .font(.headline)
                .fontWeight(.bold)
            
            Text(title)
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

struct ProfileMenuItem: View {
    let title: String
    let icon: String
    let action: () -> Void
    var isDestructive: Bool = false
    
    var body: some View {
        Button(action: action) {
            HStack {
                Image(systemName: icon)
                    .foregroundColor(isDestructive ? .red : .blue)
                    .frame(width: 24)
                
                Text(title)
                    .font(.subheadline)
                    .foregroundColor(isDestructive ? .red : .primary)
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            .padding()
            .background(Color(.systemGray6))
            .cornerRadius(12)
        }
    }
}

struct EditProfileView: View {
    @EnvironmentObject var userViewModel: UserViewModel
    @Environment(\.dismiss) private var dismiss
    @State private var firstName: String = ""
    @State private var lastName: String = ""
    @State private var email: String = ""
    @State private var phoneNumber: String = ""
    
    var body: some View {
        NavigationView {
            Form {
                Section("Personal Information") {
                    TextField("First Name", text: $firstName)
                    TextField("Last Name", text: $lastName)
                    TextField("Email", text: $email)
                        .keyboardType(.emailAddress)
                    TextField("Phone Number", text: $phoneNumber)
                        .keyboardType(.phonePad)
                }
            }
            .navigationTitle("Edit Profile")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        userViewModel.updateProfile(
                            firstName: firstName,
                            lastName: lastName,
                            email: email,
                            phoneNumber: phoneNumber.isEmpty ? nil : phoneNumber
                        )
                        dismiss()
                    }
                    .disabled(firstName.isEmpty || lastName.isEmpty || email.isEmpty)
                }
            }
        }
        .onAppear {
            if let user = userViewModel.currentUser {
                firstName = user.firstName
                lastName = user.lastName
                email = user.email
                phoneNumber = user.phoneNumber ?? ""
            }
        }
    }
}

struct OrdersView: View {
    @EnvironmentObject var userViewModel: UserViewModel
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationView {
            List {
                ForEach(userViewModel.orders) { order in
                    OrderRow(order: order)
                }
            }
            .navigationTitle("My Orders")
            .navigationBarTitleDisplayMode(.large)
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

struct OrderRow: View {
    let order: Order
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text("Order #\(order.orderNumber)")
                    .font(.headline)
                    .fontWeight(.semibold)
                
                Spacer()
                
                Text(order.status.rawValue)
                    .font(.caption)
                    .fontWeight(.medium)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(statusColor(order.status).opacity(0.2))
                    .foregroundColor(statusColor(order.status))
                    .cornerRadius(4)
            }
            
            Text("\(order.itemCount) items • \(order.formattedTotalAmount)")
                .font(.subheadline)
                .foregroundColor(.secondary)
            
            Text(order.orderDate, style: .date)
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding(.vertical, 4)
    }
    
    private func statusColor(_ status: OrderStatus) -> Color {
        switch status {
        case .pending:
            return .orange
        case .processing:
            return .blue
        case .shipped:
            return .purple
        case .delivered:
            return .green
        case .cancelled:
            return .red
        }
    }
}

#Preview {
    ProfileView()
        .environmentObject(UserViewModel())
}


