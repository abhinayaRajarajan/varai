//
//  LetterGridView.swift
//  Varai
//
//  Created by SDC-USER on 26/02/26.
//

import SwiftUI

struct LetterGridView: View {
    let letters: [TamilLetter]
    let title: String
    
    let columns = Array(repeating: GridItem(.flexible(), spacing: 16), count: 3)
    
    var body: some View {
        ZStack {
            Color("AppBackground")
                .ignoresSafeArea()
            
            VStack(alignment: .leading, spacing: 0) {
                
                // Title
                Text(title)
                    .font(.system(size: 28, weight: .light))
                    .foregroundColor(Color("PrimaryText"))
                    .padding(.horizontal, 32)
                    .padding(.top, 24)
                    .padding(.bottom, 24)
                
                // Grid
                ScrollView {
                    LazyVGrid(columns: columns, spacing: 16) {
                        ForEach(letters) { letter in
                            NavigationLink(
                                destination: PracticeView(
                                    letters: letters,
                                    currentIndex: letters.firstIndex(where: { $0.id == letter.id }) ?? 0
                                )
                            ) {
                                LetterTile(letter: letter)
                            }
                            .buttonStyle(PlainButtonStyle())
                        }
                    }
                    .padding(.horizontal, 32)
                    .padding(.bottom, 32)
                }
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(Color("AppBackground"), for: .navigationBar)
        .toolbarColorScheme(.dark, for: .navigationBar)
    }
}

// MARK: - Letter Tile

struct LetterTile: View {
    
    let letter: TamilLetter
    @State private var isPressed = false
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 20)
                .fill(Color("CardSurface"))
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color("CardBorder"), lineWidth: 0.5)
                )
            
            VStack(spacing: 8) {
                Text(letter.character)
                    .font(.system(size: 52, weight: .medium))
                    .foregroundColor(Color("AccentSaffron"))
                
                Text(letter.transliteration)
                    .font(.system(size: 13, weight: .light))
                    .foregroundColor(Color("MutedText"))
            }
            .padding(.vertical, 24)
        }
        .aspectRatio(1, contentMode: .fit)
        
    }
}


