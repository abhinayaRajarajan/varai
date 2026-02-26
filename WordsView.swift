//
//  WordsView.swift
//  Varai
//
//  Created by Abhinaya Rajarajan on 26/02/26.
//

import SwiftUI

struct WordsView: View {
    
    let letter: TamilLetter
    
    var body: some View {
        ZStack {
            Color("AppBackground")
                .ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 40) {
                    
                    Text("See this letter in words")
                        .font(.system(size: 22, weight: .medium))
                        .foregroundColor(Color("PrimaryText"))
                        .padding(.top, 60)
                    
                    ForEach(letter.exampleWords) { word in
                        
                        VStack(alignment: .leading, spacing: 12) {
                            
                            HighlightedWordView(
                                word: word.tamil,
                                highlight: letter.character
                            )
                            
                            Text(word.english)
                                .font(.system(size: 16, weight: .medium))
                                .foregroundColor(Color("PrimaryText"))
                            
                            Text(word.culturalNote)
                                .font(.system(size: 14, weight: .light))
                                .foregroundColor(Color("MutedText"))
                                .italic()
                        }
                        .padding()
                        .background(Color("CardSurface"))
                        .overlay(
                            RoundedRectangle(cornerRadius: 16)
                                .stroke(Color("CardBorder"), lineWidth: 0.5)
                        )
                        .cornerRadius(16)
                    }
                    
                    Spacer()
                }
                .padding(.horizontal, 40)
            }
        }
        .navigationTitle("Words")
    }
}


struct HighlightedWordView: View {
    
    let word: String
    let highlight: String
    
    var body: some View {
        HStack(spacing: 0) {
            ForEach(Array(word), id: \.self) { char in
                Text(String(char))
                    .font(.system(size: 40, weight: .medium))
                    .foregroundColor(
                        String(char) == highlight
                        ? Color("AccentSaffron")
                        : Color("PrimaryText")
                    )
            }
        }
    }
}
