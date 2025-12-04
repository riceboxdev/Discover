// PinDetailView.swift
// Detailed view of a pin with related recommendations

import SwiftUI

struct PinDetailView: View {
    let pin: Pin
    @State private var isSaved = false
    @State private var selectedBoard: String?
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                // Pin Image
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.gray.opacity(0.2))
                    .aspectRatio(1, contentMode: .fit)
                    .overlay(
                        Image(systemName: "photo")
                            .font(.system(size: 40))
                            .foregroundColor(.gray)
                    )
                
                VStack(alignment: .leading, spacing: 12) {
                    Text(pin.title)
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    if !pin.description.isEmpty {
                        Text(pin.description)
                            .font(.body)
                            .foregroundColor(.gray)
                    }
                    
                    // Tags
                    if !pin.tags.isEmpty {
                        FlowLayout(items: pin.tags) { tag in
                            Text(tag)
                                .font(.caption)
                                .padding(.horizontal, 8)
                                .padding(.vertical, 4)
                                .background(Color.blue.opacity(0.1))
                                .cornerRadius(4)
                        }
                    }
                    
                    Divider()
                    
                    // Save Button
                    Button(action: { isSaved.toggle() }) {
                        HStack {
                            Image(systemName: isSaved ? "bookmark.fill" : "bookmark")
                            Text(isSaved ? "Saved" : "Save to Board")
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(isSaved ? Color.blue : Color.gray.opacity(0.2))
                        .foregroundColor(isSaved ? .white : .black)
                        .cornerRadius(8)
                    }
                }
                .padding()
                
                Divider()
                
                // Related Pins
                VStack(alignment: .leading, spacing: 12) {
                    Text("Related Pins")
                        .font(.headline)
                        .padding(.horizontal)
                    
                    VStack(spacing: 8) {
                        ForEach(0..<3, id: \.self) { _ in
                            HStack(spacing: 12) {
                                RoundedRectangle(cornerRadius: 8)
                                    .fill(Color.gray.opacity(0.2))
                                    .frame(width: 60, height: 60)
                                
                                VStack(alignment: .leading) {
                                    Text("Related Pin")
                                        .font(.subheadline)
                                        .fontWeight(.semibold)
                                    Text("Coming soon")
                                        .font(.caption)
                                        .foregroundColor(.gray)
                                }
                                
                                Spacer()
                            }
                            .padding()
                            .background(Color.white)
                            .cornerRadius(8)
                        }
                    }
                    .padding(.horizontal)
                }
            }
            .padding()
        }
        .navigationTitle("Pin Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    PinDetailView(pin: Pin(
        id: "1",
        title: "Beautiful Sunset",
        description: "A stunning sunset over the mountains",
        userId: "user1",
        storageUrl: "gs://bucket/sunset.jpg",
        tags: ["nature", "photography", "sunset"],
        embedding: [],
        createdAt: Date()
    ))
}
