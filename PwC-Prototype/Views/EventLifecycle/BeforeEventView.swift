
//
//  BeforeEventView.swift
//  PwC-Prototype
//
//  Created by Ahmad Fares Mzayek on 07/02/2026.
//

import SwiftUI

struct BeforeEventView: View {
    let event: Event
    @State private var hasTicket: Bool = false
    @State private var showTicketShop: Bool = false
    
    var body: some View {
        ZStack {
            AppTheme.darkBackground.edgesIgnoringSafeArea(.all)
            
            if !hasTicket {
                EmptyStateView {
                    showTicketShop = true
                }
            } else {
                ScrollView {
                    VStack(alignment: .leading, spacing: 25) {
                        // Header
                        Text("Match Day Ready")
                            .font(AppTheme.Fonts.title1)
                            .foregroundStyle(AppTheme.primaryGold)
                            .padding(.top, 20)
                        
                        Text(event.title)
                            .font(AppTheme.Fonts.headline)
                            .foregroundStyle(.white.opacity(0.8))
                        
                        // Premium Ticket Card
                        if let ticket = MockData.shared.tickets.first {
                            PremiumTicketCard(ticket: ticket)
                        }
                        
                        // AI Smart Arrival Logic
                        SmartArrivalView(ticket: MockData.shared.tickets.first)
                        
                        Spacer(minLength: 50)
                    }
                    .padding()
                }
            }
        }
        .sheet(isPresented: $showTicketShop) {
            TicketShopView(isPresented: $showTicketShop, onPurchase: {
                hasTicket = true
            })
        }
    }
}

// MARK: - Subviews

struct EmptyStateView: View {
    var onBuy: () -> Void
    
    var body: some View {
        VStack(spacing: 30) {
            Spacer()
            
            Image(systemName: "ticket.fill")
                .resizable()
                .scaledToFit()
                .frame(width: 80, height: 80)
                .foregroundStyle(AppTheme.secondaryAmber.opacity(0.3))
            
            Text("No Ticket Yet?")
                .font(AppTheme.Fonts.title1)
                .foregroundStyle(.white)
            
            Text("Secure your spot for the big game.")
                .font(.body)
                .foregroundStyle(.gray)
                .multilineTextAlignment(.center)
            
            Button(action: onBuy) {
                Image(systemName: "plus")
                    .font(.system(size: 40, weight: .light))
                    .foregroundStyle(.black)
                    .frame(width: 80, height: 80)
                    .background(AppTheme.goldGradient)
                    .clipShape(Circle())
                    .shadow(color: AppTheme.secondaryAmber.opacity(0.5), radius: 10, x: 0, y: 5)
            }
            .padding(.top, 20)
            
            Spacer()
        }
        .padding()
    }
}

struct TicketShopView: View {
    @Binding var isPresented: Bool
    var onPurchase: () -> Void
    
    var body: some View {
        NavigationView {
            VStack {
                Text("Select Your Seat")
                    .font(AppTheme.Fonts.headline)
                    .padding()
                
                List {
                    Button(action: {
                        isPresented = false
                        onPurchase()
                    }) {
                        HStack {
                            VStack(alignment: .leading) {
                                Text("VIP - Zone A")
                                    .font(.headline)
                                Text("Best View • Lounge Access")
                                    .font(.caption).foregroundStyle(.gray)
                            }
                            Spacer()
                            Text("500 SAR")
                                .bold()
                                .foregroundStyle(AppTheme.primaryGold)
                        }
                        .padding(.vertical, 8)
                    }
                    
                    Button(action: {
                        isPresented = false
                        onPurchase()
                    }) {
                        HStack {
                            VStack(alignment: .leading, spacing: 4) {
                                HStack {
                                    Text("Modarraj+")
                                        .font(.caption).bold()
                                        .padding(.horizontal, 6)
                                        .padding(.vertical, 2)
                                        .background(AppTheme.goldGradient)
                                        .foregroundStyle(.black)
                                        .cornerRadius(4)
                                    Text("Exclusive Deal")
                                        .font(.caption).foregroundStyle(.gray)
                                }
                                Text("Premium - Zone B")
                                    .font(.headline)
                            }
                            Spacer()
                            VStack(alignment: .trailing) {
                                Text("120 SAR")
                                    .bold()
                                    .foregroundStyle(AppTheme.primaryGold)
                                Text("200 SAR")
                                    .font(.caption)
                                    .strikethrough()
                                    .foregroundStyle(.gray)
                            }
                        }
                        .padding(.vertical, 8)
                    }
                    
                    Button(action: {
                        isPresented = false
                        onPurchase()
                    }) {
                        HStack {
                            VStack(alignment: .leading) {
                                Text("Standard - Zone C")
                                    .font(.headline)
                                Text("Great Atmosphere")
                                    .font(.caption).foregroundStyle(.gray)
                            }
                            Spacer()
                            Text("150 SAR")
                                .bold()
                                .foregroundStyle(AppTheme.primaryGold)
                        }
                        .padding(.vertical, 8)
                    }
                }
            }
            .navigationTitle("Ticket Shop")
            .navigationBarItems(leading: Button("Cancel") { isPresented = false })
        }
    }
}

struct PremiumTicketCard: View {
    let ticket: Ticket
    
