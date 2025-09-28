import Foundation
import NaturalLanguage

class TranslationService: ObservableObject {
    static let shared = TranslationService()
    
    private init() {}
    
    // Supported languages with their codes and names
    let supportedLanguages: [(code: String, name: String, flag: String)] = [
        ("en", "English", "🇺🇸"),
        ("es", "Spanish", "🇪🇸"),
        ("fr", "French", "🇫🇷"),
        ("de", "German", "🇩🇪"),
        ("it", "Italian", "🇮🇹"),
        ("pt", "Portuguese", "🇵🇹"),
        ("ru", "Russian", "🇷🇺"),
        ("ja", "Japanese", "🇯🇵"),
        ("ko", "Korean", "🇰🇷"),
        ("zh", "Chinese", "🇨🇳"),
        ("ar", "Arabic", "🇸🇦"),
        ("hi", "Hindi", "🇮🇳"),
        ("nl", "Dutch", "🇳🇱"),
        ("sv", "Swedish", "🇸🇪"),
        ("no", "Norwegian", "🇳🇴"),
        ("da", "Danish", "🇩🇰"),
        ("fi", "Finnish", "🇫🇮"),
        ("pl", "Polish", "🇵🇱"),
        ("tr", "Turkish", "🇹🇷"),
        ("th", "Thai", "🇹🇭"),
        ("vi", "Vietnamese", "🇻🇳")
    ]
    
    // Detect language of text
    func detectLanguage(of text: String) -> String {
        let recognizer = NLLanguageRecognizer()
        recognizer.processString(text)
        
        guard let language = recognizer.dominantLanguage else {
            return "auto"
        }
        
        return language.rawValue
    }
    
    // Simple translation using system APIs (placeholder for now)
    // In a real app, you'd use Apple's Translation framework or a third-party service
    func translateText(_ text: String, from sourceLanguage: String, to targetLanguage: String) async -> String {
        // For demo purposes, we'll simulate translation
        // In production, you would use:
        // 1. Apple's Translation framework (iOS 14+)
        // 2. Google Translate API
        // 3. Microsoft Translator
        // 4. Other translation services
        
        await Task.sleep(nanoseconds: 500_000_000) // Simulate network delay
        
        if sourceLanguage == targetLanguage {
            return text
        }
        
        // Simple placeholder translation logic
        switch targetLanguage {
        case "es":
            return "[Spanish] " + text
        case "fr":
            return "[French] " + text
        case "de":
            return "[German] " + text
        case "it":
            return "[Italian] " + text
        case "pt":
            return "[Portuguese] " + text
        case "ru":
            return "[Russian] " + text
        case "ja":
            return "[Japanese] " + text
        case "ko":
            return "[Korean] " + text
        case "zh":
            return "[Chinese] " + text
        case "ar":
            return "[Arabic] " + text
        case "hi":
            return "[Hindi] " + text
        default:
            return "[Translated] " + text
        }
    }
    
    // Get language name from code
    func getLanguageName(for code: String) -> String {
        return supportedLanguages.first { $0.code == code }?.name ?? "Unknown"
    }
    
    // Get language flag from code
    func getLanguageFlag(for code: String) -> String {
        return supportedLanguages.first { $0.code == code }?.flag ?? "🌍"
    }
    
    // Check if language is supported
    func isLanguageSupported(_ code: String) -> Bool {
        return supportedLanguages.contains { $0.code == code }
    }
}
