//
//  DetailView.swift
//  TaskBoard
//
//  Created by Sithum Raigamage on 2025-11-19.
//

import SwiftUI

struct DetailView: View {
    
    @State var task: TaskModel
    
    var body: some View {
        VStack(spacing :20) {
            
            Text(task.title)
                .font(.title2)
            
            Toggle("Completed", isOn: $task.completed)
                .padding()
            
            Text("Task ID: \(task.id)")
                .foregroundColor(.gray)
            
            Spacer()
            
        }
        .padding()
        .navigationTitle("Task Details")
    }
}

#Preview {
    DetailView(task: TaskModel(id: 1, title: "Preview Task", completed: false))
}

