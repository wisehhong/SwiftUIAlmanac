//
//  ButtonView.swift
//  Swift UI Almanac
//
//  Created by Liam Hong on 4/17/23.
//

import SwiftUI

struct ButtonView: View {
    // special string for typewriter effect
    @State var typeWriterText: String = ""
    // const variables
    let codeTextArray: [String] = [
        "Button(\"Text Here\") {\n\tisBoing.toggle\n}",
        "Button(\"Text Here\") {\n\tisBoing.toggle\n\tbackgroundColor.toggle\n}",
    ]
    let descriptionTextArray: [String] = [
        "A button is a SwiftUI control, which are built-in-views that enable user interaction by default. ",
        "A button control, like a button in reality, initiates an action. Press on the apple button above and observe what it does!",
        "The button does nothing other than bounce as of the moment. But press it again and see what it does now!",
        "By toggling backgroundColor, the button sets the background to a cool bondi blue!",
        "Please go back by pressing the back button on the top, and choose another link!",
    ]
    let iMacColors: [Color] = [Color(6404934), Color(16627751), Color(16089631), Color(14694974), Color(40412)]
    
    // state variables
    @State var descriptionState = 0
    @State var mainState = 0
    @State var isBoing = false
    @State var backgroundColor = false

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
                            .foregroundColor(backgroundColor ? Color(15656406) :.purple)
                            .bold()
                    }
                    else if mainState == 1 {
                        Text(codeTextArray[mainState])
                            .font(.custom("AmericanTypewriter", fixedSize: 20))
                            .foregroundColor(backgroundColor ? Color(15656406) :.purple)
                            .bold()
                    }
                }
                .padding()
                .frame(width: metrics.size.width, height: metrics.size.height * 0.2, alignment: .topLeading)
                // Main section
                VStack {
                    Image("oldlogo")
                        .resizable()
                        .scaledToFit()
                        .shadow(radius: 20)
                        .scaleEffect(isBoing ? 0.25 : 0.5)
                        .opacity(isBoing ? 0.4 : 1.0)
                        .animation(.spring(response: 0.5, dampingFraction: 0.5, blendDuration: 0.5), value: isBoing)
                        .onTapGesture {
                            if isTypeWriterDone {
                                if descriptionState == 1 {
                                descriptionState = 2
                                }
                                else if descriptionState > 1 {
                                    if mainState == 0 {
                                        mainState = 1
                                    }
                                    if descriptionState == 2 {
                                        descriptionState = descriptionState + 1
                                    }
                                }
                            }
                            if descriptionState >= 3 {
                                backgroundColor.toggle()
                            }
                            isBoing.toggle()
                            let secondsToDelay = 0.05
                            DispatchQueue.main.asyncAfter(deadline: .now() + secondsToDelay) {
                                isBoing.toggle()
                            }
                        }

                }
                .frame(width: metrics.size.width, height: metrics.size.height * 0.49)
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
                                .font(.custom("AmericanTypewriter", fixedSize: 22))
                                .multilineTextAlignment(.center)
                                .frame(width: metrics.size.width * 0.5)
                                .position(x: metrics.size.width * 0.65, y: metrics.size.height * 0.185)
                                .onAppear(perform: {
                                    typeWriter(text: descriptionTextArray[descriptionState])
                                })
                        }
                        if descriptionState == 1 {
                            Text(typeWriterText)
                                .font(.custom("AmericanTypewriter", fixedSize: 21))
                                .multilineTextAlignment(.center)
                                .frame(width: metrics.size.width * 0.5)
                                .position(x: metrics.size.width * 0.65, y: metrics.size.height * 0.185)
                                .onAppear(perform: {
                                    typeWriter(text: descriptionTextArray[descriptionState])
                                })
                        }
                        if descriptionState == 2 {
                            Text(typeWriterText)
                                .font(.custom("AmericanTypewriter", fixedSize: 21))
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
                                .font(.custom("AmericanTypewriter", fixedSize: 22))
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
                            else if descriptionState == 1 {
                                return
                            }
                            else if descriptionState == 2 {
                                return
                            }
                            else if descriptionState == 3 {
                                descriptionState = 4
                                typeWriterText = ""
                                return
                            }
                        }
                    }
                }
                .frame(width: metrics.size.width, height: metrics.size.height * 0.40)
            }
            .background(backgroundColor ? Color(1542812) : Color(15656406))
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
