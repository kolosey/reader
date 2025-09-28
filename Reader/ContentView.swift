import SwiftUI

struct ContentView: View {
    @StateObject private var dataManager = DataManager.shared
    @StateObject private var translationService = TranslationService.shared
    @State private var selectedArticle: Article?
    @State private var showingAddArticle = false
    @State private var searchText = ""
    @State private var showingFavorites = false
    @State private var selectedLanguage = "all"
    @State private var selectedDifficulty = "all"
    
    var filteredArticles: [Article] {
        var articles = showingFavorites ? dataManager.articles.filter { $0.isFavorite } : dataManager.articles
        
        // Filter by language
        if selectedLanguage != "all" {
            articles = articles.filter { $0.sourceLanguage == selectedLanguage }
        }
        
        // Filter by difficulty
        if selectedDifficulty != "all" {
            articles = articles.filter { $0.difficultyLevel.rawValue.lowercased() == selectedDifficulty }
        }
        
        // Filter by search text
        if !searchText.isEmpty {
            articles = articles.filter { article in
                article.title.localizedCaseInsensitiveContains(searchText) ||
                article.content.localizedCaseInsensitiveContains(searchText) ||
                article.author.localizedCaseInsensitiveContains(searchText) ||
                article.tags.contains { $0.localizedCaseInsensitiveContains(searchText) }
            }
        }
        
        return articles.sorted { $0.dateAdded > $1.dateAdded }
    }
    
    var availableLanguages: [String] {
        let languages = Set(dataManager.articles.map { $0.sourceLanguage })
        return ["all"] + languages.sorted()
    }
    
    var body: some View {
        NavigationSplitView {
            VStack {
                // Language and Difficulty Filters
                FilterBar(
                    selectedLanguage: $selectedLanguage,
                    selectedDifficulty: $selectedDifficulty,
                    availableLanguages: availableLanguages
                )
                .padding(.horizontal)
                
                SearchBar(text: $searchText)
                    .padding(.horizontal)
                
                List {
                    ForEach(filteredArticles) { article in
                        LanguageArticleRow(article: article) {
                            toggleFavorite(article)
                        }
                        .onTapGesture {
                            selectedArticle = article
                        }
                    }
                    .onDelete(perform: deleteArticles)
                }
                .listStyle(PlainListStyle())
            }
            .navigationTitle("Language Reader")
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: {
                        showingFavorites.toggle()
                    }) {
                        Image(systemName: showingFavorites ? "heart.fill" : "heart")
                            .foregroundColor(showingFavorites ? .red : .primary)
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        showingAddArticle = true
                    }) {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingAddArticle) {
                AddLanguageArticleView { article in
                    dataManager.addArticle(article)
                }
            }
        } detail: {
            if let article = selectedArticle {
                LanguageArticleDetailView(article: article)
            } else {
                VStack(spacing: 20) {
                    Image(systemName: "book.fill")
                        .font(.system(size: 60))
                        .foregroundColor(.secondary)
                    
                    Text("Select an article to start reading")
                        .foregroundColor(.secondary)
                        .font(.title2)
                        .multilineTextAlignment(.center)
                    
                    Text("Choose from your collection of foreign language articles and practice reading with instant translations.")
                        .foregroundColor(.secondary)
                        .font(.body)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                }
            }
        }
    }
    
    private func toggleFavorite(_ article: Article) {
        var updatedArticle = article
        updatedArticle.isFavorite.toggle()
        dataManager.updateArticle(updatedArticle)
    }
    
    private func deleteArticles(offsets: IndexSet) {
        let articlesToDelete = offsets.map { filteredArticles[$0] }
        for article in articlesToDelete {
            if let index = dataManager.articles.firstIndex(where: { $0.id == article.id }) {
                dataManager.articles.remove(at: index)
            }
        }
        dataManager.saveArticles()
    }
}

struct SearchBar: View {
    @Binding var text: String
    
    var body: some View {
        HStack {
            Image(systemName: "magnifyingglass")
                .foregroundColor(.gray)
            
            TextField("Search articles...", text: $text)
                .textFieldStyle(RoundedBorderTextFieldStyle())
        }
    }
}

struct LanguageArticleRow: View {
    let article: Article
    let onFavoriteToggle: () -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                HStack(spacing: 8) {
                    Text(article.languageFlag)
                        .font(.title2)
                    
                    Text(article.title)
                        .font(.headline)
                        .lineLimit(2)
                }
                
