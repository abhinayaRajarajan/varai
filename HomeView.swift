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
                
                HStack {
                    VStack(alignment: .leading, spacing: 2) {
                        Text("Varai")
                            .font(.system(size: 25, weight: .medium))
                            .foregroundColor(Color("AccentSaffron"))
                        Text("வரை")
                            .font(.system(size: 13, weight: .light))
                            .foregroundColor(Color("AccentSaffron").opacity(0.7))
                    }
                    Spacer()
                }
                .padding(.horizontal, 40)
                .padding(.top, 48)
                
                Text("What will you write today?")
                    .font(.system(size: 34, weight: .light))
                    .foregroundColor(Color("PrimaryText"))
                    .padding(.horizontal, 40)
                    .padding(.top, 48)
                
                EqualHeightCardRow(spacing: 20) {
                    
                    NavigationLink(destination: LetterGridView(letters: tamilVowels + [tamilAytham], title: "Vowels & Aytham")) {
                        LetterCategoryCard(
                            tamilTitle: "உயிர்",
                            englishTitle: "Vowels",
                            about: "Uyir (உயிர்) · Breath letters. The foundation of every Tamil sound.\nஃ · Aytham, a special letter",
                            tooltip: "Uyir — breath letters. The foundation of every Tamil sound"
                        )
                    }
                    .buttonStyle(PlainButtonStyle())
                    
                    NavigationLink(destination: LetterGridView(letters: tamilConsonants, title: "Consonants - மெய்")) {
                        LetterCategoryCard(
                            tamilTitle: "மெய்",
                            englishTitle: "Consonants",
                            about: "Mei (மெய்) · Body Letters. They come alive when joined with a vowel",
                            tooltip: "Mei — body letters. They come alive when joined with a vowel"
                        )
                    }
                    .buttonStyle(PlainButtonStyle())
                }
                .padding(.horizontal, 40)
                .padding(.top, 40)
                
                Spacer()
                
                HStack {
                    if let privacyPolicyURL = URL(string: "https://varai-privacy.netlify.app") {
                        Link("Privacy Policy", destination: privacyPolicyURL)
                            .font(.system(size: 20, weight: .light))
                            .foregroundColor(Color("AccentSaffron"))
                    }

                    Spacer()
                    Button {
                        showAbout = true
                    } label: {
                        Text("About Tamil Script")
                            .font(.system(size: 20, weight: .light))
                            .foregroundColor(Color("AccentSaffron"))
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

private struct EqualHeightCardRow: Layout {
    let spacing: CGFloat

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        guard !subviews.isEmpty else { return .zero }
        let totalSpacing = spacing * CGFloat(subviews.count - 1)
        let idealCardWidth = subviews.map { $0.sizeThatFits(.unspecified).width }.max() ?? 0
        let width = proposal.width ?? (idealCardWidth * CGFloat(subviews.count) + totalSpacing)
        let cardWidth = max(0, width - totalSpacing) / CGFloat(subviews.count)
        let cardProposal = ProposedViewSize(width: cardWidth, height: nil)
        let height = subviews.map { $0.sizeThatFits(cardProposal).height }.max() ?? 0
        return CGSize(width: width, height: height)
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        guard !subviews.isEmpty else { return }
        let totalSpacing = spacing * CGFloat(subviews.count - 1)
        let cardWidth = max(0, bounds.width - totalSpacing) / CGFloat(subviews.count)
        let cardProposal = ProposedViewSize(width: cardWidth, height: bounds.height)
        for (index, subview) in subviews.enumerated() {
            let x = bounds.minX + CGFloat(index) * (cardWidth + spacing)
            subview.place(at: CGPoint(x: x, y: bounds.minY), anchor: .topLeading, proposal: cardProposal)
        }
    }
}

struct LetterCategoryCard: View {
    @State private var isPressed = false
    
    let tamilTitle: String
    let englishTitle: String
    let about: String
    let tooltip: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text(tamilTitle)
                .font(.system(size: 84, weight: .medium))
                .foregroundColor(Color("AccentSaffron"))
                .padding(.top, 36)
                .padding(.horizontal, 32)

            VStack(alignment: .leading, spacing: 12) {
                Text(englishTitle)
                    .font(.system(size: 30, weight: .semibold))
                    .foregroundColor(Color("PrimaryText"))
                Text(about)
                    .font(.system(size: 17, weight: .light))
                    .foregroundColor(Color("MutedText"))
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(.horizontal, 32)
            .padding(.top, 16)

            Spacer(minLength: 0)
            .padding(.bottom, 32)
        }
        .frame(maxWidth: .infinity, minHeight: 280, alignment: .leading)
        .background {
            RoundedRectangle(cornerRadius: 20)
                .fill(Color("CardSurface"))
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color("CardBorder"), lineWidth: 0.5)
                )
        }
    }
}

