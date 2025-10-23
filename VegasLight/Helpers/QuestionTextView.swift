//
//  QuestionTextView.swift
//  VegasLight
//
//  Created by Роман Главацкий on 21.10.2025.
//

import SwiftUI

struct QuestionTextView: View {
    var text: String
    var body: some View {
        ZStack {
            Image(.questionBack)
                .resizable()
                .aspectRatio(contentMode: .fit)
            Text(text)
                .foregroundStyle(.white)
                .font(.title)
                .bold()
                .multilineTextAlignment(.center)
                .minimumScaleFactor(0.5)
                .padding(10)
        }.frame(height: 168)
    }
}

#Preview {
    QuestionTextView(text: "Do you like this?")
}
