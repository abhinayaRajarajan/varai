//
//  PracticeView.swift
//  Varai
//
//  Created by Abhinaya Rajarajan on 26/02/26.
//

import SwiftUI
import AVFoundation
import PencilKit

struct PracticeView: View {
    
    let letters: [TamilLetter]
    @State var currentIndex: Int
    
    @State private var synthesizer = AVSpeechSynthesizer()
    
    var letter: TamilLetter {
        letters[currentIndex]
    }
    
    @State private var clearCanvasTrigger = false
    @State private var showGuide = true
    
    // Stroke replay
    enum PracticeMode {
        case watching
        case practicing
    }
    @State private var practiceMode: PracticeMode = .practicing
    @StateObject private var animator = StrokeAnimator()
    @State private var canvasSize: CGSize = .zero
    @State private var hasShownWatch = false
    
    // Celebration / accuracy
    @State private var showCelebration = false
    @State private var accuracyScore: Double = 0
    @State private var userDrawingImage: UIImage?
    @State private var lowAccuracyMessage: String?
    
    // For saving strokes (temporary — remove after recording all letters)
    @State private var canvasViewRef: PKCanvasView?
    @State private var showSavedConfirmation = false
    
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ZStack {
            Color("AppBackground")
                .ignoresSafeArea()
            
            VStack(spacing: 40) {
                
                // Letter Header
                VStack(spacing: 10) {
                    Text(letter.character)
                        .font(.system(size: 120, weight: .medium))
                        .foregroundColor(Color("AccentSaffron"))
                    
                    
                    Text(letter.transliteration)
                        .font(.system(size: 30, weight: .light))
                        .foregroundColor(Color("MutedText"))
                    
                    Button {
                        speakLetter(letter)
                    } label: {
                        Image(systemName: "speaker.wave.2.fill")
                            .font(.system(size: 16))
                            .foregroundColor(Color("AccentSaffron"))
                            .padding(8)
                            .background(Color("AccentSaffron").opacity(0.12))
                            .clipShape(Circle())
                    }
                }
                .padding(.top, 60)
                
                // Canvas with overlay toolbar
                ZStack(alignment: .bottom) {
                    ZStack {
                        // Faint guide
                        if practiceMode == .watching || showGuide {
                            GeometryReader { geo in
                                Text(letter.character)
                                    .font(.system(size: geo.size.height * 0.7))
                                    .foregroundColor(Color("AccentSaffron").opacity(0.08))
                                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                                    .offset(y: -geo.size.height * 0.09)
                            }
                        }
                        
                        if practiceMode == .watching {
                            ReplayCanvasView(drawing: animator.currentDrawing)
                        } else {
                            CanvasView(
                                clearTrigger: $clearCanvasTrigger,
                                onCanvasReady: { canvas in
                                    DispatchQueue.main.async {
                                        canvasViewRef = canvas
                                    }
                                }
                            )
                        }
                    }
                    
                    // Canvas overlay toolbar
                    canvasToolbar
                        .padding(.horizontal, 16)
                        .padding(.bottom, 12)
                }
                .frame(height: 500)
                .background(
                    GeometryReader { geo in
                        Color("CardSurface")
                            .onAppear {
                                canvasSize = geo.size
                                if !hasShownWatch {
                                    startWatchingIfAvailable()
                                    hasShownWatch = true
                                } else {
                                    practiceMode = .practicing
                                    animator.stop()
                                }
                            }
                    }
                )
                .cornerRadius(24)
                .padding(.horizontal, 40)
                
                Spacer()
                
                // Navigation: Previous / Next — far from canvas
                navigationButtons
                    .padding(.horizontal, 40)
                    .padding(.bottom, 20)
            }
            
            // Low accuracy nudge (inline, below canvas area)
            if let msg = lowAccuracyMessage {
                VStack {
                    Spacer()
                    Text(msg)
                        .font(.system(size: 15, weight: .light))
                        .foregroundColor(Color("AccentSaffron"))
                        .italic()
                        .padding(.horizontal, 24)
                        .padding(.vertical, 12)
                        .background(Color("CardSurface").cornerRadius(16))
                        .padding(.bottom, 80)
                }
                .transition(.opacity)
            }
            
            // Save confirmation overlay
            if showSavedConfirmation {
                VStack {
                    Spacer()
                    Text("Stroke Saved ✓")
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(.white)
                        .padding(.horizontal, 24)
                        .padding(.vertical, 12)
                        .background(Color("AccentSaffron").cornerRadius(20))
                        .padding(.bottom, 100)
                }
                .transition(.move(edge: .bottom).combined(with: .opacity))
            }
            
            // Celebration overlay
            if showCelebration {
                CelebrationOverlay(
                    letter: letter,
                    accuracy: accuracyScore,
                    userDrawingImage: userDrawingImage,
                    onContinue: {
                        showCelebration = false
                        advanceToNextLetter()
                    },
                    onTryAgain: {
                        showCelebration = false
                        clearCanvasTrigger = true
                    }
                )
                .transition(.opacity.combined(with: .scale(scale: 0.9)))
            }
        }
        .navigationTitle(letter.character)
        .toolbar(showCelebration ? .hidden : .visible, for: .navigationBar)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                NavigationLink {
                    WordsView(letter: letter)
                } label: {
                    Image(systemName: "book.fill")
                        .foregroundColor(Color("AccentSaffron"))
                }
                .disabled(showCelebration)
            }
        }
        .onChange(of: currentIndex) { _ in
            hasShownWatch = false
            startWatchingIfAvailable()
            hasShownWatch = true
        }
    }
    
    // MARK: - Canvas Overlay Toolbar
    
    private var canvasToolbar: some View {
        HStack(spacing: 20) {
            if practiceMode == .watching {
                // Watching mode controls
                Button {
                    startWatchingIfAvailable()
                } label: {
                    HStack(spacing: 5) {
                        Image(systemName: "play.fill")
                            .font(.system(size: 15, weight: .medium))
                        Text("Watch Again")
                            .font(.system(size: 14, weight: .medium))
                    }
                }
                .disabled(!animator.animationComplete)
                
                Button {
                    practiceMode = .practicing
                    clearCanvasTrigger = true
                    animator.stop()
                } label: {
                    HStack(spacing: 5) {
                        Image(systemName: "pencil.tip")
                            .font(.system(size: 13, weight: .medium))
                        Text("Try it Yourself")
                            .font(.system(size: 14, weight: .medium))
                    }
                }
                .foregroundColor(Color("AccentSaffron"))
                .disabled(!animator.animationComplete)
                
            } else {
                // Practicing mode controls
                Button {
                    showGuide.toggle()
                } label: {
                    Image(systemName: showGuide ? "eye.fill" : "eye.slash.fill")
                        .font(.system(size: 15))
                }
                
                if StrokeDataManager.hasRecording(for: letter.character) {
                    Button {
                        startWatchingIfAvailable()
                    } label: {
                        Image(systemName: "play.fill")
                            .font(.system(size: 13))
                    }
                }
                
                Button {
                    clearCanvasTrigger = true
                } label: {
                    Image(systemName: "arrow.counterclockwise")
                        .font(.system(size: 15))
                }
                
                // TEMPORARY: Save button — remove after recording all letters
                Button {
                    saveCurrentStroke()
                } label: {
                    Image(systemName: "square.and.arrow.down")
                        .font(.system(size: 15))
                }
                .foregroundColor(Color("AccentSaffron").opacity(0.7))
                
                // TEMPORARY: Export all stroke files — remove after bundling
                Button {
                    exportAllStrokes()
                } label: {
                    Image(systemName: "square.and.arrow.up")
                        .font(.system(size: 15))
                }
                .foregroundColor(Color("AccentSaffron").opacity(0.7))
            }
        }
        .foregroundColor(Color("PrimaryText"))
        .padding(.horizontal, 20)
        .padding(.vertical, 10)
        .background(.ultraThinMaterial)
        .cornerRadius(20)
        .opacity(practiceMode == .watching && !animator.animationComplete ? 0.4 : 1.0)
        .animation(.easeInOut(duration: 0.3), value: animator.animationComplete)
    }
    
    // MARK: - Bottom Navigation
    
    private var navigationButtons: some View {
        HStack {
            Button {
                goToPreviousLetter()
            } label: {
                HStack(spacing: 6) {
                    Image(systemName: "chevron.left")
                    Text("Previous")
                }
                .font(.system(size: 16, weight: .light))
            }
            .foregroundColor(currentIndex > 0 ? Color("MutedText") : Color("MutedText").opacity(0.3))
            .disabled(currentIndex == 0)
            
            Spacer()
            
            Button {
                goToNextLetter()
            } label: {
                HStack(spacing: 6) {
                    Text(currentIndex == letters.count - 1 ? "Done" : "Next")
                    Image(systemName: currentIndex == letters.count - 1 ? "checkmark" : "chevron.right")
                }
                .font(.system(size: 16, weight: .medium))
            }
            .foregroundColor(Color("PrimaryText"))
        }
    }
    
    // MARK: - Actions
    
    private func startWatchingIfAvailable() {
        guard canvasSize != .zero else { return }
        
        if let drawing = StrokeDataManager.load(for: letter.character, targetSize: canvasSize) {
            practiceMode = .watching
            animator.startReplay(drawing: drawing)
        } else {
            practiceMode = .practicing
        }
    }
    
    private func goToPreviousLetter() {
        if currentIndex > 0 {
            currentIndex -= 1
            clearCanvasTrigger = true
        }
    }
    
    // TEMPORARY: Remove after recording all letters
    private func saveCurrentStroke() {
        print("Save tapped — canvasViewRef: \(canvasViewRef != nil), canvasSize: \(canvasSize)")
        guard let canvas = canvasViewRef, canvasSize != .zero else {
            print("Save failed: canvasViewRef is nil or canvasSize is zero")
            return
        }
        let drawing = canvas.drawing
        print("Drawing has \(drawing.strokes.count) strokes")
        
        guard !drawing.strokes.isEmpty else {
            print("Save failed: no strokes drawn")
            return
        }
        
        StrokeDataManager.save(drawing: drawing, canvasSize: canvasSize, for: letter.character)
        print("Saved stroke for \(letter.character)")
        
        withAnimation(.easeInOut(duration: 0.3)) {
            showSavedConfirmation = true
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            withAnimation(.easeInOut(duration: 0.3)) {
                showSavedConfirmation = false
            }
        }
    }
    
    func goToNextLetter() {
        // If user has drawn something in practicing mode, check accuracy
        if let canvas = canvasViewRef,
           !canvas.drawing.strokes.isEmpty,
           practiceMode == .practicing {
            checkAccuracyAndCelebrate()
        } else {
            advanceToNextLetter()
        }
    }
    
    private func checkAccuracyAndCelebrate() {
        guard let canvas = canvasViewRef, canvasSize != .zero else { return }
        
        let userDrawing = canvas.drawing
        
        // Capture user's drawing as image
        userDrawingImage = StrokeAccuracyChecker.captureDrawingImage(
            drawing: userDrawing, canvasSize: canvasSize
        )
        
        // Check accuracy against saved reference
        if let refDrawing = StrokeDataManager.load(for: letter.character, targetSize: canvasSize) {
            accuracyScore = StrokeAccuracyChecker.calculateAccuracy(
                userDrawing: userDrawing,
                referenceDrawing: refDrawing,
                canvasSize: canvasSize
            )
            print("Accuracy for \(letter.character): \(Int(accuracyScore * 100))%")
        } else {
            // No reference — give full marks
            accuracyScore = 1.0
        }
        
        if accuracyScore >= 0.5 {
            withAnimation(.easeInOut(duration: 0.3)) {
                showCelebration = true
            }
        } else {
            // Low accuracy: gentle nudge, no overlay
            withAnimation(.easeInOut(duration: 0.3)) {
                lowAccuracyMessage = "Try tracing closer to the guide"
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                withAnimation { lowAccuracyMessage = nil }
            }
        }
    }
    
    private func advanceToNextLetter() {
        if currentIndex < letters.count - 1 {
            currentIndex += 1
            clearCanvasTrigger = true
        } else {
            dismiss()
        }
    }
    
    // TEMPORARY: Export all stroke data files via share sheet
    private func exportAllStrokes() {
        let files = StrokeDataManager.allDocumentsRecordings()
        guard !files.isEmpty else {
            print("No stroke recordings found to export")
            return
        }
        print("Exporting \(files.count) stroke files:")
        files.forEach { print("  - \($0.lastPathComponent)") }
        
        let activityVC = UIActivityViewController(activityItems: files, applicationActivities: nil)
        
        // Required for iPad — present as popover
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let rootVC = windowScene.windows.first?.rootViewController {
            activityVC.popoverPresentationController?.sourceView = rootVC.view
            activityVC.popoverPresentationController?.sourceRect = CGRect(x: rootVC.view.bounds.midX, y: rootVC.view.bounds.midY, width: 0, height: 0)
            activityVC.popoverPresentationController?.permittedArrowDirections = []
            rootVC.present(activityVC, animated: true)
        }
    }
    
    func speakLetter(_ letter: TamilLetter) {
        let hasTamilVoice = AVSpeechSynthesisVoice.speechVoices().contains { $0.language.hasPrefix("ta") }
        
        let utterance: AVSpeechUtterance
        if hasTamilVoice {
            // Tamil voice available — speak the actual Tamil character
            utterance = AVSpeechUtterance(string: letter.character)
            utterance.voice = AVSpeechSynthesisVoice(language: "ta-IN")
        } else {
            // No Tamil voice — speak the English transliteration
            utterance = AVSpeechUtterance(string: letter.pronunciation)
            utterance.voice = AVSpeechSynthesisVoice(language: "en-IN")
        }
        utterance.rate = 0.4
        synthesizer.speak(utterance)
    }
    
    func speak(_ text: String) {
        let hasTamilVoice = AVSpeechSynthesisVoice.speechVoices().contains { $0.language.hasPrefix("ta") }
        let utterance = AVSpeechUtterance(string: text)
        if hasTamilVoice {
            utterance.voice = AVSpeechSynthesisVoice(language: "ta-IN")
        } else {
            utterance.voice = AVSpeechSynthesisVoice(language: "en-IN")
        }
        utterance.rate = 0.4
        synthesizer.speak(utterance)
    }
}
