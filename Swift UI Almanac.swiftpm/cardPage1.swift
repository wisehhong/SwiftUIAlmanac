//
//  CardPage1.swift
//  Swift UI Almanac
//
//  Created by Liam Hong on 4/18/23.
//

import SwiftUI

struct CardPage1: View {
    //color let
    let kasinoColor = Color(2195035)
    let macWhite = Color(15656406)
    
    var body: some View {
        NavigationStack {
            VStack() {
                Image("queencardfixed")
                    .resizable()
                    .scaledToFit()
                NavigationLink("Reina de Zorros (Next)") {
                    CardPage2()
                }
                .bold()
                .padding()
                .font(.custom("AmericanTypewriter", fixedSize: 30))
                .foregroundColor(macWhite)
            }
            .frame(minWidth: 0, maxWidth: .infinity, minHeight: 0, maxHeight: .infinity)
            .background(kasinoColor)
        }
        .accentColor(Color(15656406))
    }
}
