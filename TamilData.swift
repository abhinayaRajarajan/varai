//
//  TamilData.swift
//  Varai
//
//  Created by SDC-USER on 26/02/26.
//

import Foundation

// MARK: - Data Model

struct TamilLetter: Identifiable {
    let id = UUID()
    let character: String        // The actual Tamil character
    let transliteration: String  // English pronunciation guide
    let pronunciation: String    // What AVSpeechSynthesizer will say
    let exampleWords: [TamilWord]
    let type: LetterType
}

enum LetterType {
    case vowel      // Uyir
    case consonant  // Mei
}

struct TamilWord: Identifiable {
    let id = UUID()
    let tamil: String       // Tamil script
    let english: String     // English meaning
    let culturalNote: String // Short cultural context
}

// MARK: - Vowel Data (Uyir - 12 letters)

let tamilVowels: [TamilLetter] = [
    TamilLetter(
        character: "அ",
        transliteration: "a",
        pronunciation: "a",
        exampleWords: [
            TamilWord(tamil: "அம்மா", english: "Mother", culturalNote: "The first word every Tamil child learns"),
            TamilWord(tamil: "அனைவர்", english: "Everyone", culturalNote: "A word of radical inclusion in Tamil culture"),
            TamilWord(tamil: "அழகு", english: "Beauty", culturalNote: "Tamil poets wrote entire works on this concept")
        ],
        type: .vowel
    ),
    TamilLetter(
        character: "ஆ",
        transliteration: "aa",
        pronunciation: "aa",
        exampleWords: [
            TamilWord(tamil: "ஆசை", english: "Desire", culturalNote: "Central to classical Tamil Sangam poetry"),
            TamilWord(tamil: "ஆறு", english: "River", culturalNote: "Rivers were sacred in ancient Tamil civilization"),
            TamilWord(tamil: "ஆகாயம்", english: "Sky", culturalNote: "Tamil has many words for the vastness of sky")
        ],
        type: .vowel
    ),
    TamilLetter(
        character: "இ",
        transliteration: "i",
        pronunciation: "i",
        exampleWords: [
            TamilWord(tamil: "இல்லம்", english: "Home", culturalNote: "Home and family are the heart of Tamil life"),
            TamilWord(tamil: "இசை", english: "Music", culturalNote: "Tamil classical music is one of the oldest traditions"),
            TamilWord(tamil: "இரவு", english: "Night", culturalNote: "Tamil poets often wrote of longing under the night sky")
        ],
        type: .vowel
    ),
    TamilLetter(
        character: "ஈ",
        transliteration: "ii",
        pronunciation: "ii",
        exampleWords: [
            TamilWord(tamil: "ஈடு", english: "Match", culturalNote: "Used in Tamil proverbs about equality"),
            TamilWord(tamil: "ஈர்ப்பு", english: "Attraction", culturalNote: "The pull between people and nature"),
            TamilWord(tamil: "ஈகை", english: "Generosity", culturalNote: "One of the highest virtues in Tamil ethics")
        ],
        type: .vowel
    ),
    TamilLetter(
        character: "உ",
        transliteration: "u",
        pronunciation: "u",
        exampleWords: [
            TamilWord(tamil: "உலகம்", english: "World", culturalNote: "Tamil thinkers wrote of a universal world citizenship"),
            TamilWord(tamil: "உண்மை", english: "Truth", culturalNote: "Truth is foundational in Tamil moral philosophy"),
            TamilWord(tamil: "உயிர்", english: "Life/Soul", culturalNote: "The Tamil word for vowels — breath letters")
        ],
        type: .vowel
    ),
    TamilLetter(
        character: "ஊ",
        transliteration: "uu",
        pronunciation: "uu",
        exampleWords: [
            TamilWord(tamil: "ஊர்", english: "Village/Town", culturalNote: "Tamil identity is deeply tied to one's hometown"),
            TamilWord(tamil: "ஊற்று", english: "Spring/Source", culturalNote: "Natural springs were considered sacred"),
            TamilWord(tamil: "ஊக்கம்", english: "Enthusiasm", culturalNote: "Celebrated as a virtue in Tamil literature")
        ],
        type: .vowel
    ),
    TamilLetter(
        character: "எ",
        transliteration: "e",
        pronunciation: "e",
        exampleWords: [
            TamilWord(tamil: "எழுத்து", english: "Letter/Writing", culturalNote: "The Tamil word for writing itself"),
            TamilWord(tamil: "எண்", english: "Number/Thought", culturalNote: "Tamil had advanced mathematics in ancient times"),
            TamilWord(tamil: "எதிர்காலம்", english: "Future", culturalNote: "Literally means what stands before you")
        ],
        type: .vowel
    ),
    TamilLetter(
        character: "ஏ",
        transliteration: "ee",
        pronunciation: "ee",
        exampleWords: [
            TamilWord(tamil: "ஏடு", english: "Manuscript", culturalNote: "Palm leaf manuscripts preserved Tamil knowledge"),
            TamilWord(tamil: "ஏர்", english: "Plough", culturalNote: "Agriculture was the pride of ancient Tamil kingdoms"),
            TamilWord(tamil: "ஏக்கம்", english: "Longing", culturalNote: "A deeply felt emotion in Tamil romantic poetry")
        ],
        type: .vowel
    ),
    TamilLetter(
        character: "ஐ",
        transliteration: "ai",
        pronunciation: "ai",
        exampleWords: [
            TamilWord(tamil: "ஐந்து", english: "Five", culturalNote: "Five landscapes defined classical Tamil poetry"),
            TamilWord(tamil: "ஐயன்", english: "Revered one", culturalNote: "A term of deep respect in Tamil culture"),
            TamilWord(tamil: "ஐம்பொறி", english: "Five senses", culturalNote: "Ancient Tamil philosophy of perception")
        ],
        type: .vowel
    ),
    TamilLetter(
        character: "ஒ",
        transliteration: "o",
        pronunciation: "o",
        exampleWords: [
            TamilWord(tamil: "ஒளி", english: "Light", culturalNote: "Light is a recurring symbol in Tamil Bhakti poetry"),
            TamilWord(tamil: "ஒன்று", english: "One/Unity", culturalNote: "Oneness is a core theme in Tamil philosophy"),
            TamilWord(tamil: "ஒப்பு", english: "Agreement", culturalNote: "Tamil culture values consensus and harmony")
        ],
        type: .vowel
    ),
    TamilLetter(
        character: "ஓ",
        transliteration: "oo",
        pronunciation: "oo",
        exampleWords: [
            TamilWord(tamil: "ஓலை", english: "Palm leaf", culturalNote: "The very surface Tamil was first written on"),
            TamilWord(tamil: "ஓவியம்", english: "Painting", culturalNote: "Tamil cave paintings date back thousands of years"),
            TamilWord(tamil: "ஓட்டம்", english: "Flow/Run", culturalNote: "The flow of water, time, and life")
        ],
        type: .vowel
    ),
    TamilLetter(
        character: "ஔ",
        transliteration: "au",
        pronunciation: "au",
        exampleWords: [
            TamilWord(tamil: "ஔவை", english: "Avvaiyar", culturalNote: "A legendary Tamil poet whose wisdom shaped generations"),
            TamilWord(tamil: "ஔடதம்", english: "Medicine", culturalNote: "Tamil Siddha medicine is one of the world's oldest systems"),
            TamilWord(tamil: "ஔவியம்", english: "Envy", culturalNote: "Tamil ethics warned strongly against this")
        ],
        type: .vowel
    )
]

