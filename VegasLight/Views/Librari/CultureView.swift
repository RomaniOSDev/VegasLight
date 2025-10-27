//
//  CultureView.swift
//  VegasLight
//
//  Created by Роман Главацкий on 27.10.2025.
//

import SwiftUI

struct CultureView: View {
    @State private var shadowRadius = false
    var body: some View {
        ZStack{
            MainBackView()
            VStack{
                ScrollView {
                    ForEach(Cult.allCases, id: \.self) { cult in
                        VStack(alignment: .leading) {
                            ZStack(alignment: .bottomTrailing) {
                                Image(cult.image)
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                NavigationLink {
                                   CultSimpleView(cult: cult)
                                } label: {
                                    Image(.readLabel)
                                        .resizable()
                                        .shadow(color: .yellow, radius: shadowRadius ? 20 : 10)
                                        .frame(width: 170, height: 60)
                                        .padding()
                                }

                                
                            }.clipShape(RoundedRectangle(cornerRadius: 10))
                            Text(cult.name)
                                .foregroundStyle(.white)
                                .font(.system(size: 25, weight: .heavy, design: .monospaced))
                        }
                    }
                }
                .animation(.linear, value: shadowRadius)
                .onAppear {
                    Timer.scheduledTimer(withTimeInterval: 0.5, repeats: true) { _ in
                        shadowRadius.toggle()
                    }
                }
            }.padding()
        }
    }
}

#Preview {
    CultureView()
}

enum Cult: CaseIterable{
    case strip
    case fotnan
    case resort
    case street
    case tower
    
    var name: String{
        switch self {
        case .strip:
            return "The Strip"
        case .fotnan:
            return "Bellagio Fountains"
        case .resort:
            return "The Venetian Resort"
        case .street:
            return "Fremont Street Experience"
        case .tower:
            return "Stratosphere Tower"
        }
    }
    
