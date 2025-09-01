//
//  ItemModel.swift
//  TodoList
//
//  Created by Алан Парастаев on 26.08.2025.
//

import Foundation

struct ItemModel: Identifiable, Codable {
    var id: String = UUID().uuidString
    var text: String
    var isDone: Bool = false
    
    init(id: String = UUID().uuidString, text: String, isDone: Bool) {
        self.id = id
        self.text = text
        self.isDone = isDone
    }
    
    func updateCompletion() -> ItemModel {
        return ItemModel(id: id, text: text, isDone: !isDone)
    }
}