// MARK: - Consonant Data (Mei - 6 selected letters)

let tamilConsonants: [TamilLetter] = [
    TamilLetter(
        character: "க",
        transliteration: "ka",
        pronunciation: "ka",
        exampleWords: [
            TamilWord(tamil: "கடல்", english: "Sea", culturalNote: "The sea defined Tamil trade and poetry"),
            TamilWord(tamil: "கனவு", english: "Dream", culturalNote: "Dreams are powerful omens in Tamil tradition"),
            TamilWord(tamil: "கவிதை", english: "Poetry", culturalNote: "Tamil has one of the world's richest poetic traditions")
        ],
        type: .consonant
    ),
    TamilLetter(
        character: "ச",
        transliteration: "sa",
        pronunciation: "sa",
        exampleWords: [
            TamilWord(tamil: "சொல்", english: "Word", culturalNote: "Tamil grammarians elevated the word to near-sacred status"),
            TamilWord(tamil: "சந்திரன்", english: "Moon", culturalNote: "The moon is a central image in Tamil love poetry"),
            TamilWord(tamil: "சிரிப்பு", english: "Laughter", culturalNote: "Joy and laughter are celebrated in Tamil culture")
        ],
        type: .consonant
    ),
    TamilLetter(
        character: "த",
        transliteration: "tha",
        pronunciation: "tha",
        exampleWords: [
            TamilWord(tamil: "தாய்", english: "Mother", culturalNote: "Motherhood is deeply revered in Tamil tradition"),
            TamilWord(tamil: "தமிழ்", english: "Tamil", culturalNote: "The language itself — ancient, living, and proud"),
            TamilWord(tamil: "தலைவன்", english: "Leader/Hero", culturalNote: "The hero archetype in classical Tamil poetry")
        ],
        type: .consonant
    ),
    TamilLetter(
        character: "ந",
        transliteration: "na",
        pronunciation: "na",
        exampleWords: [
            TamilWord(tamil: "நண்பன்", english: "Friend", culturalNote: "Friendship is a major theme in Tamil Sangam poetry"),
            TamilWord(tamil: "நிலவு", english: "Moonlight", culturalNote: "Moonlight symbolises longing in Tamil love poems"),
            TamilWord(tamil: "நம்பிக்கை", english: "Trust/Hope", culturalNote: "A foundational value in Tamil community life")
        ],
        type: .consonant
    ),
    TamilLetter(
        character: "ம",
        transliteration: "ma",
        pronunciation: "ma",
        exampleWords: [
            TamilWord(tamil: "மலர்", english: "Flower", culturalNote: "Flowers carry deep symbolic meaning in Tamil poetry"),
            TamilWord(tamil: "மழை", english: "Rain", culturalNote: "Rain is celebrated as life-giving in Tamil culture"),
            TamilWord(tamil: "மனம்", english: "Mind/Heart", culturalNote: "The seat of emotion in Tamil philosophy")
        ],
        type: .consonant
    ),
    TamilLetter(
        character: "வ",
        transliteration: "va",
        pronunciation: "va",
        exampleWords: [
            TamilWord(tamil: "வாழ்க்கை", english: "Life", culturalNote: "Tamil literature celebrates the fullness of life"),
            TamilWord(tamil: "வானம்", english: "Sky", culturalNote: "The sky as infinite possibility in Tamil thought"),
            TamilWord(tamil: "வரலாறு", english: "History", culturalNote: "Tamil history stretches back over 2000 years")
        ],
        type: .consonant
    )
]

// MARK: - Cultural Milestone Facts

let culturalMilestones: [String] = [
    "Tamil letters are rounded because they were written on palm leaves — straight lines would tear the surface.",
    "Tamil is one of the world's oldest living languages, with a literary tradition spanning over 2,000 years.",
    "The Tamil script has 247 characters — all emerging from just 18 root letters called Uyir and Mei.",
    "Every Tamil letter has an exact, unchanging pronunciation. What you see is always what you hear.",
    "The Tolkāppiyam, Tamil's oldest grammar text, was written before 300 BCE and is still studied today."
]
