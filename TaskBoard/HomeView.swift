//
//  HomeView.swift
//  TaskBoard
//
//  Created by Sithum Raigamage on 2025-11-19.
//

import SwiftUI

struct HomeView: View {
    
    @StateObject private var viewModel = TaskViewModal()
    
    
    var body: some View {
        NavigationView() {
            
            VStack {
                TextField("Search Task ...",text: $viewModel.searchText)
                    .padding()
                    .background(Color(.systemGray))
                    .cornerRadius(10)
                    .padding(.horizontal)
                
                
                if viewModel.isLoading {
                    ProgressView("Loading ...")
                } else if let error = viewModel.errorMessage {
                    Text(error)
                        .foregroundColor(.red)
                } else {
                    List(viewModel.filteredTasks) { task in
                        NavigationLink(destination: DetailView(task :task)) {
                            HStack {
                                Circle()
                                    .fill(task.completed ? .green : .red)
                                    .frame(width: 12, height: 12)

                                Text(task.title)
                                    
                            }
                            
                        }
                    }
                }
            }
        }
        .navigationTitle("TaskBoard")
    }
}

#Preview {
    HomeView()
}
