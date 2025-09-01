//
//  TodoListApp.swift
//  TodoList
//
//  Created by Алан Парастаев on 25.08.2025.
//

import SwiftUI
/*
 Архетектура - MVVM
 
 Model - data point(точка данных)
 View - UI(интефейс приложения)
 ViewModel - manages Models for View(Это наблюдаемый обьект или класс котрый управляет предстоввлениями)
 
 */
@main
struct TodoListApp: App {
    
    @StateObject var listViewModel: ListViewModel = ListViewModel()
    
    var body: some Scene {
        WindowGroup {
            NavigationStack {
                ListView()
            }
            .environmentObject(listViewModel)
            
        }
    }
}
