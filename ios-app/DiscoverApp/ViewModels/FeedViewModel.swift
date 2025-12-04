// FeedViewModel.swift
// Manages feed data and recommendations

import SwiftUI
import Combine

@MainActor
class FeedViewModel: ObservableObject {
    @Published var pins: [Pin] = []
    @Published var isLoading = false
    @Published var errorMessage = ""
    
    private var apiUrl = ProcessInfo.processInfo.environment["API_URL"] ?? "http://localhost:5001"
    
    func fetchFeed(userId: String) async {
        isLoading = true
        defer { isLoading = false }
        
        let endpoint = "\(apiUrl)/getRecommendations"
        guard let url = URL(string: endpoint) else {
            errorMessage = "Invalid URL"
            return
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        let body: [String: Any] = ["userId": userId, "limit": 20]
        request.httpBody = try? JSONSerialization.data(withJSONObject: body)
        
        do {
            let (data, response) = try await URLSession.shared.data(for: request)
            
            guard let httpResponse = response as? HTTPURLResponse,
                  (200...299).contains(httpResponse.statusCode) else {
                errorMessage = "Server error"
                return
            }
            
            let decoder = JSONDecoder()
            decoder.dateDecodingStrategy = .iso8601
            let result = try decoder.decode([String: [Pin]].self, from: data)
            self.pins = result["recommendations"] ?? []
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
