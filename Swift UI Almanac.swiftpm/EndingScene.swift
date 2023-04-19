//
//  EndingScene.swift
//  Swift UI Almanac
//
//  Created by Liam Hong on 4/18/23.
//

import SwiftUI

struct EndingScene: View {
    // special string for typewriter effect
    @State var typeWriterText: String = ""
    @State var typeWriterText2: String = ""
    //let arrays
    let descriptionText1 = "Thank you for playing!"
    let macWhite = Color(15656406)
    //State var
    @State var isTextAppeared = false
    @State var isTextAppeared2 = false

    
    var body: some View {
        VStack() {
            Text(typeWriterText)
                .bold()
                .padding()
                .font(.custom("AmericanTypewriter", fixedSize: 30))
                .onAppear(perform: {
                    typeWriter(text: descriptionText1)
                })
            Image("endscenefixed")
                .resizable()
                .scaledToFit()
                .scaleEffect(0.9)
                .onAppear() {
                    let secondsToDelay = 1.40
                    DispatchQueue.main.asyncAfter(deadline: .now() + secondsToDelay) {
                        withAnimation(Animation .easeIn(duration: 1.30621)) {
                            isTextAppeared2 = true
                        }
                    }
                }
                .opacity(isTextAppeared2 ? 1 : 0)
            Text("I hope you learned something worthwhile about SwiftUI's views from this app!")
                .padding()
                .font(.custom("AmericanTypewriter", fixedSize: 20))
                .multilineTextAlignment(.center)
                .onAppear() {
                    let secondsToDelay = 2.40
                    DispatchQueue.main.asyncAfter(deadline: .now() + secondsToDelay) {
                        withAnimation(Animation .easeIn(duration: 1.30621)) {
                            isTextAppeared = true
                        }
                    }
                }
                .opacity(isTextAppeared ? 1 : 0)
        }
        .frame(minWidth: 0, maxWidth: .infinity, minHeight: 0, maxHeight: .infinity)
        .background(macWhite)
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