struct AboutView: View {
    @Environment(\.dismiss) var dismiss
    
    private let bgLetters = ["அ", "ஆ", "தமிழ்", "உ", "ந", "வ"]
    
    var body: some View {
        ZStack {
            Color("AppBackground")
                .ignoresSafeArea()
            
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 0) {
                    
                    aboutSection(
                        label: "The Origin",
                        headline: "Every curve has a reason",
                        body: "Imagine drawing a letter on a palm leaf with a pointed stylus. A straight line along the grain could split the leaf, so rounded strokes may have made writing easier. The next time you trace a curve, picture that leaf beneath your hand.",
                        bgLetter: "அ"
                    )
                    
                    aboutSection(
                        label: "The Age",
                        headline: "Tamil carved in stone",
                        body: "Some of the earliest Tamil letters we can still see were carved into rock more than 2,000 years ago. The letters you trace today look different, but they're part of the same long story.",
                        bgLetter: "தமிழ்"
                    )
                    
                    aboutSection(
                        label: "The Structure",
                        headline: "247 letters",
                        body: "Start with 12 vowels and 18 consonants. Combine every vowel with every consonant and you get 216 more letters. Then there's ஃ, called Aytham, with its own place in the script. That brings the total to 247.",
                        bgLetter: "உ"
                    )
                    
                    aboutSection(
                        label: "The Dot",
                        headline: "One dot changes the sound",
                        body: "Look closely at க and க். That little dot is called a pulli (புள்ளி). Say ka, then stop just before the vowel. You're left with k. That's what the dot tells you to do.",
                        bgLetter: "க்"
                    )

                    VStack(alignment: .leading, spacing: 0) {
                        ZStack(alignment: .topLeading) {
                            Text("ஒ")
                                .font(.system(size: 300, weight: .medium))
                                .foregroundColor(Color("AccentSaffron").opacity(0.03))
                                .frame(maxWidth: .infinity)
                            
                            VStack(alignment: .leading, spacing: 20) {
                                Text("The System")
                                    .font(.system(size: 16, weight: .semibold))
                                    .foregroundColor(Color("AccentSaffron"))
                                
                                Text("When life meets body")
                                    .font(.system(size: 36, weight: .medium))
                                    .foregroundColor(Color("PrimaryText"))
                                
                                Text("In Tamil, Uyir means life and Mei means body. Say க், the k sound you just met. Then give it the vowel அ. You get க, an Uyirmei letter: life and body together. You can hear what the vowel brings.")
                                    .font(.system(size: 18, weight: .light))
                                    .foregroundColor(Color("MutedText"))
                                    .lineSpacing(6)
                                
                                ViewThatFits(in: .horizontal) {
                                    HStack(spacing: 16) {
                                        letterCount(tamil: "உயிர்", label: "Uyir (12)")
                                        Text("×")
                                        letterCount(tamil: "மெய்", label: "Mei (18)")
                                        Text("=")
                                        letterCount(tamil: "உயிர்மெய்", label: "Uyirmei (216)")
                                    }

                                    Text("உயிர் Uyir (12) × மெய் Mei (18) = உயிர்மெய் Uyirmei (216)")
                                        .fixedSize(horizontal: false, vertical: true)
                                }
                                .font(.system(size: 20, weight: .light))
                                .foregroundColor(Color("MutedText"))
                                .padding(.top, 8)
                            }
                            .padding(.horizontal, 60)
                            .padding(.vertical, 80)
                        }
                    }
                    
                    VStack(spacing: 20) {
                        Text("Ready to write?")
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
    
    
    private func letterCount(tamil: String, label: String) -> some View {
        HStack(spacing: 8) {
            Text(tamil)
                .font(.system(size: 18, weight: .medium))
                .foregroundColor(Color("AccentSaffron"))
            Text(label)
                .font(.system(size: 14, weight: .light))
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 12)
        .background {
            RoundedRectangle(cornerRadius: 20)
                .fill(Color("CardSurface"))
                .overlay {
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color("CardBorder"), lineWidth: 0.5)
                }
        }
    }

    private func aboutSection(label: String, headline: String, body: String, bgLetter: String) -> some View {
        ZStack(alignment: .topLeading) {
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
