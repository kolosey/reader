import Foundation

class DataManager: ObservableObject {
    static let shared = DataManager()
    
    @Published var articles: [Article] = []
    
    private let userDefaults = UserDefaults.standard
    private let articlesKey = "SavedArticles"
    
    private init() {
        loadArticles()
    }
    
    func saveArticles() {
        if let encoded = try? JSONEncoder().encode(articles) {
            userDefaults.set(encoded, forKey: articlesKey)
        }
    }
    
    func loadArticles() {
        if let data = userDefaults.data(forKey: articlesKey),
           let decoded = try? JSONDecoder().decode([Article].self, from: data) {
            articles = decoded
        } else {
            // Load sample data if no saved articles
            loadSampleData()
        }
    }
    
    func addArticle(_ article: Article) {
        articles.append(article)
        saveArticles()
    }
    
    func deleteArticle(at indexSet: IndexSet) {
        articles.remove(atOffsets: indexSet)
        saveArticles()
    }
    
    func updateArticle(_ article: Article) {
        if let index = articles.firstIndex(where: { $0.id == article.id }) {
            articles[index] = article
            saveArticles()
        }
    }
    
    private func loadSampleData() {
        articles = [
            Article(
                title: "Welcome to Reader",
                content: """
                This is your personal reading app! Here you can:
                
                • Save articles and documents
                • Organize your reading list
                • Search through your content
                • Enjoy a clean, distraction-free reading experience
                
                Tap the + button to add your first article, or start reading one of the sample articles below.
                """,
                author: "Reader App",
                dateAdded: Date()
            ),
            Article(
                title: "Getting Started with iOS Development",
                content: """
                iOS development with SwiftUI has revolutionized how we build mobile applications. The declarative syntax makes it easier than ever to create beautiful, responsive user interfaces.
                
                Key concepts to understand:
                
                1. Views and ViewModifiers
                2. State management with @State, @Binding, and @ObservedObject
                3. Navigation with NavigationView and NavigationLink
                4. Data persistence with Core Data or UserDefaults
                
                SwiftUI's preview system allows developers to see changes in real-time, making the development process much more efficient.
                """,
                author: "iOS Developer",
                dateAdded: Date().addingTimeInterval(-86400)
            ),
            Article(
                title: "The Future of Mobile Reading",
                content: """
                Mobile reading has evolved significantly over the past decade. With the rise of smartphones and tablets, people are consuming more content than ever before.
                
                Trends shaping the future:
                
                • Personalized content recommendations
                • Interactive reading experiences
                • Voice-to-text and text-to-speech integration
                • Augmented reality for enhanced storytelling
                
                As technology continues to advance, we can expect even more innovative ways to consume and interact with written content.
                """,
                author: "Tech Writer",
                dateAdded: Date().addingTimeInterval(-172800)
            )
        ]
        saveArticles()
    }
}
