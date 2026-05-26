//
//  ProfileView.swift
//  EVBuddy
//
//  Created by Kevin Tang on 2/24/26.
//

import SwiftUI

struct ProfileView: View {

    // MARK: - State

    @State private var notificationsEnabled = true
    @State private var locationEnabled      = true
    @State private var showLogoutAlert      = false

    // MARK: - Menu items

    private let menuItems: [(icon: String, title: String, color: Color)] = [
        ("car.fill",              "My Vehicles",      .blue),
        ("creditcard.fill",       "Payment Methods",  .blue),
        ("questionmark.circle",   "Help & Support",   .blue),
        ("doc.text",              "Terms of Service", .blue),
        ("lock.shield",           "Privacy Policy",   .blue),
    ]

    // MARK: - Body

    var body: some View {
        NavigationStack {
            List {
                profileHeader
                vehicleSection
                settingsSection
                menuSection
                logoutSection
            }
            .listStyle(.insetGrouped)
            .navigationTitle("Profile")
            .alert("Sign Out", isPresented: $showLogoutAlert) {
                Button("Sign Out", role: .destructive) { }
                Button("Cancel", role: .cancel) { }
            } message: {
                Text("Are you sure you want to sign out?")
            }
        }
    }

    // MARK: - Profile Header

    private var profileHeader: some View {
        Section {
            HStack(spacing: 16) {
                // Avatar
                ZStack {
                    Circle()
                        .fill(LinearGradient(
                            colors: [.blue, Color(hex: "#1d4ed8")],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ))
                        .frame(width: 64, height: 64)
                    Text("KT")
                        .font(.system(size: 22, weight: .bold))
                        .foregroundColor(.white)
                }

                VStack(alignment: .leading, spacing: 4) {
                    Text("Kevin Tang")
                        .font(.system(size: 17, weight: .semibold))
                    Text("terikn1107@email.com")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                    Label("Verified Driver", systemImage: "checkmark.seal.fill")
                        .font(.caption)
                        .foregroundColor(.blue)
                }
                Spacer()
            }
            .padding(.vertical, 6)
        }
    }

    // MARK: - Vehicle Section

    private var vehicleSection: some View {
        Section(header: Text("My Vehicle")) {
            HStack(spacing: 14) {
                ZStack {
                    RoundedRectangle(cornerRadius: 10)
                        .fill(Color.green.opacity(0.12))
                        .frame(width: 42, height: 42)
                    Image(systemName: "bolt.car.fill")
                        .font(.system(size: 18))
                        .foregroundColor(.green)
                }
                VStack(alignment: .leading, spacing: 3) {
                    Text("Tesla Model 3")
                        .font(.system(size: 15, weight: .semibold))
                    Text("License: 51F - 12345")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                Spacer()
                Text("Active")
                    .font(.caption)
                    .fontWeight(.semibold)
                    .foregroundColor(.green)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 3)
                    .background(Color.green.opacity(0.12))
                    .cornerRadius(6)
            }
            .padding(.vertical, 4)
        }
    }

    // MARK: - Settings Section

    private var settingsSection: some View {
        Section(header: Text("Preferences")) {
            Toggle(isOn: $notificationsEnabled) {
                Label("Push Notifications", systemImage: "bell.fill")
            }
            .tint(.blue)

            Toggle(isOn: $locationEnabled) {
                Label("Location Access", systemImage: "location.fill")
            }
            .tint(.blue)
        }
    }

    // MARK: - Menu Section

    private var menuSection: some View {
        Section(header: Text("Account")) {
            ForEach(menuItems, id: \.title) { item in
                Button(action: {}) {
                    Label(item.title, systemImage: item.icon)
                        .foregroundColor(.primary)
                }
            }
        }
    }

    // MARK: - Logout Section

    private var logoutSection: some View {
        Section {
            Button(role: .destructive) {
                showLogoutAlert = true
            } label: {
                HStack {
                    Spacer()
                    Text("Sign Out")
                        .fontWeight(.semibold)
                    Spacer()
                }
            }
        }
    }
}

// MARK: - Color Hex Extension

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let r = Double((int >> 16) & 0xFF) / 255
        let g = Double((int >> 8) & 0xFF) / 255
        let b = Double(int & 0xFF) / 255
        self.init(red: r, green: g, blue: b)
    }
}

#Preview {
    ProfileView()
}
