//
//  CountQuestionView.swift
//  VegasLight
//
//  Created by Роман Главацкий on 21.10.2025.
//

import SwiftUI

struct CountQuestionView: View {
    var number: Int
    var height: CGFloat = 50
    var body: some View {
        ZStack{
            Image(.countQuestionLabel)
                .resizable()
                .aspectRatio(contentMode: .fit)
            Text("\(number)/15")
                .foregroundStyle(.white)
                .font(.system(size: height/2.5, weight: .bold, design: .monospaced))
        }
        .frame(width: height*2, height: height)
        
    }
}

#Preview {
    CountQuestionView(number: 2)
}
