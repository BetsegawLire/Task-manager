//
//  addTaskView.swift
//  SwiftLearner
//
//  Created by MacBook Pro on 04/10/2025.
//

import SwiftUI

struct AddTaskView: View {
    @EnvironmentObject var store: TaskStore
    @Environment(\.dismiss) private var dismiss

    @State private var title: String = ""
    @State private var notes: String = ""
    @State private var dueDate: Date? = nil
    @State private var hasDue = false
    @State private var priority = 1

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Task")) {
                    TextField("Title", text: $title)
                    TextField("Notes (optional)", text: $notes)
                }

                Section {
                    Toggle("Add due date", isOn: $hasDue.animation())
                    if hasDue {
                        DatePicker("Due", selection: Binding(get: {
                            dueDate ?? Date()
                        }, set: { new in
                            dueDate = new
                        }), displayedComponents: .date)
                    }
                }

                Section(header: Text("Priority")) {
                    Picker("Priority", selection: $priority) {
                        Text("Low").tag(0)
                        Text("Medium").tag(1)
                        Text("High").tag(2)
                    }
                    .pickerStyle(SegmentedPickerStyle())
                }
            }
            .navigationTitle("New Task")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        let newTask = Task(title: title, notes: notes.isEmpty ? nil : notes, isCompleted: false, dueDate: hasDue ? dueDate : nil, priority: priority)
                        store.add(newTask)
                        dismiss()
                    }
                    .disabled(title.trimmingCharacters(in: .whitespaces).isEmpty)
                }
            }
        }
    }
}
