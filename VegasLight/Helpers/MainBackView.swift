//
//  MainBackView.swift
//  VegasLight
//
//  Created by Роман Главацкий on 21.10.2025.
//

import SwiftUI

struct MainBackView: View {
    var body: some View {
        ZStack{
            
            LinearGradient(colors: [Color.bluApp, Color.purple], startPoint: .topLeading, endPoint: .bottomTrailing)
            Image(.backSlot)
                .resizable()
                .opacity(0.5)
        }.ignoresSafeArea()
    }
}

#Preview {
    MainBackView()
}
