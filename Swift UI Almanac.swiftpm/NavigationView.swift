//
//  NavigationView.swift
//  Swift UI Almanac
//
//  Created by Liam Hong on 4/18/23.
//

import SwiftUI

struct NavigationView: View {
    // special string for typewriter effect
    @State var typeWriterText: String = ""
    // const variables
    let codeTextArray: [String] = [
        "NavigationLink() {\n\tCardPage1\n}",
        "NavigationStack {\n\tNavigationLink() {\n\t\tCardPage1()\n\t}\n}",
    ]
    let descriptionTextArray: [String] = [
        "A navigation link is a view that functions like a button. The user can tap it to navigate to another screen.",
        "To make a navigation link functional, it must be encompassed by a navigation Stack or a navigation split view. They act as containers for views that a link can access.",
        "A navigation stack organizes its views on top of each other.",
        "A navigation split view organizes its views in two or three categories, and arranges them like a list.",
        "In this example, the navigation link is covered by a navigation stack. This leads to the views being organized like a deck of cards.",
        "Click on the navigation link image above to see an actual deck of cards!",
    ]
    let imageScale = 0.95
    
    // state variables
    @State var descriptionState = 0
    @State var mainState = 0
    @State var cardState = 0
    @State var isBoing = false

    var body: some View {
        let isTypeWriterDone = typeWriterText.count == descriptionTextArray[descriptionState].count
        GeometryReader { metrics in
            VStack {
                // Top Spacing
                VStack {
                }
                .frame(height: metrics.size.height * 0.01)
                // Code section
                VStack {
                    if mainState == 0 {
                        Text(codeTextArray[mainState])
                            .font(.custom("AmericanTypewriter", fixedSize: 20))
                            .foregroundColor(.purple)
                            .bold()
                    }
                    else if mainState == 1 {
                        Text(codeTextArray[mainState])
                            .font(.custom("AmericanTypewriter", fixedSize: 20))
                            .foregroundColor(.purple)
                            .bold()
                    }
                }
                .padding()
                .frame(width: metrics.size.width, height: metrics.size.height * 0.22, alignment: .topLeading)
                // Main section
                VStack {
                    if cardState == 0 {
                        Image("cardpile")
                            .resizable()
                            .scaledToFit()
                            .scaleEffect(imageScale)
                            .scaleEffect(isBoing ? 0.5 : imageScale)
                            .opacity(isBoing ? 0.4 : 1.0)
                            .animation(.spring(response: 0.5, dampingFraction: 0.5, blendDuration: 0.5), value: isBoing)
                            .onTapGesture {
                                isBoing.toggle()
                                let secondsToDelay = 0.05
                                DispatchQueue.main.asyncAfter(deadline: .now() + secondsToDelay) {
                                    isBoing.toggle()
                                }
                            }
                    }
                    if cardState == 1 {
                        NavigationLink() {
                            CardPage1()
                        } label: {
                            Image("cardpile")
                                .resizable()
                                .scaledToFit()
                                .scaleEffect(0.9)
                        }
                    }
                }
                .frame(width: metrics.size.width, height: metrics.size.height * 0.47)
                // Description section
                VStack {
                    let isCloseMouth = (typeWriterText.count % 2 == 0) || isTypeWriterDone
                    ZStack {
                        Image("monitor2")
                            .resizable()
                            .scaledToFit()
                        Image(isCloseMouth ? "closemouthfixed" : "openmouthfixed")
                            .resizable()
                            .scaledToFit()
                            .frame(width: metrics.size.width, alignment: .leading)
                            .position(x: metrics.size.width * 0.36, y: isCloseMouth ? metrics.size.height * 0.135 : metrics.size.height * 0.135 + 2)
                        if descriptionState == 0 {
                            Text(typeWriterText)
                                .font(.custom("AmericanTypewriter", fixedSize: 21))
                                .multilineTextAlignment(.center)
                                .frame(width: metrics.size.width * 0.5)
                                .position(x: metrics.size.width * 0.65, y: metrics.size.height * 0.185)
                                .onAppear(perform: {
                                    typeWriter(text: descriptionTextArray[descriptionState])
                                })
                        }
                        if descriptionState == 1 {
                            Text(typeWriterText)
                                .font(.custom("AmericanTypewriter", fixedSize: 18))
                                .multilineTextAlignment(.center)
                                .frame(width: metrics.size.width * 0.5)
                                .position(x: metrics.size.width * 0.65, y: metrics.size.height * 0.185)
                                .onAppear(perform: {
                                    typeWriter(text: descriptionTextArray[descriptionState])
                                })
                        }
                        if descriptionState == 2 {
                            Text(typeWriterText)
                                .font(.custom("AmericanTypewriter", fixedSize: 26.5))
                                .multilineTextAlignment(.center)
                                .frame(width: metrics.size.width * 0.5)
                                .position(x: metrics.size.width * 0.65, y: metrics.size.height * 0.185)
                                .onAppear(perform: {
                                    typeWriter(text: descriptionTextArray[descriptionState])
                                })
                        }
                        if descriptionState == 3 {
                            Text(typeWriterText)
                                .font(.custom("AmericanTypewriter", fixedSize: 22))
                                .multilineTextAlignment(.center)
                                .frame(width: metrics.size.width * 0.5)
                                .position(x: metrics.size.width * 0.65, y: metrics.size.height * 0.185)
                                .onAppear(perform: {
                                    typeWriter(text: descriptionTextArray[descriptionState])
                                })
                        }
                        if descriptionState == 4 {
                            Text(typeWriterText)
                                .font(.custom("AmericanTypewriter", fixedSize: 18.5))
                                .multilineTextAlignment(.center)
                                .frame(width: metrics.size.width * 0.5)
                                .position(x: metrics.size.width * 0.65, y: metrics.size.height * 0.185)
                                .onAppear(perform: {
                                    typeWriter(text: descriptionTextArray[descriptionState])
                                })
                        }
                        if descriptionState == 5 {
                            Text(typeWriterText)
                                .font(.custom("AmericanTypewriter", fixedSize: 25))
                                .multilineTextAlignment(.center)
                                .frame(width: metrics.size.width * 0.5)
                                .position(x: metrics.size.width * 0.65, y: metrics.size.height * 0.185)
                                .onAppear(perform: {
                                    typeWriter(text: descriptionTextArray[descriptionState])
                                })
                        }
                    }
                    .onTapGesture {
                        if isTypeWriterDone {
                            if descriptionState == 0 {
                                descriptionState = 1
                                typeWriterText = ""
                                return
                            }
                            if descriptionState == 1 {
                                descriptionState = 2
                                typeWriterText = ""
                                return
                            }
                            if descriptionState == 2 {
                                descriptionState = 3
                                typeWriterText = ""
                                return
                            }
                            if descriptionState == 3 {
                                descriptionState = 4
                                mainState = 1
                                typeWriterText = ""
                                return
                            }
                            if descriptionState == 4 {
                                descriptionState = 5
                                cardState = 1
                                typeWriterText = ""
                                return
                            }
                        }
                    }
                }
                .frame(width: metrics.size.width, height: metrics.size.height * 0.40)
            }
            .background(Color(15656406))
            .accentColor(Color(15656406))
        }
    }
    
    func typeWriter(text: String, at position: Int = 0) {
        if position == 0 {
            typeWriterText = ""
        }
        if position < text.count {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.06) {
                typeWriterText.append(text[text.index(text.startIndex, offsetBy: position)])
                typeWriter(text: text, at: position + 1)
            }
        }
    }
}
