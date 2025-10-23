//
//  SettingsView.swift
//  VegasLight
//
//  Created by Роман Главацкий on 23.10.2025.
//

import SwiftUI
import StoreKit

struct SettingsView: View {
    var body: some View {
        ZStack{
            MainBackView()
            VStack(spacing: 40){
                Button {
                    if let url = URL(string: "https://github.com/RomanGlavatskiy/VegasLight") {
                        UIApplication.shared.open(url)
                    }
                } label: {
                    SettingsButtonView(butTitle: "Privacy policy")
                        .frame(width: 330, height: 80)
                }
                Button {
                    if let url = URL(string: "https://github.com/RomanGlavatskiy/VegasLight") {
                        UIApplication.shared.open(url)
                    }
                } label: {
                    SettingsButtonView(butTitle: "Terms of use")
                        .frame(width: 330, height: 80)
                }
                
                Button {
                    SKStoreReviewController.requestReview()
                } label: {
                    SettingsButtonView(butTitle: "Rate us")
                        .frame(width: 330, height: 80)
                }
            }
        }
    }
}

#Preview {
    SettingsView()
}

struct SettingsButtonView: View {
    var butTitle: String
    var body: some View {
        ZStack{
            Image(.countQuestionLabel)
                .resizable()
                Text(butTitle)
                .font(.system(size: 28, weight: .bold, design: .monospaced))
                .foregroundStyle(.white)
        }
    }
}
