//
//  CultSimpleView.swift
//  VegasLight
//
//  Created by Роман Главацкий on 27.10.2025.
//

import SwiftUI

struct CultSimpleView: View {
    var cult: Cult
    var body: some View {
        ZStack{
            MainBackView()
            ScrollView {
                VStack {
                    Image(cult.image)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .cornerRadius(10)
                    Text(cult.name)
                        .foregroundStyle(.white)
                        .font(Font.largeTitle.bold())
                    Text(cult.note)
                        .foregroundStyle(.white)
                        .padding()
                        .background {
                            Color.bluApp
                                .opacity(0.6)
                                .cornerRadius(10)
                        }
                }.padding()
            }
        }
    }
}

#Preview {
    CultSimpleView(cult: Cult.fotnan)
}
