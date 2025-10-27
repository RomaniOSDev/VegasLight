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
                    if let url = URL(string: "https://www.termsfeed.com/live/2580bd63-8ce7-4fd1-962c-3270bcf81fe0") {
                        UIApplication.shared.open(url)
                    }
                } label: {
                    SettingsButtonView(butTitle: "Privacy policy")
                        .frame(width: 330, height: 80)
                }
                Button {
                    if let url = URL(string: "https://www.termsfeed.com/live/1cbbd54d-7ecc-49ec-a3a1-29d722874387") {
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
