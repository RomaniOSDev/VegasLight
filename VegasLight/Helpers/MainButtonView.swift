//
//  MainButtonView.swift
//  VegasLight
//
//  Created by Роман Главацкий on 29.10.2025.
//

import SwiftUI

struct MainButtonView: View {
    var title: String
    var body: some View {
        ZStack{
            Image(.backForMainBTN)
                .resizable()
                .aspectRatio(contentMode: .fit)
            Text(title)
                .foregroundStyle(.pinkApp)
                .font(.largeTitle)
                .bold()
                .padding()
        }
    }
}

#Preview {
    MainButtonView(title: "News for VegasLight")
}
