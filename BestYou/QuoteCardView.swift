//
//  QuoteCardView.swift
//  BestYou
//
//  Created by Martín Antonio Córdoba Getar on 6/2/26.
//

import SwiftUI

struct QuoteCardView: View {
    
    let text: String
    
    init(_ text: String) {
        self.text = text
    }
    
    var body: some View {
        HStack {
            Spacer()
            VStack(alignment: .center, spacing:20) {
                Image(systemName: "quote.opening")
                Text(text)
                    .multilineTextAlignment(.center)
                Image(systemName: "quote.closing")
            }
            .padding(.vertical, 20)
            Spacer()
        }
    }
}

#Preview {
    QuoteCardView(kloremipsum)
}
