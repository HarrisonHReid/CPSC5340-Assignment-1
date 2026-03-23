//
//  ContentView.swift
//  EmojiCounter
//
//  Created by Britt.Reid on 2026-03-22.
//

import SwiftUI

struct EmojiItem: Identifiable {
    let id = UUID()
    let emoji: String
    var count: Int
}

struct ContentView: View {
    @State private var emojiList = [
        EmojiItem(emoji: "🤣", count: 0),
        EmojiItem(emoji: "🤪", count: 0),
        EmojiItem(emoji: "😀", count: 0),
        EmojiItem(emoji: "🤩", count: 0),
        EmojiItem(emoji: "😂", count: 0)
    ]
    
    var body: some View {
        NavigationStack {
            List {
                ForEach($emojiList) { $item in
                    HStack {
                        Text(item.emoji)
                        Text("Counter: \(item.count)")
                            .foregroundColor(.red)
                        
                        Spacer()
                        
                        HStack(spacing: 15) {
                            Button {
                                item.count += 1
                            } label: {
                                Image(systemName: "plus.circle")
                            }
                            
                            Button {
                                item.count -= 1
                            } label: {
                                Image(systemName: "minus.circle")
                            }
                        }
                        .font(.title2)
                        .foregroundColor(.red)
                        .buttonStyle(.borderless)
                    }
                    .padding(.vertical, 8)
                }
            }
            .navigationTitle("Emoji Counter")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    ContentView()
}
