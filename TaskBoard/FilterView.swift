//
//  FilterView.swift
//  TaskBoard
//
//  Created by Sithum Raigamage on 2025-11-19.
//

import SwiftUI

struct FilterView: View {
    @ObservedObject var viewModel: TaskViewModal

    var body: some View {
        VStack {
            
            // MARK: Dropdown Picker
            Picker("Filter Tasks", selection: $viewModel.selectedFilter) {
                ForEach(TaskFilter.allCases) { filter in
                    Text(filter.rawValue).tag(filter)
                }
            }

            // MARK: Filtered Task List
            List(viewModel.filteredTasks) { task in
                HStack {
                    Circle()
                        .fill(task.completed ? Color.green : Color.red)
                        .frame(width: 12, height: 12)
                    Text(task.title)
                }
            }
        }
        .navigationTitle("Filter Tasks")
    }
}

#Preview {
    FilterView(viewModel: TaskViewModal())
}



#Preview {
    FilterView(viewModel: TaskViewModal())
}

