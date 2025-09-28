import Foundation

struct Article: Identifiable, Codable, Hashable {
    let id = UUID()
    var title: String
    var content: String
    var author: String
    let dateAdded: Date
    var isFavorite: Bool = false
    var tags: [String] = []
    
    init(title: String, content: String, author: String, dateAdded: Date, isFavorite: Bool = false, tags: [String] = []) {
        self.title = title
        self.content = content
        self.author = author
        self.dateAdded = dateAdded
        self.isFavorite = isFavorite
        self.tags = tags
    }
    
    var readingTime: Int {
        let wordsPerMinute = 200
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
}
