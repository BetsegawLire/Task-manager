//
//  ContentView.swift
//  SwiftLearner
//
//  Created by MacBook Pro on 04/10/2025.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var store: TaskStore
    @State private var showingAdd = false
    @State private var searchText = ""

    // filtered tasks based on search
    var filteredTasks: [Task] {
        guard !searchText.isEmpty else { return store.tasks }
        return store.tasks.filter {
            $0.title.localizedCaseInsensitiveContains(searchText) ||
            ($0.notes?.localizedCaseInsensitiveContains(searchText) ?? false)
        }
    }

    var body: some View {
        NavigationView {
            List {
                ForEach(filteredTasks) { task in
                    TaskRowView(task: task)
                        .environmentObject(store)
                        .listRowBackground(Color.clear)
                        .animation(.spring(), value: store.tasks) // animate changes
                }
                .onDelete(perform: store.delete)
            }
            .listStyle(PlainListStyle())
            .navigationTitle("Tasks")
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    EditButton()
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { showingAdd = true }) {
                        Image(systemName: "plus")
                    }
                }
            }
            .searchable(text: $searchText, placement: .navigationBarDrawer(displayMode: .always))
            .sheet(isPresented: $showingAdd) {
                AddTaskView()
                    .environmentObject(store)
            }
        }
    }
}

struct TaskRowView: View {
    @EnvironmentObject var store: TaskStore
    var task: Task

    var body: some View {
        HStack {
            Button {
                withAnimation { store.toggleComplete(task) }
            } label: {
                Image(systemName: task.isCompleted ? "checkmark.circle.fill" : "circle")
                    .foregroundColor(task.isCompleted ? .green : .secondary)
                    .imageScale(.large)
            }
            .buttonStyle(BorderlessButtonStyle())

            VStack(alignment: .leading, spacing: 4) {
                Text(task.title)
                    .strikethrough(task.isCompleted)
                    .foregroundColor(.black)
                    .font(.body)
                if let notes = task.notes {
                    Text(notes)
                        .font(.caption)
                        .foregroundColor(.gray)
                }
            }

            Spacer()

            if let due = task.dueDate {
                Text(due, style: .date)
                    .font(.caption2)
                    .foregroundColor(.gray)
            }
        }
        .padding(.vertical, 6)
        .swipeActions(edge: .leading, allowsFullSwipe: false) {
            Button {
                withAnimation { store.toggleComplete(task) }
            } label: {
                Label(task.isCompleted ? "Undo" : "Done", systemImage: task.isCompleted ? "arrow.uturn.left" : "checkmark")
            }
            .tint(.green)
        }
        .swipeActions(edge: .trailing) {
            Button(role: .destructive) {
                store.delete(task: task)
            } label: {
                Label("Delete", systemImage: "trash")
            }
        }
    }
}

