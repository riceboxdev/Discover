// SearchView.swift
// Search with guided suggestions

import SwiftUI

struct SearchView: View {
    @State private var searchText = ""
    @State private var results: [Pin] = []
    @State private var guides: [String] = []
    @State private var selectedGuides: Set<String> = []
    @State private var isSearching = false
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 12) {
                // Search Bar
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(.gray)
                    
                    TextField("Search pins...", text: $searchText)
                        .textInputAutocapitalization(.none)
                        .disableAutocorrection(true)
                    
                    if !searchText.isEmpty {
                        Button(action: { searchText = "" }) {
                            Image(systemName: "xmark.circle.fill")
                                .foregroundColor(.gray)
                        }
                    }
                }
                .padding()
                .background(Color.gray.opacity(0.1))
                .cornerRadius(8)
                .padding()
                
                // Guide Suggestions
                if !guides.isEmpty {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Suggestions")
                            .font(.caption)
                            .fontWeight(.semibold)
                            .foregroundColor(.gray)
                            .padding(.horizontal)
                        
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 8) {
                                ForEach(guides, id: \.self) { guide in
                                    Button(action: { selectedGuides.toggle(guide) }) {
                                        Text(guide)
                                            .font(.caption)
                                            .padding(.horizontal, 12)
                                            .padding(.vertical, 6)
                                            .background(
                                                selectedGuides.contains(guide)
                                                    ? Color.blue
                                                    : Color.gray.opacity(0.2)
                                            )
                                            .foregroundColor(
                                                selectedGuides.contains(guide) ? .white : .black
                                            )
                                            .cornerRadius(16)
                                    }
                                }
                            }
                            .padding(.horizontal)
                        }
                    }
                }
                
                // Results
                if isSearching {
                    ProgressView()
                } else if !results.isEmpty {
                    ScrollView {
                        LazyVStack(spacing: 12) {
                            ForEach(results) { pin in
                                NavigationLink(destination: PinDetailView(pin: pin)) {
                                    HStack(spacing: 12) {
                                        RoundedRectangle(cornerRadius: 8)
                                            .fill(Color.gray.opacity(0.2))
                                            .frame(width: 80, height: 80)
                                        
                                        VStack(alignment: .leading, spacing: 4) {
                                            Text(pin.title)
                                                .font(.subheadline)
                                                .fontWeight(.semibold)
                                                .lineLimit(2)
                                            
                                            Text(pin.description)
                                                .font(.caption)
                                                .foregroundColor(.gray)
                                                .lineLimit(2)
                                        }
                                        
                                        Spacer()
                                    }
                                    .padding()
                                    .background(Color.white)
                                    .cornerRadius(8)
                                }
                                .foregroundColor(.primary)
                            }
                        }
                        .padding()
                    }
                } else if !searchText.isEmpty {
                    VStack {
                        Text("No results found")
                            .font(.headline)
                        Text("Try different keywords")
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                    .frame(maxHeight: .infinity, alignment: .center)
                } else {
                    VStack {
                        Text("Search for pins")
                            .font(.headline)
                        Text("Enter keywords to explore")
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                    .frame(maxHeight: .infinity, alignment: .center)
                }
                
                Spacer()
            }
            .navigationTitle("Search")
        }
    }
}

#Preview {
    SearchView()
}
