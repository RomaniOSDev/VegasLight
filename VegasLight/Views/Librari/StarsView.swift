//
//  StarsView.swift
//  VegasLight
//
//  Created by Роман Главацкий on 23.10.2025.
//

import SwiftUI

struct StarsView: View {
    @State private var shadowRadius = false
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
                                        .shadow(color: .yellow, radius: shadowRadius ? 20 : 10)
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
    
    var note: String{
        switch self {
        case .elvis:
            return "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.  Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum."
        case .frank:
            return "Francis Albert Sinatra (/sɪˈnɑːtrə/; December 12, 1915 – May 14, 1998) was an American singer and actor. Nicknamed the 'Chairman of the Board' and Ol' Blue Eyes, he is regarded as one of the most popular entertainers of the 20th century.[1] Sinatra is among the world's best-selling music artists, with an estimated 150 million record sales globally.\n\n Born to Italian immigrants in Hoboken, New Jersey, Sinatra began his musical career in the swing era and was influenced by the easy-listening vocal style of Bing Crosby.[4] He joined the Harry James band as the vocalist in 1939 before finding success as a solo artist after signing with Columbia Records four years later, becoming the idol of the 'bobby soxers'. In 1946, Sinatra released his debut album, The Voice of Frank Sinatra. He then signed with Capitol Records and released several albums with arrangements by Nelson Riddle, notably In the Wee Small Hours (1955) and Songs for Swingin' Lovers! (1956). In 1960, Sinatra left Capitol Records to start his own record label, Reprise Records, releasing a string of successful albums. He collaborated with Count Basie on Sinatra-Basie: An Historic Musical First (1962) and It Might as Well Be Swing (1964). In 1965, he recorded September of My Years and starred in the Emmy-winning television special Frank Sinatra: A Man and His Music. After releasing Sinatra at the Sands the following year, Sinatra recorded one of his most famous collaborations with Tom Jobim, Francis Albert Sinatra & Antonio Carlos Jobim. It was followed by 1968's Francis A. & Edward K. with Duke Ellington. Sinatra retired in 1971 following the release of My Way but came out of retirement two years later. He recorded several albums and released New York, New York in 1980. \n\nSinatra also forged a highly successful acting career. After winning the Academy Award for Best Supporting Actor for From Here to Eternity (1953), he starred in The Man with the Golden Arm (1955) and The Manchurian Candidate (1962). Sinatra also appeared in musicals such as On the Town (1949); Guys and Dolls (1955); High Society (1956); and Pal Joey (1957), the last of which won him a Golden Globe Award. Toward the end of his career, Sinatra frequently played detectives, including the title character in Tony Rome (1967) and the titular The Detective (1968). He received the Golden Globe Cecil B. DeMille Award in 1971. Sinatra also directed a single film in his career, the anti-war drama None but the Brave (1965). On television, The Frank Sinatra Show began on CBS in 1950, and Sinatra continued to make appearances on television throughout the 1950s and 1960s. \n\nSinatra was recognized at the Kennedy Center Honors in 1983, awarded the Presidential Medal of Freedom in 1985, and received the Congressional Gold Medal in 1997. He earned 11 Grammy Awards, including the Grammy Trustees Award, Grammy Legend Award, and the Grammy Lifetime Achievement Award. American music critic Robert Christgau called Sinatra the greatest singer of the 20th century and he continues to be regarded as an iconic figure."
        case .celine:
            return "Céline Marie Claudette Dion[b] (born 30 March 1968)[3] is a Canadian singer. Referred to as the Queen of Power Ballads, her powerful, technically skilled vocals and commercially successful works have had a significant impact on popular music. With over 200 million records sold worldwide, Dion is the best-selling Canadian recording artist, the best-selling French-language artist, and one of the best-selling musical artists of all time. \n\nBorn into a large family in Charlemagne, Quebec, Dion was discovered by her future manager and husband, René Angélil, and emerged as a teen star in her home country with eight French-language albums during the 1980s. She gained international recognition by winning the Eurovision Song Contest 1988, where she represented Switzerland with the song Ne partez pas sans moi. Dion went on to release twelve English-language albums. The Colour of My Love (1993), Falling into You (1996), Let's Talk About Love (1997), and All the Way... A Decade of Song (1999) all rank among the best-selling albums of all time. Her catalog of high-charting tracks includes Beauty and the Beast, The Power of Love, Think Twice, To Love You More, Because You Loved Me, It's All Coming Back to Me Now, All by Myself, I'm Your Angel, That's the Way It Is, I'm Alive, and My Heart Will Go On—the theme for the 1997 film Titanic, which is the second-best-selling single by a woman. \n\nDion continued releasing French-language albums between each English record, with D'eux (1995) becoming the best-selling French-language album of all time. She also built her reputation as a successful live performer, with the Let's Talk About Love World Tour (1998–1999) and the Taking Chances World Tour (2008–2009)—which rank among the highest-grossing concert tours of the 1990s and the 2000s, respectively—as well as A New Day... (2003–2007), the highest-grossing concert residency of all time. Los Angeles Times named her the top-earning artist of the 2000s, with combined album sales and concert revenue exceeding $747 million. In 2022, Dion canceled her Courage World Tour due to a diagnosis with stiff-person syndrome. \n\nDion's accolades include 5 Grammy Awards, 20 Juno Awards and a recognition from the International Federation of the Phonographic Industry for selling over 50 million albums in Europe.[6] Seven of her albums have sold at least 10 million copies worldwide, the second most among women in history. She was ranked among the greatest women in music by VH1 and the greatest voices in music by MTV. Dion is one of the highest-grossing touring artists in history and the second woman to accumulate US$1 billion in concert revenue. One of the wealthiest musicians in the world, Forbes ranked her the highest-paid female musician of 1997, 1998, 2004, and 2006. She received honorary doctorates in music from the Berklee College of Music and the Université Laval. Dion was conferred with the Legion of Honor, the highest French order of merit, and was elevated to the Companion of the Order of Canada."
        case .wayne:
            return "Carson Wayne Newton (born April 3, 1942), also known as Mr. Las Vegas, is an American singer and actor. One of the most popular singers in the United States from the mid-to-late 20th century, Newton remains one of the best-known entertainers in Las Vegas and has performed there since 1958, headlining since 1963. He is known by other nicknames such as The Midnight Idol and Mr. Entertainment. \n\nOne of the city's most popular performers, The Washington Post describes Newton as America's number one night club act and at his peak being more prominent in Las Vegas than both Sinatra and Presley. Newton is the highest-grossing entertainer in Las Vegas history. Throughout his career, Newton has appeared in a number of movies and television shows. /n/nHis well known songs include Danke Schoen (1963), Summer Wind (1965), Red Roses for a Blue Lady (1965), Daddy, Don't You Walk So Fast (1972) and Years (1980). Danke Schoen is Newton's signature song and was notably used in the 1986 movie Ferris Bueller's Day Off."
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