    var note: String{
        switch self {
        
        case .strip:
            return "The Las Vegas Strip is a stretch of Las Vegas Boulevard in Clark County, Nevada, that is known for its concentration of resort hotels and casinos. The Strip, as it is known, is about 4.2 mi (6.8 km) long, and is immediately south of the Las Vegas city limits in the unincorporated towns of Paradise and Winchester, but is often referred to simply as Las Vegas. \n\nMany of the largest hotel casino and resort properties in the world are on the Strip. Its hotels, casinos, restaurants, residential high-rises, entertainment offerings, and skyline have established the Strip as one of the most popular and iconic tourist destinations in the world and is one of the driving forces for Las Vegas's economy. Most of the Strip has been designated as an All-American Road, and the North and South Las Vegas Strip routes are classified as Nevada Scenic Byways and National Scenic Byways."
        case .fotnan:
            return "Fountains of Bellagio is a free attraction at the Bellagio resort, located on the Las Vegas Strip in Paradise, Nevada. It consists of a musical fountain show performed in an 8.5-acre (3.4 ha) man-made lake in front of the resort. The show uses 1,214 water nozzles and 4,792 lights. The fountains shoot as high as 460 feet (140 m). Stages are sometimes built on the lake to host events, such as musical performances, that incorporate the fountain show. \n\nIt was conceived by owner Steve Wynn, and built by the design firm WET. Work began on the fountain show in 1995, and it opened with the resort on October 15, 1998. The attraction was built for $40 million, making it one of the most expensive fountains in the world. The Fountains of Bellagio have appeared in numerous films. It is a signature attraction for Las Vegas, and one of the most photographed places in the United States. It was the largest fountain show in the world until The Dubai Fountain opened in 2009."
        case .resort:
            return "The Venetian Las Vegas is a luxury hotel and casino resort located on the Las Vegas Strip in Paradise, Nevada, United States. It is owned by Vici Properties and operated by Apollo Global Management. It was developed by businessman Sheldon Adelson through his company, Las Vegas Sands. The Venetian was built on the former site of the Sands Hotel and Casino, which was closed and demolished in 1996. \n\nConstruction on the Venetian began in April 1997, and the resort opened on May 4, 1999. Some amenities had yet to be finished, with construction continuing until the end of the year. Subcontractors later filed mechanic's liens against the resort for unpaid work, leading to lengthy litigation. The Venetian also feuded with the Culinary Workers Union regarding Adelson's decision to open the property as a non-union resort. \n\nThe Venetian was designed by Stubbins Associates and Wimberly Allison Tong & Goo. The resort is themed after Venice and has replicas of numerous landmarks from the city, including a canal with gondola rides. The Venetian includes a 120,000 sq ft (11,000 m2) casino and opened with 3,036 suites in a 35-story tower. A 12-story tower, the Venezia, was completed in 2003, bringing the room count to 4,049. The Palazzo, a sister property with its own hotel and casino, opened north of the Venetian in 2007. If considered as a single property, the Venetian-Palazzo complex ranks as the second-largest hotel in the world, with approximately 7,100 rooms. \n\nThe Venetian was built to accommodate convention-goers in particular, as Adelson felt that this demographic was underserved in Las Vegas. The resort includes its own meeting space, as well as the adjoining Venetian Expo. The property also includes the Grand Canal Shoppes, and was home to the Guggenheim Hermitage Museum from 2001 to 2008. The Venetian has several performance venues, which have hosted entertainment such as the Blue Man Group (2005–2012), Phantom: The Las Vegas Spectacular (2006–2012), and Human Nature (2013–2020). A sphere-shaped venue and arena, known as simply Sphere, opened in September 2023. \n\nBy the end of 2020, Las Vegas Sands sought to focus on its Macau properties, which include The Venetian Macao. In February 2022, Apollo Global Management acquired the operations of the Venetian, Palazzo, and Venetian Expo for $2.25 billion, while Vici Properties purchased the land beneath the facilities for $4 billion. The Venetian and Palazzo approved labor contracts with the Culinary Workers Union in 2024, making them the last resort properties on the Strip to unionize."
        case .street:
            return "The Fremont Street Experience (FSE) is a pedestrian mall and attraction in downtown Las Vegas, Nevada. The FSE occupies the westernmost five blocks of Fremont Street, including the area known for years as Glitter Gulch, and portions of some other adjacent streets. \n\nThe central attraction is a barrel vault canopy, 90 ft (27 m) high at the peak and four blocks, or about 1,375 ft (419 m), in length. \n\nWhile Las Vegas is known for never turning the outside casino lights off, each show begins by turning off the lights on all of the buildings, including the casinos, under the canopy. Before each show, one bidirectional street that crosses the Experience is blocked off for safety. \n\nConcerts, usually free, are also held on three stages. The venue has become a major tourist attraction for downtown Las Vegas, and is also the location of the SlotZilla zip lines and the city's annual New Year's Eve celebration."
        case .tower:
            return "The Strat[a] (formerly the Stratosphere) is a hotel and casino in Las Vegas, Nevada, United States. It includes a 1,149 ft (350.2 m) observation tower, the tallest in the United States. It is also the second-tallest observation tower in the Western Hemisphere, surpassed only by the CN Tower in Toronto, Ontario. The top of the tower includes a revolving restaurant, lounges, observation decks, and several thrill rides. The hotel and casino are at the base of the tower, and the resort also includes a showroom and a shopping mall. The Strat is within city limits on Las Vegas Boulevard, just north of the Las Vegas Strip. The resort is sometimes considered a Strip property, but Clark County does not officially recognize it as such, saying the Strip does not extend into the city. \n\nPart of the property was previously occupied by Vegas World, a hotel and casino Bob Stupak opened in 1979. A decade after its opening, Stupak announced plans for a giant neon sign for Vegas World, to be built on adjacent property. The idea soon evolved into an observation tower with a rooftop restaurant. Construction of the Stratosphere Tower began in 1992. A fire of unknown origin occurred on the tower in August 1993, during construction. Stupak then had difficulty acquiring funds to finish the tower. To complete the project, he partnered with Grand Casinos, owned by his poker friend Lyle Berman. \n\nThe tower was originally proposed with a height of 1,012 ft (308 m). But in 1994, Stupak considered extending the height to 1,825 ft (556 m), seeking the title of tallest free-standing structure in the world. The Federal Aviation Administration opposed the new height, and the city ultimately rejected it, but allowed Stupak to go as high as 1,149 ft (350 m). Vegas World closed on February 1, 1995, and its hotel towers were remodeled to serve as the hotel for the Stratosphere. New hotel towers were built to accompany the existing buildings. The observation tower, which cost $70 million to build, was topped off on November 4, 1995. \n\nThe $550 million Stratosphere complex opened on April 30, 1996. Parts of the resort were unfinished at the time, including a hotel tower and sections of the shopping mall. The Stratosphere was built in a crime-ridden neighborhood known as Naked City. The resort struggled financially during its first year for a number of reasons, including its location away from the Strip and other resorts. Marketing was also limited, as Berman initially believed the tower had generated enough publicity on its own. The unfinished facilities were another factor in the resort's low revenue. \n\nStratosphere Corporation filed for Chapter 11 bankruptcy in 1997, and businessman Carl Icahn purchased the resort in 1998. Icahn had the remaining hotel rooms finished in 2001 as part of a $65 million renovation project. The resort became profitable under his ownership by targeting value-conscious visitors. In 2004, ownership was transferred to Icahn's company, American Casino & Entertainment Properties (ACEP). Whitehall Street Real Estate Funds purchased ACEP and the Stratosphere in 2008. Two years later, ACEP carried out a $20 million renovation that included remodeling the hotel rooms. Other renovations continued into 2012. Golden Entertainment purchased ACEP and the Stratosphere in 2017, and additional renovations began in 2018, continuing into 2020. The resort was rebranded as The Strat on January 22, 2020."
        }
    }
    
    var image: ImageResource{
        switch self {
            
        case .strip:
            return .strip
        case .fotnan:
            return .fontan
        case .resort:
            return .resort
        case .street:
            return .street
        case .tower:
            return .tower
        }
    }
}

