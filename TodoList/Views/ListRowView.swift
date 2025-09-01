//
//  ListRowView.swift
//  TodoList
//
//  Created by Алан Парастаев on 25.08.2025.
//

import SwiftUI



struct ListRowView: View {
    
    
    
    let item: ItemModel
    
    var body: some View {
        HStack {
            Image(systemName: item.isDone ? "checkmark.circle" : "circle")
                .foregroundStyle(item.isDone ? Color.green : .red)
            Text(item.text)
        }
        .font(.title2)
        .padding(.vertical, 2)
    }
}

#Preview {
     var item1 = ItemModel(text: "Test", isDone: false)
     var item2 = ItemModel(text: "Test two", isDone: true)
    Group {
        ListRowView(item: item1)
            .padding()
        ListRowView(item: item2)
    }
    
}
