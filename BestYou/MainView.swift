//
//  MainView.swift
//  BestYou
//
//  Created by Martín Antonio Córdoba Getar on 5/2/26.
//

import SwiftUI

enum TabSelection: String, Hashable {
    case home
}

struct MainView: View {
    
    @State private var tabSelected = TabSelection.home
    var body: some View {
        ZStack {
            gradient.ignoresSafeArea()
            TabView(selection: $tabSelected) {
                Tab("Home", systemImage: "house", value: TabSelection.home) {
                    HomeView()
                }
            }
        }
    }
}

#Preview {
    MainView()
}
