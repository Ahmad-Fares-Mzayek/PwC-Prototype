
//
//  HomeView.swift
//  PwC-Prototype
//
//  Created by Ahmad Fares Mzayek on 07/02/2026.
//

import SwiftUI

struct HomeView: View {
    @State private var currentPhase: AppPhase = .before
    @State private var event: Event = MockData.shared.specificEvent
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Phase Control (For Demo Only)
                Picker("Phase", selection: $currentPhase) {
                    ForEach(AppPhase.allCases, id: \.self) { phase in
                        Text(phase.rawValue).tag(phase)
                    }
                }
                .pickerStyle(.segmented)
                .padding()
                .background(AppTheme.darkBackground)
                
                // Content Switcher
                switch currentPhase {
                case .before:
                    BeforeEventView(event: event)
                case .during:
                    DuringEventView(event: event)
                case .after:
                    AfterEventView(event: event)
                }
            }
            .navigationTitle("Modarraj")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {}) {
                        Image(systemName: "bell.fill")
                            .foregroundStyle(AppTheme.secondaryAmber)
                    }
                }
            }
        }
    }
}
