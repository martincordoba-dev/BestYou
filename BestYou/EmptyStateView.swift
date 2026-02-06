//
//  EmptyStateView.swift
//  BestYou
//
//  Created by Martín Antonio Córdoba Getar on 6/2/26.
//

import SwiftUI

struct EmptyState {
    let title: String
    let picture: String
    let buttonText: String
    let buttonIcon: String
}

extension EmptyState {
    public static var firstChallenge = EmptyState(title: "Haven't started a challenge yet?", picture: "Pic-emptyState-firstChallenge", buttonText: "Tap to start your first challenge", buttonIcon: "figure.cooldown")
}

struct EmptyStateView: View {
    
    let title: String
    let picture: String
    let buttonText: String
    let buttonIcon: String
    let action: () -> Void
    
    var body: some View {
        VStack {
            Image(picture)
                .resizable()
                .scaledToFit()
                .opacity(0.5)
            Text(title)
                .bold()
            Button(buttonText, systemImage: buttonIcon) {
                action()
            }
        }
        .padding()
    }
}

#Preview {
    let emptyState = EmptyState.firstChallenge
    
    EmptyStateView(
        title: emptyState.title,
        picture: emptyState.picture,
        buttonText: emptyState.buttonText,
        buttonIcon: emptyState.buttonIcon,
        action: { print("Tapped") })
}
