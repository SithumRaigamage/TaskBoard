//
//  TaskViewModal.swift
//  TaskBoard
//
//  Created by Sithum Raigamage on 2025-11-19.
//

import Foundation
import Combine

@MainActor
final class TaskViewModal: ObservableObject {
    
    private let taskService: taskProtocol
    
    @Published var tasks: [TaskModel] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String? = nil
    
    @Published var selectedFilter: TaskFilter = .all {
        didSet { filterTodos() }
    }
    @Published var filteredTasks: [TaskModel] = []
    
    @Published var searchText = "" {
        didSet { filterTodos() }
    }
    
    init(taskService: taskProtocol = TaskAPIService()) {
        self.taskService = taskService
        Task{
            await loadTasks()
        }
        
    }
    
    func loadTasks() async {
        isLoading = true
        errorMessage = nil
        do {
            
            let data = try await taskService.fetchTasks()
            self.tasks = data
            self.filteredTasks = data
            //print("tasks: \(data)")
            
        } catch {
            print("❌ Error: \(error.localizedDescription)")
            errorMessage = "tasks could not be loaded"
        }
        isLoading = false
    }
    
    func filterTodos() {
        var result = tasks   // <- start from the full tasks array

        // Apply filter dropdown
        switch selectedFilter {
        case .completed:
            result = result.filter { $0.completed }
        case .pending:
            result = result.filter { !$0.completed }
        case .all:
            break
        }

        // Apply search filter
        if !searchText.isEmpty {
            result = result.filter {
                $0.title.lowercased().contains(searchText.lowercased())
            }
        }

        filteredTasks = result
    }

}
