//
//  ListViewModel.swift
//  TodoList
//
//  Created by Алан Парастаев on 27.08.2025.
//

import Foundation

/*
  ❌ ОСНОВНЫЕ БАЗОВЫЕ ФУНКЦИИ
 
   ✅ Create - добавление элемента (создает новые элементы)
   ✅ Read - получения элемента (считывает информацию о элементах)
   ✅ Update - обновление элемента (обновляет статус элемента)
   ✅ Delete - удаление элемпнта (удаление элемента свайпом)
 */

class ListViewModel: ObservableObject {
    
    @Published var items: [ItemModel] = [] {
        didSet {
            saveItems()
        }
    }
    
    let itemsKey: String = "items_list"
    
    init() {
        getItems()
    }
    
    func getItems() {
        guard
            let data = UserDefaults.standard.data(forKey: itemsKey),
            let decodedItems = try? JSONDecoder().decode([ItemModel].self, from: data)
        else { return }
        self.items = decodedItems
    }
    
    func deliteItem(indexSet: IndexSet) {
        items.remove(atOffsets: indexSet)
    }
    
    func moveItem(from: IndexSet , to: Int) {
        items.move(fromOffsets: from, toOffset: to)
    }
    
    func addNewItem(text: String) {
        items.append(ItemModel(text: text, isDone: false))
    }
    
    func updateItem(item: ItemModel) {
        if let index = items.firstIndex(where: { $0.id == item.id }) {
            items[index] = item.updateCompletion()
        }
    }
    
    func saveItems() {
        if let encodedData = try? JSONEncoder().encode(items) {
            UserDefaults.standard.set(encodedData, forKey: itemsKey )
        }
    }
}
