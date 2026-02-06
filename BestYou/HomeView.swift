//
//  HomeView.swift
//  BestYou
//
//  Created by Martín Antonio Córdoba Getar on 6/2/26.
//

import SwiftUI

struct HomeView: View {
    
    let userName: String = "Martín"
    let quoteText: String = kloremipsum
    let emptyState = EmptyState.firstChallenge
    
    var body: some View {
        NavigationStack {
            ScrollView {
                HStack {
                    Spacer()
                    Text("Today is \(Date().formatted(date: .complete, time: .omitted))")
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .padding()
                    Spacer()
                }
                QuoteCardView(quoteText)
                    .padding()
                    .background {
                        RoundedRectangle(cornerRadius: 20)
                            .foregroundStyle(.clear)
                            .glassEffect(.regular, in: RoundedRectangle(cornerRadius: 30))
                    }
                    .padding()
                EmptyStateView(
                    title: emptyState.title,
                    picture: emptyState.picture,
                    buttonText: emptyState.buttonText,
                    buttonIcon: emptyState.buttonIcon,
                    action: { print("Tapped") })
            }
            .background {
                gradient.ignoresSafeArea().opacity(0.25)
            }
            .navigationTitle("Welcome, \(userName)")
        }
    }
}

#Preview {
    HomeView()
}
