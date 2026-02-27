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
        .fullScreenCover(isPresented: $showAbout) {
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



// MARK: - About Tamil Script View

struct AboutView: View {
    @Environment(\.dismiss) var dismiss
    
    // Background letters for each section
    private let bgLetters = ["அ", "ஆ", "தமிழ்", "உ", "ந", "வ"]
    
    var body: some View {
        ZStack {
            Color("AppBackground")
                .ignoresSafeArea()
            
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 0) {
                    
                    // Section 1: The Origin
                    aboutSection(
                        label: "The Origin",
                        headline: "Every curve has a reason.",
                        body: "Tamil letters are rounded because they were written on palm leaves. Straight lines would tear the surface. Every curve you trace carries that memory.",
                        bgLetter: "அ"
                    )
                    
                    // Section 2: The Age
                    aboutSection(
                        label: "The Age",
                        headline: "2,000 years of unbroken writing.",
                        body: "Tamil is one of the world's oldest living languages. Its script has been written continuously for over two millennia.",
                        bgLetter: "தமிழ்"
                    )
                    
                    // Section 3: The Structure
                    aboutSection(
                        label: "The Structure",
                        headline: "247 characters. 18 roots.",
                        body: "Every character in Tamil script emerges from just 18 root letters. You are learning where everything begins.",
                        bgLetter: "உ"
                    )
                    
                    // Section 4: The System
                    VStack(alignment: .leading, spacing: 0) {
                        ZStack(alignment: .topLeading) {
                            // Background letter
                            Text("ஒ")
                                .font(.system(size: 300, weight: .medium))
                                .foregroundColor(Color("AccentSaffron").opacity(0.03))
                                .frame(maxWidth: .infinity)
                            
                            VStack(alignment: .leading, spacing: 20) {
                                Text("The System")
                                    .font(.system(size: 16, weight: .semibold))
                                    .foregroundColor(Color("AccentSaffron"))
                                
                                Text("Two families. One script.")
                                    .font(.system(size: 36, weight: .medium))
                                    .foregroundColor(Color("PrimaryText"))
                                
                                Text("Tamil has two root families — Uyir, the vowels that carry breath, and Mei, the consonants that carry form. When they combine they create 216 compound characters. Together with the roots, that's 247 total.")
                                    .font(.system(size: 18, weight: .light))
                                    .foregroundColor(Color("MutedText"))
                                    .lineSpacing(6)
                                
                                // Uyir + Mei = 247 visual
                                HStack(spacing: 16) {
                                    HStack(spacing: 8) {
                                        Text("உயிர்")
                                            .font(.system(size: 18, weight: .medium))
                                            .foregroundColor(Color("AccentSaffron"))
                                        Text("Uyir — 12")
                                            .font(.system(size: 14, weight: .light))
                                            .foregroundColor(Color("MutedText"))
                                    }
                                    .padding(.horizontal, 20)
                                    .padding(.vertical, 12)
                                    .background(Color("CardSurface"))
                                    .cornerRadius(20)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 20)
                                            .stroke(Color("CardBorder"), lineWidth: 0.5)
                                    )
                                    
                                    Text("+")
                                        .font(.system(size: 20, weight: .light))
                                        .foregroundColor(Color("MutedText"))
                                    
                                    HStack(spacing: 8) {
                                        Text("மெய்")
                                            .font(.system(size: 18, weight: .medium))
                                            .foregroundColor(Color("AccentSaffron"))
                                        Text("Mei — 18")
                                            .font(.system(size: 14, weight: .light))
                                            .foregroundColor(Color("MutedText"))
                                    }
                                    .padding(.horizontal, 20)
                                    .padding(.vertical, 12)
                                    .background(Color("CardSurface"))
                                    .cornerRadius(20)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 20)
                                            .stroke(Color("CardBorder"), lineWidth: 0.5)
                                    )
                                    
                                    Text("=")
                                        .font(.system(size: 20, weight: .light))
                                        .foregroundColor(Color("MutedText"))
                                    
                                    Text("247")
                                        .font(.system(size: 36, weight: .bold, design: .rounded))
                                        .foregroundColor(Color("AccentSaffron"))
                                }
                                .padding(.top, 8)
                            }
                            .padding(.horizontal, 60)
                            .padding(.vertical, 80)
                        }
                    }
                    
                    // Section 5: The Sound
                    aboutSection(
                        label: "The Sound",
                        headline: "What you see is what you hear.",
                        body: "Every Tamil letter has an exact, unchanging pronunciation. Unlike English, the script never lies.",
                        bgLetter: "ந"
                    )
                    
                    // CTA: Start Writing
                    VStack(spacing: 20) {
                        Text("Pick up your pencil.")
                            .font(.system(size: 36, weight: .medium))
                            .foregroundColor(Color("AccentSaffron"))
                        
                        Text("The letters have been waiting.")
                            .font(.system(size: 20, weight: .light))
                            .foregroundColor(Color("MutedText"))
                        
                        Button {
                            dismiss()
                        } label: {
                            Text("Start Writing")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(.black)
                                .padding(.horizontal, 48)
                                .padding(.vertical, 16)
                                .background(Color("AccentSaffron"))
                                .cornerRadius(16)
                        }
                        .padding(.top, 8)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 100)
                }
            }
        }
    }
    
    // MARK: - Reusable Section
    
    private func aboutSection(label: String, headline: String, body: String, bgLetter: String) -> some View {
        ZStack(alignment: .topLeading) {
            // Faint background letter
            Text(bgLetter)
                .font(.system(size: 300, weight: .medium))
                .foregroundColor(Color("AccentSaffron").opacity(0.03))
                .frame(maxWidth: .infinity)
            
            VStack(alignment: .leading, spacing: 20) {
                Text(label)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(Color("AccentSaffron"))
                
                Text(headline)
                    .font(.system(size: 36, weight: .medium))
                    .foregroundColor(Color("PrimaryText"))
                
                Text(body)
                    .font(.system(size: 18, weight: .light))
                    .foregroundColor(Color("MutedText"))
                    .lineSpacing(6)
            }
            .padding(.horizontal, 60)
            .padding(.vertical, 80)
        }
    }
}
