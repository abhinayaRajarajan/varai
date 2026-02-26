//
//  PracticeView.swift
//  Varai
//
//  Created by Abhinaya Rajarajan on 26/02/26.
//

import SwiftUI

struct PracticeView: View {
    
    let letter: TamilLetter
    
    var body: some View {
        ZStack {
            Color("AppBackground")
                .ignoresSafeArea()
            
            VStack(spacing: 40) {
                
                // Letter Header
                VStack(spacing: 8) {
                    Text(letter.character)
                        .font(.system(size: 120, weight: .medium))
                        .foregroundColor(Color("AccentSaffron"))
                    
                    Text(letter.transliteration)
                        .font(.system(size: 20, weight: .light))
                        .foregroundColor(Color("MutedText"))
                }
                .padding(.top, 60)
                
                // Placeholder for Canvas
                RoundedRectangle(cornerRadius: 24)
                    .fill(Color("CardSurface"))
                    .overlay(
                        RoundedRectangle(cornerRadius: 24)
                            .stroke(Color("CardBorder"), lineWidth: 0.5)
                    )
                    .frame(height: 300)
                    .padding(.horizontal, 60)
                
                // Buttons
                HStack(spacing: 24) {
                    
                    Button("Clear") {
                        // Will connect tomorrow
                    }
                    .foregroundColor(Color("MutedText"))
                    
                    NavigationLink("See in Words") {
                        WordsView(letter: letter)
                    }
                    .foregroundColor(Color("AccentSaffron"))
                }
                
                Spacer()
            }
        }
        .navigationTitle(letter.character)
    }
}
