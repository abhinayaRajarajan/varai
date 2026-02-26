//
//  PracticeView.swift
//  Varai
//
//  Created by Abhinaya Rajarajan on 26/02/26.
//

import SwiftUI

struct PracticeView: View {
    
    let letter: TamilLetter
    
    @State private var clearCanvasTrigger = false
    @State private var showGuide = true
    
    //next letter
    @Environment(\.dismiss) var dismiss
    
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
                
                Button(showGuide ? "Hide Guide" : "Show Guide") {
                    showGuide.toggle()
                }
                .foregroundColor(Color("MutedText"))
                
                ZStack {
                    
                    // Faint background letter
                    if showGuide {
                        Text(letter.character)
                            .font(.system(size: 220, weight: .regular))
                            .foregroundColor(Color("AccentSaffron").opacity(0.08))
                    }
                    
                    // Canvas on top
                    CanvasView(clearTrigger: $clearCanvasTrigger)
                }
                .frame(height: 300)
                .padding(.horizontal, 60)
                .background(Color("CardSurface"))
                .cornerRadius(24)
                
                // Buttons
                HStack(spacing: 24) {
                    
                    Button("Clear") {
                        clearCanvasTrigger = true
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
