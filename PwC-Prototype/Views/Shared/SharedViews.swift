
//
//  SharedViews.swift
//  PwC-Prototype
//
//  Created by Ahmad Fares Mzayek on 07/02/2026.
//

import SwiftUI

// MARK: - Market View
struct TicketsView: View {
    let events = MockData.shared.upcomingEvents
    @State private var showMyTickets = false
    
    var body: some View {
        NavigationView {
            ZStack {
                AppTheme.darkBackground.edgesIgnoringSafeArea(.all)
                
                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        // Header Action
                        HStack {
                            Text("Featured Events")
                                .font(AppTheme.Fonts.title1)
                                .foregroundStyle(.white)
                            Spacer()
                            NavigationLink(destination: MyTicketsView()) {
                                HStack {
                                    Image(systemName: "ticket.fill")
                                    Text("My Tickets")
                                }
                                .font(.caption.bold())
                                .padding(8)
                                .background(AppTheme.surfaceColor)
                                .foregroundStyle(AppTheme.primaryGold)
                                .cornerRadius(8)
                            }
                        }
                        .padding(.top)
                        
                        // Event List
                        ForEach(events) { event in
                            EventMarketCard(event: event)
                        }
                    }
                    .padding()
                }
            }
            .navigationTitle("Ticket Market")
            .navigationBarHidden(true)
        }
    }
}

struct EventMarketCard: View {
    let event: Event
    @State private var showShop = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Placeholder Image area
            // Image
            Image(event.imageUrl)
                .resizable()
                .scaledToFill()
                .frame(height: 150)
                .clipped()
                .cornerRadius(12)
            
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(event.title)
                        .font(.headline)
                        .foregroundStyle(.white)
                    Text(event.subtitle)
                        .font(.caption)
                        .foregroundStyle(.gray)
                    Text(event.location) // Assuming location is a string for now
                         .font(.caption2)
                         .foregroundStyle(AppTheme.secondaryAmber)
                }
                Spacer()
                
                Button(action: { showShop = true }) {
                    Text("Get Tickets")
                        .font(.caption.bold())
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                        .background(AppTheme.primaryGold)
                        .foregroundStyle(.black)
                        .cornerRadius(20)
                }
            }
        }
        .padding()
        .background(AppTheme.surfaceColor)
        .cornerRadius(16)
        .sheet(isPresented: $showShop) {
            // Reusing the Ticket Shop view logic but ideally customized per event
            TicketShopView(isPresented: $showShop, onPurchase: {})
        }
    }
}

// MARK: - My Tickets View
struct MyTicketsView: View {
    let tickets = MockData.shared.tickets
    
    var body: some View {
        ZStack {
            AppTheme.darkBackground.edgesIgnoringSafeArea(.all)
            
            if tickets.isEmpty {
                VStack {
                    Image(systemName: "ticket")
                        .font(.largeTitle)
                        .foregroundStyle(.gray)
                    Text("No tickets yet")
                        .foregroundStyle(.gray)
                }
            } else {
                List(tickets) { ticket in
                    TicketRow(ticket: ticket)
                        .listRowBackground(Color.clear)
                        .listRowSeparator(.hidden)
                }
                .listStyle(.plain)
            }
        }
        .navigationTitle("My Tickets")
    }
}

struct TicketRow: View {
    let ticket: Ticket
    // Helper to find event title
    var eventTitle: String {
        return MockData.shared.getEvent(for: ticket.eventId)?.title ?? "Unknown Event"
    }
    
    var body: some View {
        HStack(spacing: 16) {
            // Icon
            ZStack {
                Rectangle()
                    .fill(AppTheme.goldGradient)
                    .frame(width: 60, height: 60)
                    .cornerRadius(8)
                Image(systemName: "qrcode")
                    .font(.title2)
                    .foregroundStyle(.black)
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(eventTitle)
                    .font(.headline)
                    .foregroundStyle(.white)
                
                HStack {
                    Text("Seat: \(ticket.seatNumber)")
                    Text("•")
                    Text("Zone: \(ticket.zone)")
                }
                .font(.caption)
                .foregroundStyle(AppTheme.secondaryAmber)
            }
            Spacer()
        }
        .padding()
        .background(AppTheme.surfaceColor)
        .cornerRadius(12)
        .padding(.vertical, 4)
    }
}

