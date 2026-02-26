
//
//  DuringEventView.swift
//  PwC-Prototype
//
//  Created by Ahmad Fares Mzayek on 07/02/2026.
//

import SwiftUI
import MapKit

struct DuringEventView: View {
    let event: Event
    @State private var showMap = false
    @State private var showFood = false
    @State private var showUpgrade = false
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // 1. Live Match Feed
                ZStack(alignment: .topLeading) {
                    Image("match_feed")
                        .resizable()
                        .scaledToFill()
                        .frame(height: 250)
                        .clipped()
                        .overlay(Color.black.opacity(0.1))
                    
                    // Live Badge
                    HStack {
                        Circle().fill(Color.red).frame(width: 8, height: 8)
                        Text("LIVE")
                            .font(.caption).bold()
                            .foregroundStyle(.white)
                    }
                    .padding(8)
                    .background(Color.black.opacity(0.6))
                    .cornerRadius(4)
                    .padding()
                    
                    // Match Score Overlay
                    VStack {
                        Spacer()
                        HStack {
                            VStack(alignment: .leading) {
                                Text("Saudi Pro League")
                                    .font(.caption).bold().foregroundStyle(.white.opacity(0.8))
                                Text("Al-Hilal 2 - 1 Al-Nassr")
                                    .font(.title2).bold().foregroundStyle(.white)
                            }
                            Spacer()
                            Text("78'")
                                .font(.title).bold().foregroundStyle(AppTheme.primaryGold)
                        }
                        .padding()
                        .background(LinearGradient(colors: [.clear, .black.opacity(0.8)], startPoint: .top, endPoint: .bottom))
                    }
                }
                .frame(height: 250)
                .cornerRadius(16)
                .padding(.horizontal)
                .padding(.top)

                // 2. Services Grid
                Text("Match Services")
                    .font(AppTheme.Fonts.title1)
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal)
                
                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 15) {
                    // Order Food
                    ServiceCard(icon: "fork.knife", title: "Order Food", subtitle: "Delivered to Seat", image: "food_combo")
                        .onTapGesture { showFood = true }
                    
                    // Upgrade Seat
                    ServiceCard(icon: "arrow.up.circle.fill", title: "Seat Upgrade", subtitle: "VIP Available", image: "vip_seat_view")
                        .onTapGesture { showUpgrade = true }
                    
                    // Venue Map (Full Width Span logic or just another card? Let's make it a prominent full width button below)
                }
                .padding(.horizontal)
                
                // 3. Venue Map Access
                Button(action: { showMap = true }) {
                    HStack {
                        Image(systemName: "map.fill")
                            .font(.title2)
                        VStack(alignment: .leading) {
                            Text("Venue Map & Crowd Info")
                                .font(.headline)
                            Text("Check gate status and restrooms")
                                .font(.caption).foregroundStyle(.white.opacity(0.7))
                        }
                        Spacer()
                        Image(systemName: "chevron.right")
                    }
                    .padding()
                    .background(AppTheme.surfaceColor)
                    .cornerRadius(12)
                    .foregroundStyle(.white)
                }
                .padding(.horizontal)
                
                Spacer(minLength: 50)
            }
        }
        .background(AppTheme.darkBackground)
        .sheet(isPresented: $showMap) {
            VenueMapView()
        }
        .sheet(isPresented: $showFood) {
            FoodOrderingView()
        }
        .sheet(isPresented: $showUpgrade) {
            SeatUpgradeView()
        }
    }
}

// MARK: - Subviews

struct ServiceCard: View {
    let icon: String
    let title: String
    let subtitle: String
    let image: String
    
    var body: some View {
        ZStack(alignment: .bottomLeading) {
            Image(image)
                .resizable()
                .scaledToFill()
                .frame(height: 140)
                .clipped()
                .overlay(Color.black.opacity(0.4))
            
            VStack(alignment: .leading, spacing: 4) {
                Image(systemName: icon)
                    .foregroundStyle(AppTheme.primaryGold)
                Text(title)
                    .font(.headline)
                    .foregroundStyle(.white)
                Text(subtitle)
                    .font(.caption2)
                    .foregroundStyle(.gray)
            }
            .padding()
        }
        .background(AppTheme.surfaceColor)
        .cornerRadius(12)
    }
}

struct MatchHighlightsView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Match Highlights")
                .font(.headline)
                .foregroundStyle(.white)
                .padding(.horizontal)
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 15) {
                    HighlightCard(time: "38'", type: "Goal", description: "Mitrovic Header", icon: "soccerball")
                    HighlightCard(time: "32'", type: "Yellow Card", description: "Talisca Foul", icon: "square.fill", iconColor: .yellow)
                    HighlightCard(time: "12'", type: "Chance", description: "Ronaldo Free Kick", icon: "exclamationmark.circle.fill")
                }
                .padding(.horizontal)
            }
        }
    }
}

