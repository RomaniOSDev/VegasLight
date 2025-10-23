//
//  StarsView.swift
//  VegasLight
//
//  Created by Роман Главацкий on 23.10.2025.
//

import SwiftUI

struct StarsView: View {
    var body: some View {
        ZStack{
            MainBackView()
            VStack{
                ScrollView {
                    ForEach(Stars.allCases, id: \.self) { star in
                        VStack(alignment: .leading) {
                            ZStack(alignment: .bottomTrailing) {
                                Image(star.image)
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                NavigationLink {
                                   StarSimpleView(star: star)
                                } label: {
                                    Image(.readLabel)
                                        .resizable()
                                        .frame(width: 170, height: 60)
                                        .padding()
                                }

                                
                            }
                            Text(star.name)
                                .foregroundStyle(.white)
                                .font(.system(size: 25, weight: .heavy, design: .monospaced))
                        }
                    }
                }
            }.padding()
        }
    }
}

#Preview {
    StarsView()
}

enum Stars: CaseIterable{
    case elvis
    case frank
    case celine
    case wayne
    
    var name: String{
        switch self {
        case .elvis:
            return "Elvis Presley"
        case .frank:
            return "Frank Sinatra"
        case .celine:
            return "Celine Dion"
        case .wayne:
            return "Wayne Newton"
        }
    }
    
    var image: ImageResource{
        switch self {
        case .elvis:
            return .elvis
        case .frank:
            return .frank
        case .celine:
            return .celine
        case .wayne:
            return .wayane
        }
    }
}
