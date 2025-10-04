//
//  Task.swift
//  SwiftLearner
//
//  Created by MacBook Pro on 04/10/2025.
//

import Foundation

struct Task: Identifiable, Codable, Equatable {
    var id: UUID = UUID()
    var title: String
    var notes: String?
    var isCompleted: Bool = false
    var dueDate: Date?
    var priority: Int = 0
}
