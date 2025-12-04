// FeedView.swift
// Main feed displaying pins

import SwiftUI

struct FeedView: View {
    @StateObject private var viewModel = FeedViewModel()
    @EnvironmentObject var authViewModel: AuthViewModel
    
    let columns = [
        GridItem(.flexible(), spacing: 8),
        GridItem(.flexible(), spacing: 8),
    ]
    
    var body: some View {
        NavigationStack {
            ZStack {
                if viewModel.isLoading && viewModel.pins.isEmpty {
                    ProgressView()
                } else if viewModel.pins.isEmpty {
                    VStack {
                        Text("No content yet")
                            .font(.headline)
                        Text("Check back later")
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                } else {
                    ScrollView {
                        LazyVGrid(columns: columns, spacing: 8) {
                            ForEach(viewModel.pins) { pin in
                                NavigationLink(destination: PinDetailView(pin: pin)) {
                                    PinCard(pin: pin)
                                }
                            }
                        }
                        .padding(8)
                    }
                }
            }
            .navigationTitle("Discover")
            .task {
                if let userId = authViewModel.user?.id {
                    await viewModel.fetchFeed(userId: userId)
                }
            }
        }
    }
}

struct PinCard: View {
    let pin: Pin
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            // Placeholder for image
            RoundedRectangle(cornerRadius: 8)
                .fill(Color.gray.opacity(0.2))
                .aspectRatio(1, contentMode: .fit)
                .overlay(
                    Image(systemName: "photo")
                        .foregroundColor(.gray)
                )
            
            VStack(alignment: .leading, spacing: 4) {
                Text(pin.title)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .lineLimit(2)
                
                if !pin.tags.isEmpty {
                    FlowLayout(items: pin.tags.prefix(2).map { $0 }) { tag in
                        Text(tag)
                            .font(.caption)
                            .padding(.horizontal, 6)
                            .padding(.vertical, 2)
                            .background(Color.blue.opacity(0.1))
                            .cornerRadius(4)
                    }
                }
            }
            .padding(8)
        }
        .background(Color.white)
        .cornerRadius(8)
        .shadow(radius: 2)
    }
}

// Simple flow layout for tags
struct FlowLayout<T: Identifiable, Content: View>: View {
    let items: [T]
    let content: (T) -> Content
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            var lineItems: [[T]] = []
            var currentLine: [T] = []
            
            ForEach(items, id: \.id) { item in
                currentLine.append(item)
            }
            if !currentLine.isEmpty {
                lineItems.append(currentLine)
            }
            
            ForEach(lineItems.indices, id: \.self) { lineIndex in
                HStack(spacing: 4) {
                    ForEach(lineItems[lineIndex]) { item in
                        content(item)
                    }
                    Spacer()
                }
            }
        }
    }
}

#Preview {
    FeedView()
        .environmentObject(AuthViewModel())
}
