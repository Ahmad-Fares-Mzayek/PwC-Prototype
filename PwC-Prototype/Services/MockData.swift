
//
//  MockData.swift
//  PwC-Prototype
//
//  Created by Ahmad Fares Mzayek on 07/02/2026.
//

import Foundation
import CoreLocation

// A simple mock data store
class MockData {
    static let shared = MockData()
    
    // Default location (e.g. Riyadh Stadium)
    let stadiumLocation = CLLocationCoordinate2D(latitude: 24.7136, longitude: 46.6753)
    
    lazy var specificEvent: Event = {
        Event(
            title: "Al-Hilal vs Al-Nassr",
            subtitle: "Riyadh Derby",
            location: "King Fahd International Stadium",
            date: Date().addingTimeInterval(3600 * 24), // Tomorrow
            imageUrl: "stadium_placeholder",
            currentPhase: .before // Default start phase
        )
    }()
    
    let aiArrivalTips = "Based on your seat in Zone VIP, arrive via King Fahd Rd (Gate 4) to save ~15 mins. Avoid South Entrance due to heavy traffic."


    // Updated Event Logic
    func getEvent(for id: UUID) -> Event? {
        return upcomingEvents.first(where: { $0.id == id })
    }

    lazy var upcomingEvents: [Event] = [
        Event(
            id: specificEvent.id, // Keep ID consistent
            title: "Al-Hilal vs Al-Nassr",
            subtitle: "Riyadh Derby • SPL",
            location: "King Fahd Stadium",
            date: Date(),
            imageUrl: "football_poster", // Real Asset
            currentPhase: .before,
            agenda: [
                AgendaItem(time: "17:00", title: "Gates Open", description: "Entry allowed for all ticket holders.", icon: "door.left.hand.open"),
                AgendaItem(time: "18:30", title: "Warm-Up", description: "Teams enter the pitch for warm-up.", icon: "figure.run"),
                AgendaItem(time: "19:45", title: "Opening Ceremony", description: "Light show and team introductions.", icon: "fireworks"),
                AgendaItem(time: "20:00", title: "Kick-off", description: "First half begins.", icon: "sportscourt.fill"),
                AgendaItem(time: "20:45", title: "Half-Time Show", description: "Musical performance.", icon: "music.note")
            ]
        ),
        Event(
            title: "F1 Saudi Arabian GP",
            subtitle: "Jeddah Corniche Circuit",
            location: "Jeddah",
            date: Date().addingTimeInterval(3600 * 24 * 7),
            imageUrl: "f1_poster", // Real Asset
            currentPhase: .before,
            agenda: [
                AgendaItem(time: "18:00", title: "Paddock Club Open", description: "VIP access begins.", icon: "crown.fill"),
                AgendaItem(time: "20:00", title: "Drivers Parade", description: "Meet the drivers on the track.", icon: "car.fill"),
                AgendaItem(time: "21:30", title: "National Anthem", description: "Pre-race ceremony.", icon: "flag.fill"),
                AgendaItem(time: "22:00", title: "Race Start", description: "Lihgts out and away we go!", icon: "flag.checkered")
            ]
        ),
        Event(
            title: "Fury vs Usyk",
            subtitle: "Battle of the Giants",
            location: "Kingdom Arena, Riyadh",
            date: Date().addingTimeInterval(3600 * 24 * 14),
            imageUrl: "boxing_poster", // Real Asset
            currentPhase: .before,
            agenda: [
                 AgendaItem(time: "20:00", title: "Undercard Fights", description: "Preliminary matches.", icon: "figure.boxing"),
                 AgendaItem(time: "23:00", title: "Main Event Walkout", description: "The champions enter the ring.", icon: "music.mic"),
                 AgendaItem(time: "23:30", title: "Fight Start", description: "Round 1 begins.", icon: "bell.fill")
            ]
        )
    ]
    
    // Helper to get ticket count for My Tickets
    func getMyTicketsCount() -> Int {
        return tickets.count
    }
    
    lazy var tickets: [Ticket] = [
        Ticket(eventId: specificEvent.id, seatNumber: "A-12", gate: "South Gate", zone: "VIP", qrCodeData: "QR_MOCK_DATA")
    ]
    
    func getCrowdZones() -> [CrowdZone] {
        return [
            CrowdZone(name: "North Gate", density: .high, coordinate: CLLocationCoordinate2D(latitude: 24.715, longitude: 46.676), recommendedAction: "Use East Gate"),
            CrowdZone(name: "East Gate", density: .low, coordinate: CLLocationCoordinate2D(latitude: 24.714, longitude: 46.678), recommendedAction: nil),
            CrowdZone(name: "VIP Entrance", density: .moderate, coordinate: CLLocationCoordinate2D(latitude: 24.713, longitude: 46.674), recommendedAction: "Arrive via King Fahd Rd"),
            CrowdZone(name: "South Plaza", density: .critical, coordinate: CLLocationCoordinate2D(latitude: 24.712, longitude: 46.675), recommendedAction: "Rerouting to West Corridor")
        ]
    }
    
    func getTransportOptions(for phase: AppPhase) -> [TransportOption] {
        switch phase {
        case .before:
            return [
                TransportOption(type: .metro, name: "Riyadh Metro Line 1", status: "On Time", etaMinutes: 15),
                TransportOption(type: .parking, name: "Zone A Parking", status: "80% Full", etaMinutes: 25)
            ]
        case .during:
             // During event, maybe focus on services or emergency exit prep?
             return []
        case .after:
            return [
                TransportOption(type: .uber, name: "Ride Pickup Zone 3", status: "High Demand", etaMinutes: 10),
                TransportOption(type: .shuttle, name: "City Center Express", status: "Boarding Now", etaMinutes: 5),
                TransportOption(type: .metro, name: "Metro Station Exit B", status: "Crowded", etaMinutes: 20)
            ]
        }
    }
}
