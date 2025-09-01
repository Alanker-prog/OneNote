 //
//  ListView.swift
//  TodoList
//
//  Created by Алан Парастаев on 25.08.2025.
//

import SwiftUI

struct ListView: View {
    @EnvironmentObject  var listViewModel: ListViewModel

    var body: some View {
        ZStack {
            if listViewModel.items.isEmpty {
                NoItemsView().transition(AnyTransition.opacity.animation(.easeIn))
            } else {
                List {
                    ForEach(listViewModel.items) { item in
                        ListRowView(item: item)
                            .onTapGesture {
                                withAnimation(.linear) {
                                    listViewModel.updateItem(item: item)
                                }
                            }
                    }
                    .onDelete (perform: listViewModel.deliteItem)
                    .onMove (perform: listViewModel.moveItem)
                      
                    
                    
                }
            }
        }
        
        .navigationTitle("Todo List ✍🏻")
        /*нет небходимости писать Button в .toolbar ,потому что ToolbarItemGroup работает сама как кнопка . По этой причине можно писать сразу команды прямо в теле ToolbarItemGroup*/
        .toolbar {
                        ToolbarItemGroup(placement: .navigationBarLeading) {
                            EditButton()
                                
                        }
                        
                        ToolbarItemGroup(placement: .navigationBarTrailing) {
                           
                    
                                NavigationLink("Add", destination:  AddView())
                            }
                        }
                    }
                }
    

#Preview {
    NavigationStack {
        ListView()
    }
    .environmentObject(ListViewModel())

   
}