    var body: some View {
        VStack(spacing: 0) {
            // Upper Section (Event Details)
            VStack(alignment: .leading, spacing: 10) {
                HStack {
                    Text("OFFICIAL PASS")
                        .font(.caption2).tracking(2)
                        .foregroundStyle(.black.opacity(0.6))
                    Spacer()
                    Image(systemName: "checkmark.seal.fill")
                        .foregroundStyle(Color.black.opacity(0.8))
                }
                
                Text(ticket.zone)
                    .font(.system(size: 40, weight: .black, design: .rounded))
                    .foregroundStyle(.black)
                
                HStack(spacing: 20) {
                    VStack(alignment: .leading) {
                        Text("GATE")
                            .font(.caption).bold().foregroundStyle(.black.opacity(0.5))
                        Text(ticket.gate)
                            .font(.title3).bold().foregroundStyle(.black)
                    }
                    VStack(alignment: .leading) {
                        Text("SEAT")
                            .font(.caption).bold().foregroundStyle(.black.opacity(0.5))
                        Text(ticket.seatNumber)
                            .font(.title3).bold().foregroundStyle(.black)
                    }
                }
            }
            .padding(25)
            .background(AppTheme.goldGradient)
            
            // Perforation Line
            HStack {
                Circle().fill(AppTheme.darkBackground).frame(width: 20, height: 20).offset(x: -10)
                Line().stroke(Color.black.opacity(0.2), style: StrokeStyle(lineWidth: 1, dash: [5]))
                Circle().fill(AppTheme.darkBackground).frame(width: 20, height: 20).offset(x: 10)
            }
            .background(AppTheme.goldGradient)
            .frame(height: 20)
            .clipped()
            
            // Lower Section (Barcode)
            VStack {
                Image(systemName: "qrcode")
                    .resizable()
                    .interpolation(.none)
                    .scaledToFit()
                    .frame(height: 80)
                    .foregroundStyle(.black)
                
                Text(ticket.id.uuidString.prefix(8).uppercased())
                    .font(.caption2).monospaced()
                    .foregroundStyle(.black.opacity(0.6))
            }
            .frame(maxWidth: .infinity)
            .padding(20)
            .background(Color(hex: 0xFFFFFF))
        }
        .clipShape(RoundedRectangle(cornerRadius: 24))
        .shadow(color: AppTheme.primaryGold.opacity(0.3), radius: 15, x: 0, y: 10)
    }
}

// Dashed Line Helper
struct Line: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: 0, y: rect.height / 2))
        path.addLine(to: CGPoint(x: rect.width, y: rect.height / 2))
        return path
    }
}

struct SmartArrivalView: View {
    let ticket: Ticket?
    @State private var showParkingNav = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 15) {
            Text("Smart Arrival Plan")
                .font(AppTheme.Fonts.headline)
                .foregroundStyle(.white)
            
            // AI Insight Bubble
            HStack(alignment: .top, spacing: 12) {
                Image(systemName: "sparkles")
                    .foregroundStyle(AppTheme.aiPurple)
                    .font(.title2)
                
                VStack(alignment: .leading, spacing: 6) {
                    Text("AI Generated Insight")
                        .font(.caption).bold()
                        .foregroundStyle(AppTheme.aiPurple)
                    
                    Text(MockData.shared.aiArrivalTips)
                        .font(.subheadline)
                        .foregroundStyle(.white)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
            .padding()
            .background(Color.white.opacity(0.05))
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(LinearGradient(colors: [AppTheme.aiPurple, .clear], startPoint: .topLeading, endPoint: .bottomTrailing), lineWidth: 1)
            )
            .cornerRadius(16)
            
            // Action Buttons
            VStack(spacing: 12) {
                Button(action: { showParkingNav = true }) {
                    PremiumArrivalCard(icon: "car.fill", title: "P4 Parking", subtitle: "Reserved • Level 2", status: "Navigating", action: "Start Route")
                }
                
                // Gate (Static for now)
                PremiumArrivalCard(icon: "figure.walk", title: "Gate \(ticket?.gate ?? "-")", subtitle: "5 min walk", status: "Clear Path", action: "Show Guide")
            }
        }
        .padding(.top, 20)
        .fullScreenCover(isPresented: $showParkingNav) {
            ParkingNavigationView()
        }
    }
}

struct PremiumArrivalCard: View {
    let icon: String
    let title: String
    let subtitle: String
    let status: String
    let action: String
    
    var body: some View {
        HStack(spacing: 16) {
            // Icon Container
            ZStack {
                Circle()
                    .fill(AppTheme.goldGradient)
                    .frame(width: 50, height: 50)
                Image(systemName: icon)
                    .font(.title3)
                    .foregroundStyle(.black)
            }
            
            // Text Content
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.headline)
                    .foregroundStyle(.white)
                Text(subtitle)
                    .font(.caption)
                    .foregroundStyle(.gray)
                HStack(spacing: 4) {
                    Circle()
                        .fill(AppTheme.successGreen)
                        .frame(width: 8, height: 8)
                    Text(status)
                        .font(.caption2).bold()
                        .foregroundStyle(AppTheme.successGreen)
                }
            }
            
            Spacer()
            
            // Action Button
            Button(action: {}) {
                Image(systemName: "arrow.up.right")
                    .font(.system(size: 14, weight: .bold))
                    .foregroundStyle(.black)
                    .padding(10)
                    .background(AppTheme.primaryGold)
                    .clipShape(Circle())
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(hex: 0x2C2C2E)) // Slightly lighter dark
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(AppTheme.goldGradient, lineWidth: 1)
                )
        )
    }
}

