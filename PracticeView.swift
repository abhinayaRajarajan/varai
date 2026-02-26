//
//  PracticeView.swift
//  Varai
//
//  Created by Abhinaya Rajarajan on 26/02/26.
//

import SwiftUI

struct PracticeView: View {
    
    let letters: [TamilLetter]
    @State var currentIndex: Int
    
    var letter: TamilLetter {
        letters[currentIndex]
    }
    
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
                    
                    if showGuide {
                        GeometryReader { geo in
                            Text(letter.character)
                                .font(.system(size: geo.size.height * 0.7))
                                .foregroundColor(Color("AccentSaffron").opacity(0.08))
                                .frame(maxWidth: .infinity, maxHeight: .infinity)
                                .offset(y: -geo.size.height * 0.09)
                        }
                    }
                    
                    CanvasView(clearTrigger: $clearCanvasTrigger)
                }
                .frame(height: 500)
                .background(Color("CardSurface"))
                .cornerRadius(24)
                .padding(.horizontal, 40)
                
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
                    
                    Button(currentIndex == letters.count - 1 ? "Done" : "Next") {
                        goToNextLetter()
                    }
                    .foregroundColor(Color("PrimaryText"))
                }
                
                Spacer()
            }
        }
        .navigationTitle(letter.character)
    }
    
    func goToNextLetter() {
        if currentIndex < letters.count - 1 {
            currentIndex += 1
            clearCanvasTrigger = true
        } else {
            dismiss()
        }
    }
}
