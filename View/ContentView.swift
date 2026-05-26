//
//  ContentView.swift
//  EVBuddy
//
//  Created by Kevin Tang on 2/24/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {

            HomeView()
                .tabItem {
                    Label("Home", systemImage: "house")
                }

            MyRequestsView()
                .tabItem {
                    Label("My Requests", systemImage: "list.bullet.clipboard")
                }

            ProfileView()
                .tabItem {
                    Label("Profile", systemImage: "person.circle")
                }
        }
    }
}

#Preview {
    ContentView()
}

