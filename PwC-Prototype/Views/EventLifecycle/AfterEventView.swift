
//
//  AfterEventView.swift
//  PwC-Prototype
//
//  Created by Ahmad Fares Mzayek on 07/02/2026.
//

import SwiftUI

struct AfterEventView: View {
    let event: Event
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 25) {
                // Intro Header
                VStack(alignment: .leading, spacing: 8) {
                    Text("Safe Journey Home!")
                        .font(AppTheme.Fonts.hugeTitle)
                        .foregroundStyle(AppTheme.successGreen)
                    
                    Text(event.title)
                        .font(AppTheme.Fonts.title1)
                        .foregroundStyle(.white)
                }
                .padding(.top, 40)
                
                // Smart Guidance Section
                VStack(alignment: .leading, spacing: 15) {
                    Text("Your Exit Plan")
                        .font(AppTheme.Fonts.headline)
                        .foregroundStyle(AppTheme.primaryGold)
                    
                    // Exit Gate Card
                    PremiumArrivalCard(
                        icon: "figure.walk.departure",
                        title: "Exit via Gate 4 (East)",
                        subtitle: "Recommended route to avoid crowd",
                        status: "Clear",
                        action: "Guide"
                    )
                    
                    // Parking Reminder Card
                    PremiumArrivalCard(
                        icon: "parkingsign.circle.fill",
                        title: "My Parking: P4 - Level 2",
                        subtitle: "Spot B-12 • 8 min walk",
                        status: "Find Car",
                        action: "Locate"
                    )
                }
                
                // Congestion Widget
                HStack(spacing: 15) {
                    VStack(alignment: .leading) {
                        Text("Live Congestion")
                            .font(.caption).bold()
                            .foregroundStyle(.gray)
                        Text("Moderate")
                            .font(.title2).bold()
                            .foregroundStyle(AppTheme.secondaryAmber)
                    }
                    Spacer()
                    // Simple Bar Chart
                    HStack(alignment: .bottom, spacing: 4) {
                        Capsule().fill(AppTheme.successGreen).frame(width: 6, height: 10)
                        Capsule().fill(AppTheme.secondaryAmber).frame(width: 6, height: 20)
                        Capsule().fill(Color.gray.opacity(0.3)).frame(width: 6, height: 30)
                    }
                }
                .padding()
                .background(Color.white.opacity(0.05))
                .cornerRadius(12)
                
                Divider().background(Color.gray.opacity(0.3))
                
                // City Integration
                Text("Continue The Night")
                    .font(AppTheme.Fonts.title1)
                    .foregroundStyle(.white)
                
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 15) {
                        CitySpotView(name: "Fan Zone Plaza", type: "Food & Music", distance: "0.5 km", imageName: "fan_zone_poster")
                        CitySpotView(name: "Historical Diriyah", type: "Culture", distance: "5.0 km", imageName: "diriyah_poster")
                        CitySpotView(name: "Riyadh Boulevard", type: "Entertainment", distance: "12.0 km", imageName: "boulevard_poster")
                    }
                }
                
                // Transport Buttons
                VStack(spacing: 10) {
                    TransportButton(icon: "car.fill", title: "Book Uber (Discounted)")
                    TransportButton(icon: "tram.fill", title: "Metro Directions")
                }
                
                Spacer(minLength: 50)
            }
            .padding()
        }
        .background(AppTheme.darkBackground)
    }
}

// Reusing CitySpotView and TransportButton from before, ensure they are defined or moved here if needed.
// Since I'm overwriting the file, I must redefine them.

struct CitySpotView: View {
    let name: String
    let type: String
    let distance: String
    let imageName: String
    
    var body: some View {
        VStack(alignment: .leading) {
            Image(imageName)
                .resizable()
                .scaledToFill()
                .frame(width: 160, height: 100)
                .clipped()
                .cornerRadius(8)
            
            Text(name)
                .font(.headline)
                .foregroundStyle(.white)
            Text(type)
                .font(.caption)
                .foregroundStyle(AppTheme.secondaryAmber)
            Text(distance)
                .font(.caption2)
                .foregroundStyle(.gray)
        }
        .frame(width: 160)
        .padding(10)
        .background(Color.white.opacity(0.05))
        .cornerRadius(12)
    }
}

struct TransportButton: View {
    let icon: String
    let title: String
    
    var body: some View {
        Button(action: {}) {
            HStack {
                Image(systemName: icon)
                Text(title)
                Spacer()
                Image(systemName: "chevron.right")
            }
            .padding()
            .background(Color.white.opacity(0.1))
            .cornerRadius(10)
            .foregroundStyle(.white)
        }
    }
}