// MARK: - Profile View (Updated)
struct ProfileView: View {
    var body: some View {
        NavigationView {
            ZStack {
                AppTheme.darkBackground.edgesIgnoringSafeArea(.all)
                
                ScrollView {
                    VStack(spacing: 25) {
                        // Profile Header
                        VStack(spacing: 12) {
                            ZStack(alignment: .bottomTrailing) {
                                Image("user_avatar")
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 100, height: 100)
                                    .clipShape(Circle())
                                
                                Image(systemName: "checkmark.seal.fill")
                                    .resizable()
                                    .frame(width: 30, height: 30)
                                    .foregroundStyle(AppTheme.primaryGold)
                                    .background(AppTheme.darkBackground) // Matches bg
                                    .clipShape(Circle())
                            }
                            
                            Text("Ahmad Fares")
                                .font(.title2).bold()
                                .foregroundStyle(.white)
                            
                            Text("Modarraj+ Member")
                                .font(.caption).bold()
                                .padding(.horizontal, 12)
                                .padding(.vertical, 6)
                                .background(AppTheme.goldGradient)
                                .foregroundStyle(.black)
                                .clipShape(Capsule())
                        }
                        .padding(.top, 20)
                        
                        // Subscription Perks (Dark Mode Fix)
                        VStack(alignment: .leading, spacing: 15) {
                            Text("Membership Benefits")
                                .font(.headline)
                                .foregroundStyle(.white)
                                .padding(.horizontal)
                            
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 15) {
                                    PerkCard(icon: "sparkles", title: "AI Insights", color: AppTheme.aiPurple)
                                    PerkCard(icon: "ticket.fill", title: "Ticket Deals", color: AppTheme.primaryGold)
                                    PerkCard(icon: "crown.fill", title: "VIP Access", color: AppTheme.secondaryAmber)
                                }
                                .padding(.horizontal)
                            }
                        }
                        
                        // Settings List
                        VStack(spacing: 0) {
                            ProfileRow(icon: "gear", title: "Settings")
                            Divider().background(Color.gray.opacity(0.3))
                            ProfileRow(icon: "creditcard", title: "Payment Methods")
                            Divider().background(Color.gray.opacity(0.3))
                            ProfileRow(icon: "bell", title: "Notifications")
                            Divider().background(Color.gray.opacity(0.3))
                            ProfileRow(icon: "questionmark.circle", title: "Help & Support")
                        }
                        .background(AppTheme.surfaceColor)
                        .cornerRadius(12)
                        .padding(.horizontal)
                        
                        Spacer()
                    }
                }
            }
            .navigationTitle("Profile")
            .navigationBarHidden(true)
        }
    }
}

struct PerkCard: View {
    let icon: String
    let title: String
    let color: Color
    
    var body: some View {
        VStack(spacing: 10) {
            Image(systemName: icon)
                .font(.title)
                .foregroundStyle(color)
            Text(title)
                .font(.caption).bold()
                .foregroundStyle(.white)
        }
        .frame(width: 100, height: 100)
        .background(AppTheme.surfaceColor) // Fixed: Dark background
        .cornerRadius(12)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.white.opacity(0.1), lineWidth: 1)
        )
    }
}

struct ProfileRow: View {
    let icon: String
    let title: String
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .frame(width: 25)
                .foregroundStyle(AppTheme.secondaryAmber)
            Text(title)
                .foregroundStyle(.white)
            Spacer()
            Image(systemName: "chevron.right")
                .font(.caption)
                .foregroundStyle(.gray)
        }
        .padding()
    }
}
