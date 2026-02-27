//
//  CelebrationOverlay.swift
//  Varai
//
//  Shown after practicing a letter. Displays accuracy and a cultural fact.
//

import SwiftUI

struct CelebrationOverlay: View {
    
    let letter: TamilLetter
    let accuracy: Double
    let userDrawingImage: UIImage?
    let onContinue: () -> Void
    let onTryAgain: () -> Void
    
    private var accuracyPercent: Int { Int(accuracy * 100) }
    
    var body: some View {
        ZStack {
            // Dimmed background
            Color.black.opacity(0.6)
                .ignoresSafeArea()
            
            // Card
            VStack(spacing: 24) {
                
                // Icon
                Image(systemName: accuracy >= 0.8 ? "sparkles" : "hand.thumbsup.fill")
                    .font(.system(size: 36))
                    .foregroundColor(Color("AccentSaffron"))
                
                // Message
                Text(message)
                    .font(.system(size: 20, weight: .medium))
                    .foregroundColor(Color("PrimaryText"))
                    .multilineTextAlignment(.center)
                
                // Accuracy
                Text("\(accuracyPercent)% accuracy")
                    .font(.system(size: 16, weight: .light))
                    .foregroundColor(Color("MutedText"))
                
                // Reference vs Yours
                if let img = userDrawingImage {
                    HStack(spacing: 32) {
                        VStack(spacing: 8) {
                            Text("Reference")
                                .font(.system(size: 13, weight: .light))
                                .foregroundColor(Color("MutedText"))
                            Text(letter.character)
                                .font(.system(size: 48, weight: .medium))
                                .foregroundColor(Color("AccentSaffron"))
                        }
                        
                        VStack(spacing: 8) {
                            Text("Yours")
                                .font(.system(size: 13, weight: .light))
                                .foregroundColor(Color("MutedText"))
                            Image(uiImage: img)
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(height: 60)
                        }
                    }
                }
                
                // Cultural fact
                Divider()
                    .background(Color("CardBorder"))
                
                Text(culturalFact)
                    .font(.system(size: 15, weight: .light))
                    .foregroundColor(Color("MutedText"))
                    .italic()
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 16)
                
                // Buttons
                HStack(spacing: 16) {
                    if accuracy < 0.8 {
                        Button {
                            onTryAgain()
                        } label: {
                            Text("Try Again")
                                .font(.system(size: 16, weight: .medium))
                                .foregroundColor(Color("MutedText"))
                                .padding(.horizontal, 24)
                                .padding(.vertical, 12)
                                .background(Color("CardSurface"))
                                .cornerRadius(20)
                        }
                    }
                    
                    Button {
                        onContinue()
                    } label: {
                        Text("Continue")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(.black)
                            .padding(.horizontal, 32)
                            .padding(.vertical, 12)
                            .background(Color("AccentSaffron"))
                            .cornerRadius(20)
                    }
                }
            }
            .padding(32)
            .background(
                RoundedRectangle(cornerRadius: 28)
                    .fill(.ultraThinMaterial)
                    .overlay(
                        RoundedRectangle(cornerRadius: 28)
                            .stroke(Color("CardBorder"), lineWidth: 0.5)
                    )
            )
            .padding(.horizontal, 60)
        }
    }
    
    private var message: String {
        if accuracy >= 0.8 {
            return "Beautiful! Your \(letter.character) looks great"
        } else if accuracy >= 0.5 {
            return "Nice effort! Keep practicing \(letter.character)"
        } else {
            return "Good start with \(letter.character)!"
        }
    }
    
    private var culturalFact: String {
        letterFacts[letter.character] ?? "Tamil is one of the world's oldest living languages."
    }
}
