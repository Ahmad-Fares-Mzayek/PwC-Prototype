//
//  ContentView.swift
//  PwC-Prototype
//
//  Created by Ahmad Fares Mzayek on 07/02/2026.
//

import SwiftUI

struct ContentView: View {
    @State private var selectedTab: Int = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            HomeView()
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }
                .tag(0)
            
            // Agenda
            AgendaView()
                .tabItem {
                    Label("Agenda", systemImage: "calendar")
                }
                .tag(1)
            
            TicketsView()
                .tabItem {
                    Label("Tickets", systemImage: "ticket.fill")
                }
                .tag(2)
            
            ProfileView()
                .tabItem {
                    Label("Profile", systemImage: "person.circle.fill")
                }
                .tag(3)
        }
        .accentColor(AppTheme.primaryGold)
        .preferredColorScheme(.dark) // Force dark mode for premium feel
    }
}

// Simple global map placeholder
struct GlobalMapView: View {
    var body: some View {
        Text("Full Stadium/City Map")
            .font(AppTheme.Fonts.title1)
            .foregroundStyle(AppTheme.secondaryAmber)
    }
}

#Preview {
    ContentView()
}
