//
//  TaskFilter.swift
//  TaskBoard
//
//  Created by Sithum Raigamage on 2025-11-19.
//

import Foundation

enum TaskFilter: String, CaseIterable, Identifiable {
    case all = "All"
    case completed = "Completed"
    case pending = "Pending"

    var id: String { rawValue }
}
