//
//  HomeView.swift
//  Varai
//
//  Created by SDC-USER on 26/02/26.
//

import SwiftUI

struct HomeView: View {
    
    @State private var showAbout = false
    
    var body: some View {
        ZStack {
            
            Color("AppBackground")
                .ignoresSafeArea()
            
            VStack(alignment: .leading, spacing: 0) {
                
                // Top bar
                HStack {
                    VStack(alignment: .leading, spacing: 2) {
                        Text("வரை")
                            .font(.system(size: 13, weight: .light))
                            .foregroundColor(Color("AccentSaffron").opacity(0.7))
                        Text("Varai")
                            .font(.system(size: 18, weight: .medium))
                            .foregroundColor(Color("AccentSaffron"))
                    }
                    Spacer()
                }
                .padding(.horizontal, 40)
                .padding(.top, 48)
                
                // Greeting
                Text("What will you write today?")
                    .font(.system(size: 34, weight: .light))
                    .foregroundColor(Color("PrimaryText"))
                    .padding(.horizontal, 40)
                    .padding(.top, 48)
                
                // Cards
                HStack(spacing: 20) {
                    
                    NavigationLink(destination: LetterGridView(letters: tamilVowels, title: "உயிர் — Vowels")) {
                        LetterCategoryCard(
                            tamilTitle: "உயிர்",
                            englishTitle: "Vowels",
                            count: "12 letters",
                            tooltip: "Uyir — breath letters. The foundation of every Tamil sound"
                        )
                    }
                    .buttonStyle(PlainButtonStyle())
                    
                    NavigationLink(destination: LetterGridView(letters: tamilConsonants, title: "மெய் — Consonants")) {
                        LetterCategoryCard(
                            tamilTitle: "மெய்",
                            englishTitle: "Consonants",
                            count: "18 letters",
                            tooltip: "Mei — body letters. They come alive when joined with a vowel"
                        )
                    }
                    .buttonStyle(PlainButtonStyle())
                }
                .padding(.horizontal, 40)
                .padding(.top, 40)
                
                Spacer()
                
                // About link
                HStack {
                    Spacer()
                    Button {
                        showAbout = true
                    } label: {
                        Text("About Tamil Script")
                            .font(.system(size: 14, weight: .light))
                            .foregroundColor(Color("MutedText"))
                    }
                }
                .padding(.horizontal, 40)
                .padding(.bottom, 40)
            }
        }
        .navigationBarHidden(true)
        .sheet(isPresented: $showAbout) {
            AboutView()
        }
    }
}

// MARK: - Category Card

struct LetterCategoryCard: View {
    @State private var isPressed = false
    
    let tamilTitle: String
    let englishTitle: String
    let count: String
    let tooltip: String
    
    var body: some View {
        ZStack(alignment: .bottomLeading) {
            
            RoundedRectangle(cornerRadius: 20)
                .fill(Color("CardSurface"))
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color("CardBorder"), lineWidth: 0.5)
                )
            
            VStack(alignment: .leading, spacing: 0) {
                
                Text(tamilTitle)
                    .font(.system(size: 84, weight: .medium))
                    .foregroundColor(Color("AccentSaffron"))
                    .padding(.top, 36)
                    .padding(.horizontal, 32)
                
                Spacer()
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(englishTitle)
                        .font(.system(size: 30, weight: .semibold))
                        .foregroundColor(Color("PrimaryText"))
                    Text(count)
                        .font(.system(size: 20, weight: .light))
                        .foregroundColor(Color("MutedText"))
                }
                .padding(.horizontal, 32)
                .padding(.bottom, 32)
            }
        }
        .frame(height: 280)
    }
}

// Animation

//        .frame(height: 280)
//        
//        .scaleEffect(isPressed ? 0.97 : 1.0)
//        .simultaneousGesture(
//            DragGesture(minimumDistance: 0)
//                .onChanged { _ in
//                    isPressed = true
//                }
//                .onEnded { _ in
//                    isPressed = false
//                }
//        )
//        .animation(.spring(response: 0.25), value: isPressed)
//    }
//}



// MARK: - About View placeholder

struct AboutView: View {
    var body: some View {
        ZStack {
            Color("AppBackground")
                .ignoresSafeArea()
            Text("About Tamil Script")
                .foregroundColor(Color("PrimaryText"))
        }
    }
}

