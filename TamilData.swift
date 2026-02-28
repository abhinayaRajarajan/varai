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
    case vowel
    case consonant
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
        transliteration: "e",
        pronunciation: "e",
        exampleWords: [
            TamilWord(tamil: "இல்லம்", english: "Home", culturalNote: "Home and family are the heart of Tamil life"),
            TamilWord(tamil: "இசை", english: "Music", culturalNote: "Tamil classical music is one of the oldest traditions"),
            TamilWord(tamil: "இரவு", english: "Night", culturalNote: "Tamil poets often wrote of longing under the night sky")
        ],
        type: .vowel
    ),
    TamilLetter(
        character: "ஈ",
        transliteration: "ee",
        pronunciation: "ee",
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
        transliteration: "ye",
        pronunciation: "ye",
        exampleWords: [
            TamilWord(tamil: "எழுத்து", english: "Letter/Writing", culturalNote: "The Tamil word for writing itself"),
            TamilWord(tamil: "எண்", english: "Number/Thought", culturalNote: "Tamil had advanced mathematics in ancient times"),
            TamilWord(tamil: "எதிர்காலம்", english: "Future", culturalNote: "Literally means what stands before you")
        ],
        type: .vowel
    ),
    TamilLetter(
        character: "ஏ",
        transliteration: "yae",
        pronunciation: "yae",
        exampleWords: [
            TamilWord(tamil: "ஏடு", english: "Manuscript", culturalNote: "Palm leaf manuscripts preserved Tamil knowledge"),
            TamilWord(tamil: "ஏர்", english: "Plough", culturalNote: "Agriculture was the pride of ancient Tamil kingdoms"),
            TamilWord(tamil: "ஏக்கம்", english: "Longing", culturalNote: "A deeply felt emotion in Tamil romantic poetry")
        ],
        type: .vowel
    ),
    TamilLetter(
        character: "ஐ",
        transliteration: "i",
        pronunciation: "i",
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
        transliteration: "oa",
        pronunciation: "oa",
        exampleWords: [
            TamilWord(tamil: "ஓலை", english: "Palm leaf", culturalNote: "The very surface Tamil was first written on"),
            TamilWord(tamil: "ஓவியம்", english: "Painting", culturalNote: "Tamil cave paintings date back thousands of years"),
            TamilWord(tamil: "ஓட்டம்", english: "Flow/Run", culturalNote: "The flow of water, time, and life")
        ],
        type: .vowel
    ),
    TamilLetter(
        character: "ஔ",
        transliteration: "ow",
        pronunciation: "ow",
        exampleWords: [
            TamilWord(tamil: "ஔவையார்", english: "Avvaiyar", culturalNote: "A legendary Tamil poet whose wisdom shaped generations"),
            TamilWord(tamil: "ஔடதம்", english: "Medicine", culturalNote: "Tamil Siddha medicine is one of the world's oldest systems"),
            TamilWord(tamil: "ஔவியம்", english: "Envy", culturalNote: "Tamil ethics warned strongly against this")
        ],
        type: .vowel
    ),
    TamilLetter(
        character: "ஃ",
        transliteration: "ak",
        pronunciation: "ak",
        exampleWords: [
            TamilWord(tamil: "எஃகு", english: "Steel", culturalNote: "One of the very few modern words that still uses ஃ"),
            TamilWord(tamil: "மஃகான்", english: "Ancient place name", culturalNote: "Found in classical Tamil literature and inscriptions"),
            TamilWord(tamil: "ஃ", english: "Aytham", culturalNote: "This character is unique to Tamil — found in no other script on earth")
        ],
        type: .vowel
    )
]

// MARK: - Consonant Data (Mei - All 18 pure form letters)

