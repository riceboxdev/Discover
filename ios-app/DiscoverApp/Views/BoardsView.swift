// BoardsView.swift
// User's boards/collections

import SwiftUI

struct BoardsView: View {
    @State private var boards: [Board] = []
    @State private var showNewBoardSheet = false
    
    var body: some View {
        NavigationStack {
            VStack {
                if boards.isEmpty {
                    VStack(spacing: 12) {
                        Image(systemName: "bookmark")
                            .font(.system(size: 40))
                            .foregroundColor(.gray)
                        
                        Text("No boards yet")
                            .font(.headline)
                        
                        Text("Create your first board to save pins")
                            .font(.caption)
                            .foregroundColor(.gray)
                        
                        Button(action: { showNewBoardSheet = true }) {
                            Text("Create Board")
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.blue)
                                .foregroundColor(.white)
                                .cornerRadius(8)
                        }
                        .padding()
                    }
                    .frame(maxHeight: .infinity, alignment: .center)
                } else {
                    ScrollView {
                        LazyVStack(spacing: 12) {
                            ForEach(boards) { board in
                                NavigationLink(destination: BoardDetailView(board: board)) {
                                    HStack(spacing: 12) {
                                        RoundedRectangle(cornerRadius: 8)
                                            .fill(Color.blue.opacity(0.2))
                                            .frame(width: 80, height: 80)
                                        
                                        VStack(alignment: .leading, spacing: 4) {
                                            Text(board.name)
                                                .font(.subheadline)
                                                .fontWeight(.semibold)
                                            
                                            Text("\(board.pins.count) pins")
                                                .font(.caption)
                                                .foregroundColor(.gray)
                                        }
                                        
                                        Spacer()
                                        
                                        Image(systemName: "chevron.right")
                                            .foregroundColor(.gray)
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
                }
            }
            .navigationTitle("Boards")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { showNewBoardSheet = true }) {
                        Image(systemName: "plus")
                    }
                }
            }
        }
    }
}

struct BoardDetailView: View {
    let board: Board
    
    var body: some View {
        VStack {
            Text(board.name)
                .font(.title2)
                .fontWeight(.bold)
            
            Text("\(board.pins.count) pins")
                .font(.caption)
                .foregroundColor(.gray)
        }
        .navigationTitle(board.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    BoardsView()
}
