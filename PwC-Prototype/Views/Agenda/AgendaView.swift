
//
//  AgendaView.swift
//  PwC-Prototype
//
//  Created by Ahmad Fares Mzayek on 07/02/2026.
//

import SwiftUI

struct AgendaView: View {
    // We only want unique events for which the user has tickets
    var myEvents: [Event] {
        let ticketEventIds = MockData.shared.tickets.map { $0.eventId }
        let uniqueIds = Array(Set(ticketEventIds))
        return uniqueIds.compactMap { MockData.shared.getEvent(for: $0) }
    }
    
    var body: some View {
        NavigationView {
            ZStack {
                AppTheme.darkBackground.edgesIgnoringSafeArea(.all)
                
                if myEvents.isEmpty {
                    VStack(spacing: 20) {
                        Image(systemName: "calendar.badge.exclamationmark")
                            .font(.system(size: 60))
                            .foregroundStyle(.gray)
                        Text("No Upcoming Events")
                            .font(.title2).bold()
                            .foregroundStyle(.white)
                        Text("Purchase tickets to see your agenda here.")
                            .foregroundStyle(.gray)
                    }
                } else {
                    ScrollView {
                        VStack(alignment: .leading, spacing: 25) {
                            Text("Your Events")
                                .font(AppTheme.Fonts.title1)
                                .foregroundStyle(.white)
                                .padding(.top)
                            
                            ForEach(myEvents) { event in
                                NavigationLink(destination: EventAgendaDetail(event: event)) {
                                    EventAgendaCard(event: event)
                                }
                            }
                        }
                        .padding()
                    }
                }
            }
            .navigationTitle("Agenda")
            .navigationBarHidden(true)
        }
    }
}

struct EventAgendaCard: View {
    let event: Event
    
    var body: some View {
        ZStack(alignment: .bottomLeading) {
            // Background Image
            Image(event.imageUrl) // Using real asset name
                .resizable()
                .scaledToFill()
                .frame(height: 180)
                .clipped()
                .overlay(
                    LinearGradient(colors: [.black.opacity(0.8), .clear], startPoint: .bottom, endPoint: .top)
                )
            
            VStack(alignment: .leading, spacing: 6) {
                Text(event.title)
                    .font(.title3).bold()
                    .foregroundStyle(.white)
                
                HStack {
                    Image(systemName: "calendar")
                    Text(event.date, style: .date)
                    Text("•")
                    Image(systemName: "mappin.and.ellipse")
                    Text(event.location)
                }
                .font(.caption)
                .foregroundStyle(AppTheme.secondaryAmber)
            }
            .padding()
        }
        .background(AppTheme.surfaceColor)
        .cornerRadius(16)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.white.opacity(0.1), lineWidth: 1)
        )
    }
}

struct EventAgendaDetail: View {
    let event: Event
    
    var body: some View {
        ZStack {
            AppTheme.darkBackground.edgesIgnoringSafeArea(.all)
            
            ScrollView {
                VStack(spacing: 0) {
                    // Hero Image
                    Image(event.imageUrl)
                        .resizable()
                        .scaledToFill()
                        .frame(height: 250)
                        .clipped()
                        .overlay(
                            LinearGradient(colors: [AppTheme.darkBackground, .clear], startPoint: .bottom, endPoint: .top)
                        )
                    
                    VStack(alignment: .leading, spacing: 20) {
                        Text(event.title)
                            .font(.title)
                            .bold()
                            .foregroundStyle(AppTheme.primaryGold)
                        
                        Text("Event Schedule")
                            .font(.headline)
                            .foregroundStyle(.white)
                            .padding(.top, 10)
                        
                        // Timeline
                        VStack(alignment: .leading, spacing: 0) {
                            ForEach(Array(event.agenda.enumerated()), id: \.element.id) { index, item in
                                TimelineRow(item: item, isLast: index == event.agenda.count - 1)
                            }
                        }
                    }
                    .padding()
                    .offset(y: -40) // Pull up intersection
                }
            }
        }
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct TimelineRow: View {
    let item: AgendaItem
    let isLast: Bool
    
    var body: some View {
        HStack(alignment: .top, spacing: 15) {
            // Time Column
            Text(item.time)
                .font(.caption).bold()
                .foregroundStyle(AppTheme.secondaryAmber)
                .frame(width: 50, alignment: .trailing)
                .padding(.top, 4)
            
            // Line and Dot
            VStack(spacing: 0) {
                Circle()
                    .fill(AppTheme.primaryGold)
                    .frame(width: 12, height: 12)
                    .background(Circle().fill(AppTheme.darkBackground).padding(-4)) // cutout effect
                
                if !isLast {
                    Rectangle()
                        .fill(Color.gray.opacity(0.3))
                        .frame(width: 2)
                        .frame(minHeight: 60)
                }
            }
            
            // Content
            VStack(alignment: .leading, spacing: 6) {
                Text(item.title)
                    .font(.headline)
                    .foregroundStyle(.white)
                
                Text(item.description)
                    .font(.caption)
                    .foregroundStyle(.gray)
                    .fixedSize(horizontal: false, vertical: true)
                
                if !item.icon.isEmpty {
                    Image(systemName: item.icon)
                        .font(.caption)
                        .foregroundStyle(AppTheme.secondaryAmber)
                        .padding(.top, 4)
                }
            }
            .padding(.bottom, 30)
            
            Spacer()
        }
    }
}
