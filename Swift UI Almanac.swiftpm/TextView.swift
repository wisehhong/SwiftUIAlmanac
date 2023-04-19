//
//  TextView.swift
//  Swift UI Almanac
//
//  Created by Liam Hong on 4/16/23.
//

import SwiftUI

struct TextView: View {
    // special string for typewriter effect
    @State var typeWriterText: String = ""
    // const variables
    let macWhite = Color(15656406)
    
    let codeTextArray: [String] = [
        "Text(\"This is a text view!\")",
        "Text(\"Click this text view!\")",
        "Text(\"You clicked the text!\")\n\t.foregroundColor(.blue)",
    ]
    let mainTextArray: [String] = [
        "This is a text view!",
        "Click this text view!",
        "You clicked the text!",
    ]
    let descriptionTextArray: [String] = [
        "Above is a text view, a view that displays one or more lines of text.",
        "Text views can be modified using many instance methods. Try one out by pressing the text above!",
        "The .foregroundColor modifier changes the text's color! Other instance methods can also change scale, set alignment, and alter the font!",
        "Please go back by pressing the back button on the top, and choose another link!",
    ]
    // state variables
    @State var mainState = 0
    @State var descriptionState = 0
    
    var body: some View {
        let isTypeWriterDone = typeWriterText.count == descriptionTextArray[descriptionState].count

        GeometryReader { metrics in
            VStack {
                // top spacing
                VStack {
                }
                .frame(height: metrics.size.height * 0.01)
                // code section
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
                    else if mainState == 2 {
                        Text(codeTextArray[mainState])
                            .font(.custom("AmericanTypewriter", fixedSize: 20))
                            .foregroundColor(.purple)
                            .bold()
                    }
                }
                .padding()
                .frame(width: metrics.size.width, height: metrics.size.height * 0.12, alignment: .topLeading)
                // main section
                VStack {
                    if mainState == 0 {
                        Text(mainTextArray[mainState])
                            .font(.custom("AmericanTypewriter", fixedSize: 34))
                            .bold()
                    }
                    else if mainState == 1 {
                        Text(mainTextArray[mainState])
                            .font(.custom("AmericanTypewriter", fixedSize: 34))
                            .bold()
                    }
                    else if mainState == 2 {
                        Text(mainTextArray[mainState])
                            .font(.custom("AmericanTypewriter", fixedSize: 34))
                            .bold()
                            .animation(.default)
                            .foregroundColor(.blue)
                        }
                    }
                    .frame(width: metrics.size.width, height: metrics.size.height * 0.57)
                    .onTapGesture {
                        if isTypeWriterDone {
                            if mainState == 1 {
                                mainState = 2
                                descriptionState = descriptionState + 1
                                return
                            }
                        }
                    }
                // desc section
                VStack {
                    let isCloseMouth = (typeWriterText.count % 2 == 0) || isTypeWriterDone
                    ZStack{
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
                                .font(.custom("AmericanTypewriter", fixedSize: 27))
                                .multilineTextAlignment(.center)
                                .frame(width: metrics.size.width * 0.5)
                                .position(x: metrics.size.width * 0.65, y: metrics.size.height * 0.185)
                                .onAppear(perform: {
                                    typeWriter(text: descriptionTextArray[descriptionState])
                                })
                        }
                        if descriptionState == 1 {
                            Text(typeWriterText)
                                .font(.custom("AmericanTypewriter", fixedSize: 22))
                                .multilineTextAlignment(.center)
                                .frame(width: metrics.size.width * 0.5)
                                .position(x: metrics.size.width * 0.65, y: metrics.size.height * 0.185)
                                .onAppear(perform: {
                                    typeWriter(text: descriptionTextArray[descriptionState])
                                })
                        }
                        if descriptionState == 2 {
                            Text(typeWriterText)
                                .font(.custom("AmericanTypewriter", fixedSize: 19))
                                .multilineTextAlignment(.center)
                                .frame(width: metrics.size.width * 0.5)
                                .position(x: metrics.size.width * 0.65, y: metrics.size.height * 0.185)
                                .onAppear(perform: {
                                    typeWriter(text: descriptionTextArray[descriptionState])
                                })
                        }
                        if descriptionState == 3 {
                            Text(typeWriterText)
                                .font(.custom("AmericanTypewriter", fixedSize: 24))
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
                                mainState = 1
                                descriptionState = 1
                                typeWriterText = ""
                                return
                            }
                            else if descriptionState == 1 {
                                return
                            }
                            else if descriptionState == 2 {
                                descriptionState = 3
                                typeWriterText = ""
                                return
                            }
                        }
                    }
                }
                .frame(width: metrics.size.width, height: metrics.size.height * 0.40)
              }
            .background(macWhite)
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