                Spacer()
                
                Button(action: onFavoriteToggle) {
                    Image(systemName: article.isFavorite ? "heart.fill" : "heart")
                        .foregroundColor(article.isFavorite ? .red : .gray)
                        .font(.system(size: 16))
                }
            }
            
            Text(article.preview)
                .font(.body)
                .foregroundColor(.secondary)
                .lineLimit(3)
            
            HStack {
                Text(article.author)
                    .font(.caption)
                    .foregroundColor(.blue)
                
                Spacer()
                
                // Difficulty badge
                Text(article.difficultyLevel.rawValue)
                    .font(.caption2)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 2)
                    .background(getDifficultyColor(article.difficultyLevel).opacity(0.2))
                    .foregroundColor(getDifficultyColor(article.difficultyLevel))
                    .cornerRadius(4)
                
                Text("\(article.readingTime) min")
                    .font(.caption)
                    .foregroundColor(.secondary)
                
                Text(article.dateAdded, style: .relative)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            if !article.tags.isEmpty {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack {
                        ForEach(article.tags, id: \.self) { tag in
                            Text(tag)
                                .font(.caption2)
                                .padding(.horizontal, 8)
                                .padding(.vertical, 4)
                                .background(Color.blue.opacity(0.1))
                                .foregroundColor(.blue)
                                .cornerRadius(8)
                        }
                    }
                }
            }
        }
        .padding(.vertical, 4)
    }
    
    private func getDifficultyColor(_ level: DifficultyLevel) -> Color {
        switch level {
        case .beginner: return .green
        case .intermediate: return .orange
        case .advanced: return .red
        }
    }
}

struct LanguageArticleDetailView: View {
    let article: Article
    @StateObject private var translationService = TranslationService.shared
    @State private var showingTranslation = false
    @State private var translatedTitle = ""
    @State private var translatedContent = ""
    @State private var isTranslating = false
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Text(article.languageFlag)
                            .font(.largeTitle)
                        
                        VStack(alignment: .leading) {
                            Text(article.title)
                                .font(.largeTitle)
                                .fontWeight(.bold)
                            
                            Text(translationService.getLanguageName(for: article.sourceLanguage))
                                .font(.caption)
                                .foregroundColor(.secondary)
                                .padding(.horizontal, 8)
                                .padding(.vertical, 2)
                                .background(Color.gray.opacity(0.1))
                                .cornerRadius(4)
                        }
                        
                        Spacer()
                    }
                    
                    HStack {
                        Text("By \(article.author)")
                            .font(.subheadline)
                            .foregroundColor(.blue)
                        
                        Spacer()
                        
                        Text("\(article.readingTime) min read")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        
                        Text(article.dateAdded, style: .date)
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
                .padding(.bottom)
                
                // Translation Toggle
                HStack {
                    Button(action: toggleTranslation) {
                        HStack {
                            Image(systemName: "globe")
                            Text(showingTranslation ? "Hide Translation" : "Show Translation")
                        }
                        .font(.subheadline)
                        .foregroundColor(.blue)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(Color.blue.opacity(0.1))
                        .cornerRadius(8)
                    }
                    
                    Spacer()
                    
                    if showingTranslation {
                        Text("🇺🇸 English")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
                
                Divider()
                
                VStack(alignment: .leading, spacing: 12) {
                    Text(article.content)
                        .font(.body)
                        .lineSpacing(4)
                    
                    if showingTranslation {
                        Divider()
                        
                        if isTranslating {
                            HStack {
                                ProgressView()
                                    .scaleEffect(0.8)
                                Text("Translating...")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                            .padding()
                        } else {
                            VStack(alignment: .leading, spacing: 8) {
                                if !translatedTitle.isEmpty {
                                    Text(translatedTitle)
                                        .font(.title2)
                                        .fontWeight(.semibold)
                                        .foregroundColor(.blue)
                                }
                                
                                Text(translatedContent)
                                    .font(.body)
                                    .lineSpacing(4)
                                    .foregroundColor(.secondary)
                            }
                        }
                    }
                }
                
                Spacer(minLength: 100)
            }
            .padding()
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                ShareLink(item: article.title) {
                    Image(systemName: "square.and.arrow.up")
                }
            }
        }
        .onAppear {
            if showingTranslation && translatedContent.isEmpty {
                translateContent()
            }
        }
    }
    
    private func toggleTranslation() {
        showingTranslation.toggle()
        if showingTranslation && translatedContent.isEmpty {
            translateContent()
        }
    }
    
    private func translateContent() {
        isTranslating = true
        
        Task {
            let translatedTitleResult = await translationService.translateText(
                article.title,
                from: article.sourceLanguage,
                to: article.targetLanguage
            )
            
            let translatedContentResult = await translationService.translateText(
                article.content,
                from: article.sourceLanguage,
                to: article.targetLanguage
            )
            
            await MainActor.run {
                self.translatedTitle = translatedTitleResult
                self.translatedContent = translatedContentResult
                self.isTranslating = false
            }
        }
    }
}

