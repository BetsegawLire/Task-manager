//
//  TaskStore.swift
//  SwiftLearner
//
//  Created by MacBook Pro on 04/10/2025.
//

import Foundation
import Combine

final class TaskStore: ObservableObject {
    @Published var tasks: [Task] = [] {
        didSet { save() }
    }

    private let fileName = "tasks.json"
    private var fileURL: URL {
        let fm = FileManager.default
        let docs = fm.urls(for: .documentDirectory, in: .userDomainMask)[0]
        return docs.appendingPathComponent(fileName)
    }

    init() {
        load()
    }

    // MARK: - CRUD
    func add(_ task: Task) {
        tasks.insert(task, at: 0)
    }

    func update(_ task: Task) {
        if let idx = tasks.firstIndex(where: { $0.id == task.id }) {
            tasks[idx] = task
        }
    }

    func toggleComplete(_ task: Task) {
        if let idx = tasks.firstIndex(where: { $0.id == task.id }) {
            tasks[idx].isCompleted.toggle()
        }
    }

    func delete(at offsets: IndexSet) {
        tasks.remove(atOffsets: offsets)
    }

    func delete(task: Task) {
        tasks.removeAll { $0.id == task.id }
    }

    // MARK: - Persistence (JSON)
    private func save() {
        DispatchQueue.global(qos: .background).async {
            do {
                let data = try JSONEncoder().encode(self.tasks)
                try data.write(to: self.fileURL, options: [.atomic])
            } catch {
                print("Save error:", error)
            }
        }
    }

    private func load() {
        DispatchQueue.global(qos: .background).async {
            do {
                let data = try Data(contentsOf: self.fileURL)
                let decoded = try JSONDecoder().decode([Task].self, from: data)
                DispatchQueue.main.async {
                    self.tasks = decoded
                }
            } catch {
                // No file yet or decode error: start with sample tasks
                DispatchQueue.main.async {
                    self.tasks = [
                        Task(title: "Welcome to SwiftLearner", notes: "Tap + to add a task", isCompleted: false),
                        Task(title: "Learn SwiftUI basics", notes: "State, bindings, views", isCompleted: false)
                    ]
                }
            }
        }
    }
}

