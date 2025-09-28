import SwiftUI

struct ContentView: View {
    @StateObject private var dataManager = DataManager.shared
    @State private var selectedArticle: Article?
    @State private var showingAddArticle = false
    @State private var searchText = ""
    @State private var showingFavorites = false
    
    var filteredArticles: [Article] {
        let articles = showingFavorites ? dataManager.articles.filter { $0.isFavorite } : dataManager.articles
        
        if searchText.isEmpty {
            return articles.sorted { $0.dateAdded > $1.dateAdded }
        } else {
            return articles.filter { article in
                article.title.localizedCaseInsensitiveContains(searchText) ||
                article.content.localizedCaseInsensitiveContains(searchText) ||
                article.author.localizedCaseInsensitiveContains(searchText) ||
                article.tags.contains { $0.localizedCaseInsensitiveContains(searchText) }
            }.sorted { $0.dateAdded > $1.dateAdded }
        }
    }
    
    var body: some View {
        NavigationSplitView {
            VStack {
                SearchBar(text: $searchText)
                    .padding(.horizontal)
                
                List {
                    ForEach(filteredArticles) { article in
                        ArticleRow(article: article) {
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
            .navigationTitle("Reader")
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
                AddArticleView { article in
                    dataManager.addArticle(article)
                }
            }
        } detail: {
            if let article = selectedArticle {
                ArticleDetailView(article: article)
            } else {
                Text("Select an article to read")
                    .foregroundColor(.secondary)
                    .font(.title2)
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

struct ArticleRow: View {
    let article: Article
    let onFavoriteToggle: () -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(article.title)
                    .font(.headline)
                    .lineLimit(2)
                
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
                
                Text("\(article.readingTime) min read")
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
}

struct ArticleDetailView: View {
    let article: Article
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                VStack(alignment: .leading, spacing: 8) {
                    Text(article.title)
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    
                    HStack {
                        Text("By \(article.author)")
                            .font(.subheadline)
                            .foregroundColor(.blue)
                        
                        Spacer()
                        
                        Text(article.dateAdded, style: .date)
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
                .padding(.bottom)
                
                Divider()
                
                Text(article.content)
                    .font(.body)
                    .lineSpacing(4)
                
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
    }
}

struct AddArticleView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var title = ""
    @State private var content = ""
    @State private var author = ""
    @State private var tags = ""
    @State private var isFavorite = false
    
    let onSave: (Article) -> Void
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Article Details")) {
                    TextField("Title", text: $title)
                    TextField("Author", text: $author)
                    Toggle("Mark as Favorite", isOn: $isFavorite)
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
            .navigationTitle("Add Article")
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
                            tags: tagArray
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
