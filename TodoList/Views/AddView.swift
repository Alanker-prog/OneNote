//
//  AddView.swift
//  TodoList
//
//  Created by Алан Парастаев on 25.08.2025.
//

import SwiftUI

struct AddView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var listViewModel: ListViewModel
    @State private var textFieldText: String = ""
    
    @State var alertTitle: String = ""
    @State var showAlert: Bool = false
    
    var body: some View {
        ScrollView {
            VStack {
                TextField("Ввод", text: $textFieldText)
                    .padding(.horizontal)
                    .frame(height: 50)
                    .background(Color(UIColor.secondarySystemBackground))
                    .cornerRadius(10)
                
                Button {
                    saveButtonPressd()
                } label: {
                    Text("Сохранить")
                        .foregroundColor(.white)
                        .font(.headline)
                        .frame(height: 50)
                        .frame(maxWidth: .infinity)
                        .background(Color(#colorLiteral(red: 0.4392156899, green: 0.01176470611, blue: 0.1921568662, alpha: 1)))
                        .cornerRadius(10)
                    
                }

            }
            
        }
        .padding(14)
        .navigationTitle("Добавь заметку 🖋️")
        .alert(alertTitle, isPresented: $showAlert) {
            Button("OK", role: .cancel) {}
        }
        
    }
    func saveButtonPressd() {
        if textIsaAppropriate() {
            listViewModel.addNewItem(text: textFieldText)
            dismiss()
        }
       
    }
    
    func textIsaAppropriate() -> Bool {
        if textFieldText.isEmpty  {
            alertTitle = "Введите значение"
            showAlert.toggle()
            return false
        }
        return true
    }

}

#Preview {
    NavigationStack {
        AddView()
    }
    .environmentObject(ListViewModel() )
}
