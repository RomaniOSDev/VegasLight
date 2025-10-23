//
//  ChoosePlayView.swift
//  VegasLight
//
//  Created by Роман Главацкий on 21.10.2025.
//

import SwiftUI

struct ChoosePlayView: View {
    var body: some View {
        ZStack {
            Image(.playBack)
                .resizable()
                .ignoresSafeArea()
            VStack(spacing: 20){
                NavigationLink {
                    ChooseLevelQuizView()
                } label: {
                    Image(.quizBurLabal)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                }
                NavigationLink {
                    MatchGameView()
                } label: {
                    Image(.matchButLabel)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                }

            }.padding()
        }
    }
}

#Preview {
    ChoosePlayView()
}