struct FilterBar: View {
    @Binding var selectedLanguage: String
    @Binding var selectedDifficulty: String
    let availableLanguages: [String]
    @StateObject private var translationService = TranslationService.shared
    
    var body: some View {
        VStack(spacing: 8) {
            HStack {
                Text("Language:")
                    .font(.caption)
                    .foregroundColor(.secondary)
                
                Picker("Language", selection: $selectedLanguage) {
                    Text("All Languages").tag("all")
                    ForEach(availableLanguages.filter { $0 != "all" }, id: \.self) { language in
                        HStack {
                            Text(translationService.getLanguageFlag(for: language))
                            Text(translationService.getLanguageName(for: language))
                        }.tag(language)
                    }
                }
                .pickerStyle(MenuPickerStyle())
                
                Spacer()
                
                Text("Difficulty:")
                    .font(.caption)
                    .foregroundColor(.secondary)
                
                Picker("Difficulty", selection: $selectedDifficulty) {
                    Text("All Levels").tag("all")
                    ForEach(DifficultyLevel.allCases, id: \.self) { level in
                        Text(level.rawValue).tag(level.rawValue.lowercased())
                    }
                }
                .pickerStyle(MenuPickerStyle())
            }
        }
    }
}

struct AddLanguageArticleView: View {
    @Environment(\.dismiss) private var dismiss
    @StateObject private var translationService = TranslationService.shared
    @State private var title = ""
    @State private var content = ""
    @State private var author = ""
    @State private var tags = ""
    @State private var isFavorite = false
    @State private var selectedSourceLanguage = "auto"
    @State private var selectedTargetLanguage = "en"
    @State private var selectedDifficulty = DifficultyLevel.beginner
    
    let onSave: (Article) -> Void
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Article Details")) {
                    TextField("Title", text: $title)
                    TextField("Author", text: $author)
                    Toggle("Mark as Favorite", isOn: $isFavorite)
                }
                
                Section(header: Text("Language Settings")) {
                    Picker("Source Language", selection: $selectedSourceLanguage) {
                        Text("Auto-detect").tag("auto")
                        ForEach(translationService.supportedLanguages, id: \.code) { language in
                            HStack {
                                Text(language.flag)
                                Text(language.name)
                            }.tag(language.code)
                        }
                    }
                    
                    Picker("Target Language", selection: $selectedTargetLanguage) {
                        ForEach(translationService.supportedLanguages, id: \.code) { language in
                            HStack {
                                Text(language.flag)
                                Text(language.name)
                            }.tag(language.code)
                        }
                    }
                    
                    Picker("Difficulty Level", selection: $selectedDifficulty) {
                        ForEach(DifficultyLevel.allCases, id: \.self) { level in
                            Text(level.rawValue).tag(level)
                        }
                    }
                }
                
                Section(header: Text("Tags")) {
                    TextField("Enter tags separated by commas", text: $tags)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                }
                
                Section(header: Text("Content")) {
                    TextEditor(text: $content)
                        .frame(minHeight: 200)
                }
            }
            .navigationTitle("Add Language Article")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        let tagArray = tags.components(separatedBy: ",")
                            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
                            .filter { !$0.isEmpty }
                        
                        let article = Article(
                            title: title,
                            content: content,
                            author: author.isEmpty ? "Unknown" : author,
                            dateAdded: Date(),
                            isFavorite: isFavorite,
                            tags: tagArray,
                            sourceLanguage: selectedSourceLanguage,
                            targetLanguage: selectedTargetLanguage,
                            difficultyLevel: selectedDifficulty
                        )
                        onSave(article)
                        dismiss()
                    }
                    .disabled(title.isEmpty || content.isEmpty)
                }
            }
        }
    }
}


#Preview {
    ContentView()
}
