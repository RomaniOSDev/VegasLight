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
            VStack {
                Image(star.image)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .cornerRadius(10)
            }.padding()
        }
    }
}

#Preview {
    StarSimpleView(star: Stars.elvis)
}
