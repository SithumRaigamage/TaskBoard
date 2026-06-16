//
//  TaskAPIService.swift
//  TaskBoard
//
//  Created by Sithum Raigamage on 2025-11-19.
//

import Foundation

protocol taskProtocol {
    func fetchTasks() async throws -> [TaskModel]
}


class TaskAPIService: taskProtocol {
    
   func fetchTasks() async throws -> [TaskModel] {
        
        guard let url = URL(string: "https://jsonplaceholder.typicode.com/todos") else {
           throw URLError(.badServerResponse)
       }
       
       let (data, response) = try await URLSession.shared.data(from: url)
       
       let httpResponse = response as! HTTPURLResponse
       
       guard (200..<300).contains(httpResponse.statusCode) else {
           throw URLError(.badServerResponse)
       }
       
       let task = try JSONDecoder().decode([TaskModel].self, from: data)
       
       //print("tasks: \(task)")
       
       return task
    }
}