struct HighlightCard: View {
    let time: String
    let type: String
    let description: String
    let icon: String
    var iconColor: Color = .white
    
    var body: some View {
        HStack {
            Text(time)
                .font(.caption).bold()
                .foregroundStyle(AppTheme.primaryGold)
            
            Divider().background(Color.white.opacity(0.2))
            
            VStack(alignment: .leading) {
                Text(type)
                    .font(.caption2).bold()
                    .foregroundStyle(.white)
                Text(description)
                    .font(.caption2)
                    .foregroundStyle(.gray)
            }
            
            Spacer()
            
            Image(systemName: icon)
                .foregroundStyle(iconColor)
        }
        .padding(10)
        .frame(width: 160)
        .background(AppTheme.surfaceColor)
        .cornerRadius(8)
    }
}

struct VenueMapView: View {
    @Environment(\.presentationMode) var presentationMode
    @State private var gatePoints = MockData.shared.getCrowdZones().filter { $0.name.contains("Gate") || $0.name.contains("Entrance") }
    @State private var region = MKCoordinateRegion(
        center: MockData.shared.stadiumLocation,
        span: MKCoordinateSpan(latitudeDelta: 0.005, longitudeDelta: 0.005)
    )
    
    var body: some View {
        NavigationView {
            ZStack {
                AppTheme.darkBackground.edgesIgnoringSafeArea(.all)
                
                VStack(spacing: 0) {
                    // Map Section
                    ZStack {
                        Map(coordinateRegion: $region, annotationItems: gatePoints) { zone in
                            MapAnnotation(coordinate: zone.coordinate) {
                                VStack {
                                    Image(systemName: "mappin.circle.fill")
                                        .resizable()
                                        .frame(width: 30, height: 30)
                                        .foregroundStyle(zone.density.color)
                                        .background(Circle().fill(.white))
                                    Text(zone.name)
                                        .font(.caption2).bold()
                                        .padding(4)
                                        .background(Color.black.opacity(0.7))
                                        .foregroundStyle(.white)
                                        .cornerRadius(4)
                                }
                            }
                        }
                        .frame(height: 400)
                        .cornerRadius(20)
                        
                        // Mock Path Overlay (Dashed Line)
                        // A real MapPolyline requires iOS 17 Map style or UIViewRepresentable.
                        // Using a simple Shape overlay for the prototype effect.
                        Path { path in
                            path.move(to: CGPoint(x: 180, y: 350)) // Approximate User Location
                            path.addCurve(to: CGPoint(x: 250, y: 150), control1: CGPoint(x: 180, y: 250), control2: CGPoint(x: 220, y: 200)) // East Gate
                        }
                        .stroke(style: StrokeStyle(lineWidth: 3, lineCap: .round, dash: [8, 6]))
                        .foregroundStyle(AppTheme.primaryGold)
                        .shadow(color: .black, radius: 2, x: 0, y: 1)
                        .allowsHitTesting(false) // Let touches pass to map
                        
                        // User Location Dot
                        Circle()
                            .fill(Color.blue)
                            .frame(width: 16, height: 16)
                            .overlay(Circle().stroke(Color.white, lineWidth: 2))
                            .position(x: 180, y: 350)
                            .shadow(radius: 5)
                        
                        VStack {
                            Spacer()
                            HStack {
                                Image(systemName: "arrow.up.right.circle.fill")
                                    .foregroundStyle(AppTheme.primaryGold)
                                Text("Guiding to East Gate")
                                    .font(.caption).bold()
                                    .foregroundStyle(.white)
                            }
                            .padding(8)
                            .background(Color.black.opacity(0.7))
                            .cornerRadius(20)
                            .padding(.bottom, 20)
                        }
                    }
                    .padding()
                    
                    // Crowd Alerts Section
                    ScrollView {
                        VStack(alignment: .leading, spacing: 15) {
                            Text("Crowd Intelligence")
                                .font(AppTheme.Fonts.headline)
                                .foregroundStyle(.white)
                                .padding(.horizontal)
                            
                            ForEach(MockData.shared.getCrowdZones()) { zone in
                                HStack {
                                    Circle()
                                        .fill(zone.density.color)
                                        .frame(width: 10, height: 10)
                                    
                                    VStack(alignment: .leading) {
                                        Text(zone.name)
                                            .font(.body).bold()
                                            .foregroundStyle(.white)
                                        Text(zone.density == .critical ? "Avoid Area - Heavy Traffic" : "Status: \(zone.density.rawValue)")
                                            .font(.caption)
                                            .foregroundStyle(.gray)
                                    }
                                    Spacer()
                                    if let action = zone.recommendedAction {
                                        Text(action)
                                            .font(.caption2).bold()
                                            .padding(6)
                                            .background(AppTheme.errorRed.opacity(0.2))
                                            .foregroundStyle(AppTheme.errorRed)
                                            .cornerRadius(4)
                                    }
                                }
                                .padding()
                                .background(AppTheme.surfaceColor)
                                .cornerRadius(12)
                                .padding(.horizontal)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Venue Map")
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarItems(trailing: Button("Done") { presentationMode.wrappedValue.dismiss() })
        }
    }
}

struct FoodOrderingView: View {
    @Environment(\.presentationMode) var mode
    @State private var orderStatus: String = "cart" // cart, placing, confirmed
    
    var body: some View {
        NavigationView {
            ZStack {
                AppTheme.darkBackground.edgesIgnoringSafeArea(.all)
                
                if orderStatus == "cart" {
                    VStack(spacing: 20) {
                        Image("food_combo")
                            .resizable()
                            .scaledToFit()
                            .cornerRadius(12)
                            .padding()
                        
                        Text("Gourmet Burger Combo")
                            .font(.title2).bold()
                            .foregroundStyle(.white)
                        
                        Text("Includes Fries & Large Drink")
                            .foregroundStyle(.gray)
                        
                        Button(action: {
                            withAnimation { orderStatus = "confirmed" }
                        }) {
                            Text("Place Order - 65 SAR")
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(AppTheme.primaryGold)
                                .cornerRadius(12)
                                .foregroundStyle(.black)
                                .bold()
                        }
                        .padding()
                    }
                } else {
                    VStack(spacing: 20) {
                        Image(systemName: "clock.fill")
                            .font(.system(size: 60))
                            .foregroundStyle(AppTheme.primaryGold)
                        
                        Text("Preparing Your Order")
                            .font(.title).bold()
                            .foregroundStyle(.white)
                        
                        VStack(spacing: 8) {
                            Text("Estimated Pickup")
                                .foregroundStyle(.gray)
                            Text("08:45 PM")
                                .font(.title2).bold()
                                .foregroundStyle(AppTheme.successGreen)
                        }
                        .padding()
                        .background(Color.white.opacity(0.05))
                        .cornerRadius(12)
                        
                        Text("Pick up at Kiosk 4 (Section A)")
                            .font(.caption)
                            .foregroundStyle(.gray)
                    }
                }
            }
            .navigationBarItems(trailing: Button("Close") { mode.wrappedValue.dismiss() })
        }
    }
}

struct SeatUpgradeView: View {
    @Environment(\.presentationMode) var mode
    
    var body: some View {
        NavigationView {
            ZStack {
                AppTheme.darkBackground.edgesIgnoringSafeArea(.all)
                VStack(spacing: 20) {
                    ZStack(alignment: .topTrailing) {
                        Image("vip_seat_view")
                            .resizable()
                            .scaledToFit()
                            .cornerRadius(12)
                        
                        // Modarraj+ Badge
                        HStack(spacing: 4) {
                            Text("Modarraj+")
                                .font(.caption).bold()
                            Image(systemName: "star.fill")
                                .font(.caption2)
                        }
                        .padding(8)
                        .background(LinearGradient(colors: [AppTheme.primaryGold, AppTheme.secondaryAmber], startPoint: .topLeading, endPoint: .bottomTrailing))
                        .cornerRadius(8)
                        .foregroundStyle(.black)
                        .padding(10)
                        .shadow(radius: 5)
                    }
                    .padding()
                    
                    Text("Upgrade to VIP Box?")
                        .font(.title).bold()
                        .foregroundStyle(AppTheme.primaryGold)
                    Text("Only 3 seats remaining in Box 4.")
                        .foregroundStyle(.gray)
                    
                    VStack(spacing: 5) {
                        Text("Exclusive Member Price")
                            .font(.caption).bold().foregroundStyle(AppTheme.aiPurple)
                        
                        HStack {
                            Text("300 SAR")
                                .strikethrough()
                                .foregroundStyle(.gray)
                            Text("150 SAR")
                                .font(.title3).bold()
                                .foregroundStyle(AppTheme.successGreen)
                        }
                    }
                    .padding()
                    .background(AppTheme.aiPurple.opacity(0.1))
                    .cornerRadius(12)
                    .overlay(RoundedRectangle(cornerRadius: 12).stroke(AppTheme.aiPurple, lineWidth: 1))
                    
                    Button("Upgrade Now") {
                         mode.wrappedValue.dismiss()
                    }
                    .padding()
                    .background(AppTheme.primaryGold)
                    .foregroundStyle(.black)
                    .cornerRadius(12)
                    .padding()
                }
            }
            .navigationBarItems(trailing: Button("Close") { mode.wrappedValue.dismiss() })
        }
    }
}
