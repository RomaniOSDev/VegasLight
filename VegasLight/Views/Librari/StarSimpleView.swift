//
//  StarSimpleView.swift
//  VegasLight
//
//  Created by Роман Главацкий on 23.10.2025.
//

import SwiftUI

struct StarSimpleView: View {
    var star: Stars
    var body: some View {
        ZStack{
            MainBackView()
            ScrollView {
                VStack {
                    Image(star.image)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .cornerRadius(10)
                    Text(star.name)
                        .foregroundStyle(.white)
                        .font(Font.largeTitle.bold())
                    Text(star.note)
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
    StarSimpleView(star: Stars.elvis)
}