let tamilConsonants: [TamilLetter] = [
    TamilLetter(
        character: "க்",
        transliteration: "ik",
        pronunciation: "ik",
        exampleWords: [
            TamilWord(tamil: "கடல்", english: "Sea", culturalNote: "The sea defined Tamil trade and poetry"),
            TamilWord(tamil: "கனவு", english: "Dream", culturalNote: "Dreams are powerful omens in Tamil tradition"),
            TamilWord(tamil: "கவிதை", english: "Poetry", culturalNote: "Tamil has one of the world's richest poetic traditions")
        ],
        type: .consonant
    ),
    TamilLetter(
        character: "ங்",
        transliteration: "ing",
        pronunciation: "ing",
        exampleWords: [
            TamilWord(tamil: "தங்கம்", english: "Gold", culturalNote: "Gold holds deep cultural significance in Tamil tradition"),
            TamilWord(tamil: "பங்கு", english: "Share", culturalNote: "Sharing is a core value in Tamil community life"),
            TamilWord(tamil: "மங்கல்", english: "Auspicious", culturalNote: "Used in Tamil wedding and festival contexts")
        ],
        type: .consonant
    ),
    TamilLetter(
        character: "ச்",
        transliteration: "ich",
        pronunciation: "ich",
        exampleWords: [
            TamilWord(tamil: "சொல்", english: "Word", culturalNote: "Tamil grammarians elevated the word to near-sacred status"),
            TamilWord(tamil: "சந்திரன்", english: "Moon", culturalNote: "The moon is a central image in Tamil love poetry"),
            TamilWord(tamil: "சிரிப்பு", english: "Laughter", culturalNote: "Joy and laughter are celebrated in Tamil culture")
        ],
        type: .consonant
    ),
    TamilLetter(
        character: "ஞ்",
        transliteration: "inj",
        pronunciation: "inj",
        exampleWords: [
            TamilWord(tamil: "ஞானம்", english: "Wisdom", culturalNote: "Wisdom is the highest pursuit in Tamil philosophy"),
            TamilWord(tamil: "ஞாயிறு", english: "Sun", culturalNote: "The sun was worshipped in ancient Tamil civilization"),
            TamilWord(tamil: "ஞாபகம்", english: "Memory", culturalNote: "Memory and remembrance are central to Tamil identity")
        ],
        type: .consonant
    ),
    TamilLetter(
        character: "ட்",
        transliteration: "it",
        pronunciation: "it",
        exampleWords: [
            TamilWord(tamil: "டமாரம்", english: "Drum", culturalNote: "Drums are sacred in Tamil temple traditions"),
            TamilWord(tamil: "கட்டு", english: "Bundle/Build", culturalNote: "Building and craftsmanship in ancient Tamil society"),
            TamilWord(tamil: "பட்டு", english: "Silk", culturalNote: "Tamil silk weaving tradition spans centuries")
        ],
        type: .consonant
    ),
    TamilLetter(
        character: "ண்",
        transliteration: "inn",
        pronunciation: "inn",
        exampleWords: [
            TamilWord(tamil: "மண்", english: "Earth/Soil", culturalNote: "The earth is sacred in Tamil agricultural tradition"),
            TamilWord(tamil: "வண்ணம்", english: "Colour", culturalNote: "Colour and art are deeply celebrated in Tamil culture"),
            TamilWord(tamil: "கண்", english: "Eye", culturalNote: "Eyes are a major symbol in Tamil love poetry")
        ],
        type: .consonant
    ),
    TamilLetter(
        character: "த்",
        transliteration: "ith",
        pronunciation: "ith",
        exampleWords: [
            TamilWord(tamil: "தாய்", english: "Mother", culturalNote: "Motherhood is deeply revered in Tamil tradition"),
            TamilWord(tamil: "தமிழ்", english: "Tamil", culturalNote: "The language itself — ancient, living, and proud"),
            TamilWord(tamil: "தலைவன்", english: "Hero", culturalNote: "The hero archetype in classical Tamil poetry")
        ],
        type: .consonant
    ),
    TamilLetter(
        character: "ந்",
        transliteration: "indh",
        pronunciation: "indh",
        exampleWords: [
            TamilWord(tamil: "நண்பன்", english: "Friend", culturalNote: "Friendship is a major theme in Tamil Sangam poetry"),
            TamilWord(tamil: "நிலவு", english: "Moonlight", culturalNote: "Moonlight symbolises longing in Tamil love poems"),
            TamilWord(tamil: "நம்பிக்கை", english: "Trust", culturalNote: "A foundational value in Tamil community life")
        ],
        type: .consonant
    ),
    TamilLetter(
        character: "ப்",
        transliteration: "ip",
        pronunciation: "ip",
        exampleWords: [
            TamilWord(tamil: "பூ", english: "Flower", culturalNote: "Flowers carry deep symbolic meaning in Tamil poetry"),
            TamilWord(tamil: "பாடல்", english: "Song", culturalNote: "Tamil classical music is one of the oldest traditions"),
            TamilWord(tamil: "பண்பு", english: "Virtue", culturalNote: "Character and virtue are central to Tamil ethics")
        ],
        type: .consonant
    ),
    TamilLetter(
        character: "ம்",
        transliteration: "im",
        pronunciation: "im",
        exampleWords: [
            TamilWord(tamil: "மலர்", english: "Flower", culturalNote: "Flowers carry deep symbolic meaning in Tamil poetry"),
            TamilWord(tamil: "மழை", english: "Rain", culturalNote: "Rain is celebrated as life-giving in Tamil culture"),
            TamilWord(tamil: "மனம்", english: "Mind/Heart", culturalNote: "The seat of emotion in Tamil philosophy")
        ],
        type: .consonant
    ),
    TamilLetter(
        character: "ய்",
        transliteration: "yi",
        pronunciation: "yi",
        exampleWords: [
            TamilWord(tamil: "யானை", english: "Elephant", culturalNote: "Elephants are sacred in Tamil temple tradition"),
            TamilWord(tamil: "யாழ்", english: "Lute", culturalNote: "The yazh is an ancient Tamil string instrument"),
            TamilWord(tamil: "யுகம்", english: "Era/Age", culturalNote: "Tamil literature spans multiple yugas or ages")
        ],
        type: .consonant
    ),
    TamilLetter(
        character: "ர்",
        transliteration: "ir",
        pronunciation: "ir",
        exampleWords: [
            TamilWord(tamil: "ரதம்", english: "Chariot", culturalNote: "Chariots appear throughout Tamil epic literature"),
            TamilWord(tamil: "இரவு", english: "Night", culturalNote: "Night is a recurring setting in Tamil love poetry"),
            TamilWord(tamil: "அரசு", english: "Kingdom", culturalNote: "Tamil kingdoms were among the ancient world's greatest")
        ],
        type: .consonant
    ),
    TamilLetter(
        character: "ல்",
        transliteration: "il",
        pronunciation: "il",
        exampleWords: [
            TamilWord(tamil: "லட்சியம்", english: "Goal/Ideal", culturalNote: "Pursuit of ideals is celebrated in Tamil philosophy"),
            TamilWord(tamil: "கலை", english: "Art", culturalNote: "Tamil arts and crafts have a 2000 year history"),
            TamilWord(tamil: "மலை", english: "Mountain", culturalNote: "Mountains represent the Kurinji landscape in Tamil poetry")
        ],
        type: .consonant
    ),
    TamilLetter(
        character: "வ்",
        transliteration: "iv",
        pronunciation: "iv",
        exampleWords: [
            TamilWord(tamil: "வாழ்க்கை", english: "Life", culturalNote: "Tamil literature celebrates the fullness of life"),
            TamilWord(tamil: "வானம்", english: "Sky", culturalNote: "The sky as infinite possibility in Tamil thought"),
            TamilWord(tamil: "வரலாறு", english: "History", culturalNote: "Tamil history stretches back over 2000 years")
        ],
        type: .consonant
    ),
    TamilLetter(
        character: "ழ்",
        transliteration: "izh",
        pronunciation: "izh",
        exampleWords: [
            TamilWord(tamil: "தமிழ்", english: "Tamil", culturalNote: "The zh sound is unique to Tamil — found nowhere else"),
            TamilWord(tamil: "வாழ்வு", english: "Living", culturalNote: "The act of living fully celebrated in Tamil culture"),
            TamilWord(tamil: "கீழ்", english: "Below/East", culturalNote: "Directional words carry poetic meaning in Tamil")
        ],
        type: .consonant
    ),
    TamilLetter(
        character: "ள்",
        transliteration: "ill",
        pronunciation: "ill",
        exampleWords: [
            TamilWord(tamil: "களம்", english: "Arena/Field", culturalNote: "The battlefield and paddy field share this word"),
            TamilWord(tamil: "விளக்கு", english: "Lamp", culturalNote: "The lamp is a sacred symbol in Tamil homes"),
            TamilWord(tamil: "பள்ளி", english: "School/Temple", culturalNote: "Learning and worship share the same word in Tamil")
        ],
        type: .consonant
    ),
    TamilLetter(
        character: "ற்",
        transliteration: "irr",
        pronunciation: "irr",
        exampleWords: [
            TamilWord(tamil: "நாறு", english: "Fragrance", culturalNote: "Fragrance is a powerful symbol in Tamil Sangam poetry"),
            TamilWord(tamil: "பறவை", english: "Bird", culturalNote: "Birds carry messages in classical Tamil love poems"),
            TamilWord(tamil: "உற்சாகம்", english: "Enthusiasm", culturalNote: "Celebrated as a life-giving quality in Tamil ethics")
        ],
        type: .consonant
    ),
    TamilLetter(
        character: "ன்",
        transliteration: "in",
        pronunciation: "in",
        exampleWords: [
            TamilWord(tamil: "மனிதன்", english: "Human", culturalNote: "Humanity and dignity are core Tamil values"),
            TamilWord(tamil: "வான்", english: "Sky/Heaven", culturalNote: "The sky above as a symbol of the divine in Tamil poetry"),
            TamilWord(tamil: "தென்றல்", english: "Southern breeze", culturalNote: "The south wind is a beloved image in Tamil love poetry")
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

// MARK: - Per-Letter Facts (for celebration overlay)

let letterFacts: [String: String] = [
    "அ": "அ is the first letter of Tamil script and the first sound a human mouth naturally makes. Tamil grammarians called it the mother of all letters.",
    "ஆ": "ஆ is the sound of wonder — the elongated breath of awe. In Tamil poetry it often appears as an exclamation of beauty or longing.",
    "இ": "இ represents the short 'i' sound found in the word இசை — music. Tamil classical music traditions are among the oldest in the world.",
    "ஈ": "ஈகை, generosity, begins with ஈ. Ancient Tamil ethics placed giving above all other virtues.",
    "உ": "உயிர் — the Tamil word for soul and for vowels — begins with உ. Breath and life share the same root in Tamil thought.",
    "ஊ": "ஊர் means hometown in Tamil. Tamil identity is deeply rooted in one's place of origin — a connection that spans generations.",
    "எ": "எழுத்து — the Tamil word for letter and for writing itself — begins with எ. You are practicing the very act this word describes.",
    "ஏ": "ஏடு means manuscript — the palm leaf books that carried Tamil knowledge across centuries. This letter lives in that word.",
    "ஐ": "ஐந்து means five — and five landscapes defined all of classical Tamil poetry. Mountains, forests, fields, coasts, and wastelands each had their own mood.",
    "ஒ": "ஒளி means light. Tamil Bhakti poets wrote of divine light using this letter — a tradition stretching back over a thousand years.",
    "ஓ": "ஓலை — the palm leaf this script was first written on — begins with ஓ. Every curve you traced exists because of that leaf.",
    "ஔ": "ஔவை was one of Tamil's greatest poets — a woman whose wisdom shaped Tamil moral thought for generations. Her name begins here.",
    "க்": "க் begins கடல் — the sea. Ancient Tamil merchants sailed as far as Rome. The sea was their highway.",
    "ங்": "ங் is one of the rarest sounds in world languages. Tamil preserves it perfectly in words like தங்கம் — gold.",
    "ச்": "ச் begins சொல் — word. Tamil grammarians spent centuries perfecting the science of words and sounds.",
    "ஞ்": "ஞானம் — wisdom — begins with ஞ். Tamil Siddha philosophers pursued this wisdom through science, medicine, and poetry.",
    "ட்": "ட் appears in பட்டு — silk. Tamil silk weaving traditions have existed for over two thousand years.",
    "ண்": "மண் — earth — begins with ண். For Tamil farmers, the earth was sacred. Agriculture was a spiritual practice.",
    "த்": "த் begins தமிழ் — the language itself. You are learning to write the name of what you are writing in.",
    "ந்": "நட்பு — friendship — contains ந். Sangam poets wrote entire anthologies about the bonds between friends.",
    "ப்": "ப் begins பாடல் — song. Tamil classical music Carnatic tradition uses this letter in some of its most beautiful compositions.",
    "ம்": "மழை — rain — begins with ம். Rain is celebrated as life itself in Tamil culture. Poets wrote of waiting for the monsoon like waiting for a lover.",
    "ய்": "யாழ் — the ancient Tamil lute — begins with ய். This instrument was played in the royal courts of ancient Tamil kingdoms.",
    "ர்": "ர் appears in அரசு — kingdom. The three great Tamil kingdoms — Chola, Chera, Pandya — shaped South Asian history for centuries.",
    "ல்": "கலை — art — contains ல். Tamil arts encompass music, dance, sculpture, poetry, and architecture spanning millennia.",
    "வ்": "வாழ்க்கை — life — begins with வ். Tamil literature celebrates life in all its fullness, from love to loss to liberation.",
    "ழ்": "The zh sound in ழ் exists in almost no other language on earth. It is considered Tamil's most unique gift to world linguistics.",
    "ள்": "விளக்கு — lamp — contains ள். The lamp is sacred in Tamil homes. It is lit at dawn and dusk as an act of devotion.",
    "ற்": "பறவை — bird — contains ற். In classical Tamil love poetry, birds carried messages between separated lovers.",
    "ன்": "தென்றல் — the southern breeze — contains ன். Tamil poets wrote of this gentle wind as a messenger of longing.",
    "ஃ": "ஃ is found in almost no modern Tamil words — yet it completes the script. Ancient Tamil inscriptions used it to mark a unique breath sound found nowhere else on earth.",
]
