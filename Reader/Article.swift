import Foundation

struct Article: Identifiable, Codable, Hashable {
    let id = UUID()
    var title: String
    var content: String
    var author: String
    let dateAdded: Date
    var isFavorite: Bool = false
    var tags: [String] = []
    var sourceLanguage: String = "auto"
    var targetLanguage: String = "en"
    var translatedTitle: String = ""
    var translatedContent: String = ""
    var difficultyLevel: DifficultyLevel = .beginner
    
    init(title: String, content: String, author: String, dateAdded: Date, isFavorite: Bool = false, tags: [String] = [], sourceLanguage: String = "auto", targetLanguage: String = "en", difficultyLevel: DifficultyLevel = .beginner) {
        self.title = title
        self.content = content
        self.author = author
        self.dateAdded = dateAdded
        self.isFavorite = isFavorite
        self.tags = tags
        self.sourceLanguage = sourceLanguage
        self.targetLanguage = targetLanguage
        self.difficultyLevel = difficultyLevel
    }
    
    var readingTime: Int {
        let wordsPerMinute = 150 // Slower for foreign language
        let wordCount = content.components(separatedBy: .whitespacesAndNewlines).count
        return max(1, wordCount / wordsPerMinute)
    }
    
    var preview: String {
        let maxLength = 150
        if content.count <= maxLength {
            return content
        }
        let endIndex = content.index(content.startIndex, offsetBy: maxLength)
        return String(content[..<endIndex]) + "..."
    }
    
    var languageFlag: String {
        return getFlagForLanguage(sourceLanguage)
    }
    
    private func getFlagForLanguage(_ language: String) -> String {
        switch language {
        case "es": return "🇪🇸"
        case "fr": return "🇫🇷"
        case "de": return "🇩🇪"
        case "it": return "🇮🇹"
        case "pt": return "🇵🇹"
        case "ru": return "🇷🇺"
        case "ja": return "🇯🇵"
        case "ko": return "🇰🇷"
        case "zh": return "🇨🇳"
        case "ar": return "🇸🇦"
        case "hi": return "🇮🇳"
        case "nl": return "🇳🇱"
        case "sv": return "🇸🇪"
        case "no": return "🇳🇴"
        case "da": return "🇩🇰"
        case "fi": return "🇫🇮"
        case "pl": return "🇵🇱"
        case "tr": return "🇹🇷"
        case "th": return "🇹🇭"
        case "vi": return "🇻🇳"
        default: return "🌍"
        }
    }
}

enum DifficultyLevel: String, CaseIterable, Codable {
    case beginner = "Beginner"
    case intermediate = "Intermediate"
    case advanced = "Advanced"
    
    var color: String {
        switch self {
        case .beginner: return "green"
        case .intermediate: return "orange"
        case .advanced: return "red"
        }
    }
}
