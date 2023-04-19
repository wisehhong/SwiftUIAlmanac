//
//  ImageView.swift
//  Swift UI Almanac
//
//  Created by Liam Hong on 4/17/23.
//

import SwiftUI

struct ImageView: View {
    // special string for typewriter effect
    @State var typeWriterText: String = ""
    // const variables
    let macWhite = Color(15656406)
    let allColors: [Color] = [.pink, .red, .orange, .yellow, .green, .mint, .teal, .cyan, .blue, .indigo, .purple, .brown, .gray]
    let codeTextArray: [String] = [
        "Image(imagefilename)",
        "Image(imagefilename)\n\t.colorMultiply(selectedColor)",
    ]
    //let mainTextArray: [String] = [
        //"This is a text view!",
        //"Click this text view!",
        //"You clicked the text!",
    //]
    let descriptionTextArray: [String] = [
        "The image view can display an image from many sources, such as from a file in the asset library.",
        "Images can be modified by an instance method, like .colorMultiply. Try it out by pressing the text above!",
        ".Colormultiply applies an opaque coat of color over its image, and pressing the text selects a random color to apply.",
        "Please go back by pressing the back button on the top, and choose another link!",
    ]

    // state variables
    @State var descriptionState = 0
    @State var mainState = 0
    @State var selectedColor = Color.white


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
                .frame(width: metrics.size.width, height: metrics.size.height * 0.12, alignment: .topLeading)
                // Main section
                VStack {
                    Image("spritesheet")
                        .resizable()
                        .scaledToFit()
                        .cornerRadius(10)
                        .scaleEffect(0.90)
                        .colorMultiply(selectedColor)
                    if mainState == 0 {
                        Text("spritesheet.png")
                            .font(.custom("AmericanTypewriter", fixedSize: 30))
                            .foregroundColor(.blue)
                    }
                    if mainState == 1 {
                        Button("Press me!") {
                            selectedColor = allColors.randomElement()!
                            if isTypeWriterDone {
                                if descriptionState == 1 {
                                    descriptionState = descriptionState + 1
                                    return
                                }
                            }
                        }
                        .font(.custom("AmericanTypewriter", fixedSize: 30))
                        .bold()
                        .foregroundColor(.blue)
                    }
                }
                .frame(width: metrics.size.width, height: metrics.size.height * 0.57)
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
                                .font(.custom("AmericanTypewriter", fixedSize: 20))
                                .multilineTextAlignment(.center)
                                .frame(width: metrics.size.width * 0.5)
                                .position(x: metrics.size.width * 0.65, y: metrics.size.height * 0.185)
                                .onAppear(perform: {
                                    typeWriter(text: descriptionTextArray[descriptionState])
                                })
                        }
                        if descriptionState == 2 {
                            Text(typeWriterText)
                                .font(.custom("AmericanTypewriter", fixedSize: 20))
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
                                descriptionState = 1
                                mainState = 1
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


