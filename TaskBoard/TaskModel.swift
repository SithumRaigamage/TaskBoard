//
//  TaskModel.swift
//  TaskBoard
//
//  Created by Sithum Raigamage on 2025-11-19.
//

import Foundation
import Combine

struct TaskModel: Codable, Identifiable {
    let id: Int
    let title: String
    var completed: Bool
}
