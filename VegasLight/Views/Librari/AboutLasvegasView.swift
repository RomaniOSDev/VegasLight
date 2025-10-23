//
//  AboutLasvegasView.swift
//  VegasLight
//
//  Created by Роман Главацкий on 23.10.2025.
//

import SwiftUI

struct AboutLasvegasView: View {
    var body: some View {
        ZStack{
            MainBackView()
            VStack {
                ScrollView {
                    Image(.about)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .cornerRadius(10)
                    Text("Las Vegas,[a] colloquially referred to as Vegas, is the most populous city in the U.S. state of Nevada and the seat of Clark County. It is the 24th-most populous city in the United States, with 641,903 residents at the 2020 census.[11] The Las Vegas metropolitan area has an estimated 2.4 million residents and is the 29th-largest metropolitan area in the country. Las Vegas is an internationally renowned major resort city, known primarily for its gambling, shopping, fine dining, entertainment, and nightlife. Most of these venues are located in downtown Las Vegas or on the Las Vegas Strip, which is outside city limits in the unincorporated towns of Paradise and Winchester. The Las Vegas Valley serves as the leading financial, commercial, and cultural center in Nevada.\n\n Las Vegas was settled in 1905 and officially incorporated in 1911.[12] At the close of the 20th century, it was the most populated North American city founded within that century. Population growth has accelerated since the 1960s and into the 21st century, and between 1990 and 2000 the population increased by 85.2%.\n\n The city bills itself as the Entertainment Capital of the World, and is famous for its luxurious and large casino-hotels. As of 2023, Las Vegas attracts over 40.8 million visitors annually,[13] making it one of the most visited cities in the United States and consistently ranking among the world's top tourist destinations.[14][15] It is the third most popular U.S. destination for business conventions[16] and a global leader in the hospitality industry.[17] The city's tolerance for numerous forms of adult entertainment has earned it the nickname Sin City,[18] and has made it a popular setting for films, literature, television programs, commercials and music videos.")
                        .foregroundStyle(.white)
                    Image(.about2)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .cornerRadius(10)
                    Text("The city's elevation is approximately 2,030 ft (620 m) above sea level, though the surrounding peaks reach elevations of over 10,000 feet (3,000 m) and act as barriers to the strong flow of moisture from the surrounding area. According to the United States Census Bureau, the city has an area of 135.86 sq mi (351.9 km2), of which 135.81 sq mi (351.7 km2) is land and 0.05 sq mi (0.13 km2) (0.03%) is water.\n\n After Alaska and California, Nevada is the third most seismically active state in the U.S. It has been estimated by the United States Geological Survey (USGS) that over the next 50 years, there is a 10–20% chance of an M6.0 or greater earthquake occurring within 50 km (31 mi) of Las Vegas.[36]\n\n Within the city are many lawns, trees, and other greenery. Due to water resource issues, there has been a movement to encourage xeriscapes. Another part of conservation efforts is scheduled watering days for residential landscaping. A U.S. Environmental Protection Agency grant in 2008 funded a program that analyzed and forecast growth and environmental effects through 2019")
                        .foregroundStyle(.white)
                    
                }
            }.padding()
        }
    }
}

#Preview {
    AboutLasvegasView()
}
