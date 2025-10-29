//
//  MainView.swift
//  VegasLight
//
//  Created by Роман Главацкий on 21.10.2025.
//

import SwiftUI

struct MainView: View {
    @State private var shadowRadius = false
    var body: some View {
        NavigationStack {
            ZStack{
                MainBackView()
                VStack{
                    HStack{
                        Spacer()
                        NavigationLink {
                            SettingsView()
                        } label: {
                            Image(.settingsButLabel)
                                .resizable()
                                .frame(width: 80, height: 80)
                        }

                    }
                    Image(.logo)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .shadow(color: .yellow, radius: shadowRadius ? 20 : 10)
                    Spacer()
                    
                    HStack{
                        Spacer()
                        NavigationLink {
                            LibraryView()
                        } label: {
                            Image(.articlebutLabel)
                                .resizable()
                                .frame(width: 80, height: 80)
                        }

                    }
                    NavigationLink {
                        NewsView()
                    } label: {
                        MainButtonView(title: "News for Vegas")
                    }
                    NavigationLink {
                        ChoosePlayView()
                    } label: {
                        Image(.playButLabel)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                    }
                    
                }.padding()
            }
            .animation(.linear, value: shadowRadius)
            .onAppear {
                Timer.scheduledTimer(withTimeInterval: 0.5, repeats: true) { _ in
                    shadowRadius.toggle()
                }
            }
        }
    }
}

#Preview {
    MainView()
}
