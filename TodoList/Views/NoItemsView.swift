//
//  NoItemsView.swift
//  TodoList
//
//  Created by Алан Парастаев on 30.08.2025.
//

import SwiftUI

struct NoItemsView: View {
    
    @State var animate: Bool = false
    
    let secondaryAccentColor = Color("SecondaryAccentColor")
    
    var body: some View {
        ScrollView {
            VStack(spacing: 10.0) {
                Text("Создайте первую заметку")
                    .font(.title)
                    .fontWeight(.semibold)
                Text("Начните работу в заметках, чтобы повысить свою продуктивность")
                    .padding(10)
                NavigationLink(destination: AddView()) {
                    Text("Добавить заметку")
                        .foregroundStyle(.white)
                        .font(.headline)
                        .frame( height: 55)
                        .frame(maxWidth: .infinity)
                        .background(animate ? secondaryAccentColor : Color.accentColor)
                        .cornerRadius(10)
                        .padding(10)
                }
                .padding(.horizontal,animate ? 30 : 30)
                .shadow(color: animate ? secondaryAccentColor.opacity(0.7) : Color.accentColor.opacity(0.7),
                        radius: animate ? 15 : 10,
                        x: 0,
                        y: animate ? 15 : 20)
                .scaleEffect(animate ? 1.1 : 1.0)
                .offset(y: animate ? -7 : 0)
            }
            .frame(maxWidth: 400)
            .multilineTextAlignment(.center)
            .padding(40)
            .onAppear(perform: addAnimation)
        }
        .frame( maxWidth: .infinity,  maxHeight: .infinity )
    }
    func addAnimation() {
        guard !animate else { return }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            withAnimation(
                Animation
                    .easeInOut(duration: 2.2)
                    .repeatForever()
            ) {
                animate.toggle()
            }
        }
    }
}

#Preview {
    NavigationStack {
        NoItemsView()
            .navigationTitle("Title")
    }
}
