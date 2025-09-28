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
                title: "Bienvenido a Reader",
                content: """
                ¡Esta es tu aplicación de lectura personal! Aquí puedes:
                
                • Guardar artículos y documentos
                • Organizar tu lista de lectura
                • Buscar en tu contenido
                • Disfrutar de una experiencia de lectura limpia y sin distracciones
                
                Toca el botón + para agregar tu primer artículo, o comienza a leer uno de los artículos de muestra a continuación.
                """,
                author: "Reader App",
                dateAdded: Date(),
                sourceLanguage: "es",
                targetLanguage: "en",
                difficultyLevel: .beginner
            ),
            Article(
                title: "Le Petit Prince",
                content: """
                Il était une fois un petit prince qui habitait une planète à peine plus grande que lui. Il avait besoin d'un ami.
                
                Sur sa planète, il y avait des volcans et une rose. La rose était très belle mais aussi très orgueilleuse. Le petit prince décida de voyager pour découvrir d'autres mondes.
                
                Il visita plusieurs planètes et rencontra des personnages étranges : un roi, un vaniteux, un buveur, un businessman, un allumeur de réverbères et un géographe.
                """,
                author: "Antoine de Saint-Exupéry",
                dateAdded: Date().addingTimeInterval(-86400),
                sourceLanguage: "fr",
                targetLanguage: "en",
                difficultyLevel: .intermediate
            ),
            Article(
                title: "Die Zukunft des Lernens",
                content: """
                Technologie verändert die Art, wie wir lernen. Mit künstlicher Intelligenz und maschinellem Lernen können wir personalisierte Lernerfahrungen schaffen.
                
                Die Vorteile sind vielfältig:
                
                • Anpassung an individuelle Lerngeschwindigkeiten
                • Sofortiges Feedback und Korrekturen
                • Zugang zu globalen Lernressourcen
                • Interaktive und immersive Erfahrungen
                
                Die Zukunft des Lernens liegt in der Kombination aus menschlicher Kreativität und technologischer Innovation.
                """,
                author: "Bildungsexperte",
                dateAdded: Date().addingTimeInterval(-172800),
                sourceLanguage: "de",
                targetLanguage: "en",
                difficultyLevel: .intermediate
            ),
            Article(
                title: "料理の基本",
                content: """
                料理を始める前に、基本的な調理器具と材料を準備することが重要です。
                
                必要な調理器具：
                • 包丁とまな板
                • フライパンと鍋
                • 計量カップとスプーン
                • ボウルとざる
                
                基本的な調理技術を学ぶことで、美味しい料理を作ることができます。練習を重ねることが上達の秘訣です。
                """,
                author: "料理の先生",
                dateAdded: Date().addingTimeInterval(-259200),
                sourceLanguage: "ja",
                targetLanguage: "en",
                difficultyLevel: .advanced
            ),
            Article(
                title: "La Tecnología en la Educación",
                content: """
                La tecnología está transformando la educación de maneras nunca antes vistas. Los estudiantes ahora tienen acceso a recursos de aprendizaje ilimitados.
                
                Beneficios clave:
                
                • Aprendizaje personalizado
                • Acceso global a la información
                • Herramientas interactivas
                • Colaboración en tiempo real
                
                Los educadores deben adaptarse a estos cambios para preparar a los estudiantes para el futuro.
                """,
                author: "Profesor de Tecnología",
                dateAdded: Date().addingTimeInterval(-345600),
                sourceLanguage: "es",
                targetLanguage: "en",
                difficultyLevel: .intermediate
            )
        ]
        saveArticles()
    }
}
