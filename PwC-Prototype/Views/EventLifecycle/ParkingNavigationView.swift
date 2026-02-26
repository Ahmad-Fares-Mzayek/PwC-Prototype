
//
//  ParkingNavigationView.swift
//  PwC-Prototype
//
//  Created by Ahmad Fares Mzayek on 07/02/2026.
//

import SwiftUI

struct ParkingNavigationView: View {
    @Environment(\.presentationMode) var presentationMode
    @State private var pulse = false
    
    var body: some View {
        ZStack {
            // Mock Map Background
            Color(hex: 0x1A1A1A).edgesIgnoringSafeArea(.all)
            
            // Grid Lines (Mock Map)
            GeometryReader { geometry in
                Path { path in
                    let step: CGFloat = 40
                    for y in stride(from: 0, to: geometry.size.height, by: step) {
                        path.move(to: CGPoint(x: 0, y: y))
                        path.addLine(to: CGPoint(x: geometry.size.width, y: y))
                    }
                    for x in stride(from: 0, to: geometry.size.width, by: step) {
                        path.move(to: CGPoint(x: x, y: 0))
                        path.addLine(to: CGPoint(x: x, y: geometry.size.height))
                    }
                }
                .stroke(Color.gray.opacity(0.1), lineWidth: 1)
            }
            
            // Route
            Path { path in
                path.move(to: CGPoint(x: 100, y: 700)) // User
                path.addCurve(to: CGPoint(x: 300, y: 300), control1: CGPoint(x: 100, y: 500), control2: CGPoint(x: 300, y: 500)) // Destination
            }
            .stroke(style: StrokeStyle(lineWidth: 4, lineCap: .round, dash: [10, 5]))
            .foregroundStyle(AppTheme.primaryGold)
            
            // Destination (P4)
            VStack {
                Image(systemName: "parkingsign.circle.fill")
                    .font(.largeTitle)
                    .foregroundStyle(AppTheme.successGreen)
                Text("P4 Parking")
                    .font(.caption).bold()
                    .padding(4)
                    .background(Color.black.opacity(0.7))
                    .cornerRadius(4)
            }
            .position(x: 300, y: 300)
            
            // User Location
            ZStack {
                Circle()
                    .fill(Color.blue.opacity(0.3))
                    .frame(width: 60, height: 60)
                    .scaleEffect(pulse ? 1.2 : 0.8)
                    .animation(Animation.easeInOut(duration: 1.5).repeatForever(autoreverses: true), value: pulse)
                
                Circle()
                    .fill(Color.blue)
                    .frame(width: 20, height: 20)
                    .overlay(Circle().stroke(Color.white, lineWidth: 2))
            }
            .position(x: 100, y: 700)
            .onAppear { pulse = true }
            
            // UI Overlay
            VStack {
                // Header
                HStack {
                    Button(action: { presentationMode.wrappedValue.dismiss() }) {
                        Image(systemName: "arrow.left")
                            .padding()
                            .background(Color.black.opacity(0.6))
                            .clipShape(Circle())
                            .foregroundStyle(.white)
                    }
                    Spacer()
                    Text("Guiding to P4")
                        .font(.headline)
                        .padding(.horizontal, 20)
                        .padding(.vertical, 10)
                        .background(Color.black.opacity(0.6))
                        .cornerRadius(20)
                        .foregroundStyle(.white)
                    Spacer()
                    Spacer().frame(width: 40) // Balance
                }
                .padding(.top, 50)
                .padding(.horizontal)
                
                Spacer()
                
                // Bottom Card
                VStack(alignment: .leading, spacing: 10) {
                    HStack {
                        Image(systemName: "car.fill")
                            .foregroundStyle(AppTheme.primaryGold)
                        Text("3.5 km • 8 min")
                            .font(.headline)
                            .foregroundStyle(.white)
                        Spacer()
                    }
                    Text("Moderate traffic on King Fahd Rd.")
                        .font(.subheadline)
                        .foregroundStyle(.gray)
                    
                    Button(action: {}) {
                        HStack {
                            Image(systemName: "location.fill")
                            Text("Start Navigation")
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(AppTheme.primaryGold)
                        .foregroundStyle(.black)
                        .cornerRadius(12)
                    }
                }
                .padding()
                .background(AppTheme.surfaceColor)
                .cornerRadius(20)
                .padding()
            }
        }
        .edgesIgnoringSafeArea(.all)
        .navigationBarHidden(true)
    }
}
