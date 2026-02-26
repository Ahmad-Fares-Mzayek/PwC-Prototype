
//
//  DataModels.swift
//  PwC-Prototype
//
//  Created by Ahmad Fares Mzayek on 07/02/2026.
//

import SwiftUI
import MapKit

enum AppPhase: String, CaseIterable {
    case before = "Before Event"
    case during = "During Event"
    case after = "After Event"
}

struct Event: Identifiable {
    var id = UUID()
    let title: String
    let subtitle: String
    let location: String
    let date: Date
    let imageUrl: String
    
    // Core property: What is the current phase of the event?
    // In a real app, this would be computed by comparing date to now
    var currentPhase: AppPhase = .before
    
    // New: Schedule
    var agenda: [AgendaItem] = []
}

struct AgendaItem: Identifiable {
    let id = UUID()
    let time: String
    let title: String
    let description: String
    let icon: String
}

struct Ticket: Identifiable {
    let id = UUID()
    let eventId: UUID
    let seatNumber: String
    let gate: String
    let zone: String
    let qrCodeData: String
}

enum CrowdDensity: String {
    case low = "Low"
    case moderate = "Moderate"
    case high = "High"
    case critical = "Critical"
    
    var color: Color {
        switch self {
        case .low: return .green
        case .moderate: return .yellow
        case .high: return .orange
        case .critical: return .red
        }
    }
}

struct CrowdZone: Identifiable {
    let id = UUID()
    let name: String
    let density: CrowdDensity
    let coordinate: CLLocationCoordinate2D
    let recommendedAction: String? // "Use Gate 4 instead"
}

struct TransportOption: Identifiable {
    let id = UUID()
    let type: TransportType
    let name: String
    let status: String
    let etaMinutes: Int
    
    enum TransportType {
        case metro, parking, uber, shuttle
        
        var icon: String {
            switch self {
            case .metro: return "tram.fill"
            case .parking: return "parkingsign.circle.fill"
            case .uber: return "car.circle.fill" // Generic ride share
            case .shuttle: return "bus.fill"
            }
        }
    }
}
