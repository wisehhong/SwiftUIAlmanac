//
//  IntroView.swift
//  Swift UI Almanac
//
//  Created by Liam Hong on 4/16/23.
//

import SwiftUI

struct IntroView: View {
    // const
    let macWhite = Color(15656406)
    let macGray = Color(4079166)
    let stringArray: [String] = [
        "Hey you!",
        "Yeah you.",
        "Are you having trouble understanding what a SwiftUI view is or remembering what sort of basic SwiftUI views there are?",
        "If so, then fear not!",
        "By following through, you'll learn all about the basic views of SwiftUI, the fundamental building blocks of an app's user interface!",
    ]
    
    // state var
    @State private var introState = 0
    @State private var isTextAppeared: [Bool] = [
        false,
        false,
        false,
        false,
        false,
    ]
    @State private var isLinkAppeared: [Bool] = [
        false,
        false,
        false,
        false,
    ]
    @State private var isBoing: [Bool] = [
        false,
        false,
    ]
    //var that opens endingScene link
    @State private var isEnded : [Bool] = [
        false,
        false,
        false,
        false
    ]
    
    var body: some View {
        // gretting
        if introState == 0 {
            VStack {
                Text(stringArray[0])
                    .font(.custom("AmericanTypewriter", fixedSize: 45))
                    .bold()
                    .padding()
                    .onAppear() {
                        withAnimation(Animation .easeIn(duration: 0.90621)) {
                            isTextAppeared[0] = true
                        }
                    }
                    .opacity(isTextAppeared[0] ? 1 : 0)
                    .scaleEffect(isBoing[0] ? 0.5 : 1.0)
                    .opacity(isBoing[0] ? 0.4 : 1.0)
                    .animation(.spring(response: 0.5, dampingFraction: 0.5, blendDuration: 0.5), value: isBoing[0])
                    .onTapGesture {
                        isBoing[0].toggle()
                        let secondsToDelay = 0.05
                        DispatchQueue.main.asyncAfter(deadline: .now() + secondsToDelay) {
                            isBoing[0].toggle()
                        }
                    }
                Text(stringArray[1])
                    .opacity(isTextAppeared[1] ? 1 : 0)
                    .font(.custom("AmericanTypewriter", fixedSize: 20))
                    .onAppear() {
                        let secondsToDelay = 1.0
                        DispatchQueue.main.asyncAfter(deadline: .now() + secondsToDelay) {
                            withAnimation(Animation .easeIn(duration: 0.90621)) {
                                isTextAppeared[1] = true
                            }
                        }
                    }
                    .scaleEffect(isBoing[1] ? 0.5 : 1.0)
                    .opacity(isBoing[1] ? 0.4 : 1.0)
                    .animation(.spring(response: 0.5, dampingFraction: 0.5, blendDuration: 0.5), value: isBoing[1])
                    .onTapGesture {
                        isBoing[1].toggle()
                        let secondsToDelay = 0.05
                        DispatchQueue.main.asyncAfter(deadline: .now() + secondsToDelay) {
                            isBoing[1].toggle()
                        }
                    }
            }
            .frame(minWidth: 0, maxWidth: .infinity, minHeight: 0, maxHeight: .infinity)
            .background(macWhite)
            .onTapGesture(perform: {
                introState = 1
            })
        }
        else if introState == 1 {
            VStack {
                Text(stringArray[2])
                    .font(.custom("AmericanTypewriter", fixedSize: 30))
                    .multilineTextAlignment(.center)
                    .padding([.top, .bottom, .leading, .trailing], 27)
                    .onAppear() {
                        withAnimation(Animation .easeIn(duration: 0.90621)) {
                            isTextAppeared[2] = true
                        }
                    }
                    .opacity(isTextAppeared[2] ? 1 : 0)
            }
            .frame(minWidth: 0, maxWidth: .infinity, minHeight: 0, maxHeight: .infinity)
            .background(macWhite)
            .onTapGesture(perform: {
                introState = 2
            })
        }
        else if introState == 2 {
            VStack {
                Text(stringArray[3])
                    .font(.custom("AmericanTypewriter", fixedSize: 30))
                    .bold()
                    .multilineTextAlignment(.center)
                    .onAppear() {
                        withAnimation(Animation .easeIn(duration: 0.90621)) {
                            isTextAppeared[3] = true
                        }
                    }
                    .opacity(isTextAppeared[3] ? 1 : 0)

                Text(stringArray[4])
                    .font(.custom("AmericanTypewriter", fixedSize: 30))
                    .multilineTextAlignment(.center)
                    .padding([.top, .bottom, .leading, .trailing], 27)
                    .onAppear() {
                        withAnimation(Animation .easeIn(duration: 0.90621)) {
                            isTextAppeared[4] = true
                        }
                    }
                    .opacity(isTextAppeared[4] ? 1 : 0)
            }
            .frame(minWidth: 0, maxWidth: .infinity, minHeight: 0, maxHeight: .infinity)
            .background(macWhite)
            .onTapGesture(perform: {
                introState = 3
            })
        }
        // navigation link
        else if introState == 3 {
            NavigationStack {
                VStack {
                    Text("Almanac")
                        .multilineTextAlignment(.leading)
                        .frame(alignment: .topLeading)
                        .font(.custom("AmericanTypewriter", fixedSize: 60))
                        .bold()

                    NavigationLink("Text") {
                        TextView()
                    }
                    .simultaneousGesture(TapGesture().onEnded {
                        print("TAPPED")
                        let secondsToDelay = 0.3
                        DispatchQueue.main.asyncAfter(deadline: .now() + secondsToDelay) {
                            isEnded[0] = true
                        }
                    })
                    .padding()
                    .foregroundColor(isEnded[0] ? .purple : .blue)
                    .font(.custom("AmericanTypewriter", fixedSize: 40))
                    .onAppear() {
                        withAnimation(Animation .easeIn(duration: 0.90621)) {
                            isLinkAppeared[0] = true
                        }
                    }
                    .opacity(isLinkAppeared[0] ? 1 : 0)
                    
                    NavigationLink("Image") {
                        ImageView()
                    }
                    .simultaneousGesture(TapGesture().onEnded {
                        print("TAPPED")
                        let secondsToDelay = 0.3
                        DispatchQueue.main.asyncAfter(deadline: .now() + secondsToDelay) {
                            isEnded[1] = true
                        }
                    })
                    .padding()
                    .foregroundColor(isEnded[1] ? .purple : .blue)
                    .font(.custom("AmericanTypewriter", fixedSize: 40))
                    .onAppear() {
                        let secondsToDelay = 0.5
                        DispatchQueue.main.asyncAfter(deadline: .now() + secondsToDelay) {
                            withAnimation(Animation .easeIn(duration: 0.90621)) {
                                isLinkAppeared[1] = true
                            }
                        }
                    }
                    .opacity(isLinkAppeared[1] ? 1 : 0)
                    
                    NavigationLink("Button") {
                        ButtonView()
                    }
                    .simultaneousGesture(TapGesture().onEnded {
                        print("TAPPED")
                        let secondsToDelay = 0.3
                        DispatchQueue.main.asyncAfter(deadline: .now() + secondsToDelay) {
                            isEnded[2] = true
                        }
                    })
                    .padding()
                    .foregroundColor(isEnded[2] ? .purple : .blue)
                    .font(.custom("AmericanTypewriter", fixedSize: 40))
                    .onAppear() {
                        let secondsToDelay = 1.0
                        DispatchQueue.main.asyncAfter(deadline: .now() + secondsToDelay) {
                            withAnimation(Animation .easeIn(duration: 0.90621)) {
                                isLinkAppeared[2] = true
                            }
                        }
                    }
                    .opacity(isLinkAppeared[2] ? 1 : 0)
                    
                    NavigationLink("Nav. Link") {
                        NavigationView()
                    }
                    .simultaneousGesture(TapGesture().onEnded {
                        print("TAPPED")
                        let secondsToDelay = 0.3
                        DispatchQueue.main.asyncAfter(deadline: .now() + secondsToDelay) {
                            isEnded[3] = true
                        }
                    })
                    .padding()
                    .foregroundColor(isEnded[3] ? .purple : .blue)
                    .font(.custom("AmericanTypewriter", fixedSize: 40))
                    .onAppear() {
                        let secondsToDelay = 1.5
                        DispatchQueue.main.asyncAfter(deadline: .now() + secondsToDelay) {
                            withAnimation(Animation .easeIn(duration: 0.90621)) {
                                isLinkAppeared[3] = true
                            }
                        }
                    }
                    .opacity(isLinkAppeared[3] ? 1 : 0)
                    
                    if isEnded[0] && isEnded[1] && isEnded[2] && isEnded[3] {
                        NavigationLink("An Ending") {
                            EndingScene()
                        }
                        .foregroundColor(Color(15376172))
                        .shadow(color: Color(16759075),radius: 10)
                        .font(.custom("AmericanTypewriter", fixedSize: 40))
                    }
                }
                .frame(minWidth: 0, maxWidth: .infinity, minHeight: 0, maxHeight: .infinity)
                .background(macWhite)
            }
        }
    }
}
