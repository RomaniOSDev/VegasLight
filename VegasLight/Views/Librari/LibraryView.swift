//
//  LibraryView.swift
//  VegasLight
//
//  Created by Роман Главацкий on 23.10.2025.
//

import SwiftUI

struct LibraryView: View {
    var body: some View {
        ZStack{
            MainBackView()
            VStack(spacing: 40){
                NavigationLink {
                    AboutLasvegasView()
                } label: {
                    SettingsButtonView(butTitle: "About Las Vegas")
                        .frame(width: 330, height: 80)
                }
                NavigationLink {
                    StarsView()
                } label: {
                    SettingsButtonView(butTitle: "Las Vegas Stars")
                        .frame(width: 330, height: 80)
                }
                NavigationLink {
                    CultureView()
                } label: {
                    SettingsButtonView(butTitle: "Culture of entertainment")
                        .frame(width: 330, height: 80)
                }

                
            }
        }
    }
}

#Preview {
    LibraryView()
}
