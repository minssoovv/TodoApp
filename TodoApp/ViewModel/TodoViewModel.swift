//
//  TodoViewModel.swift
//  TodoApp
//
//  Created by 김민수 on 12/19/26.
//

import Foundation
import Observation
import SwiftData

@Observable
class TodoViewModel {
    var todos: [TodoItem] = []
    private let modelContext: ModelContext
    
    init(modelContext: ModelContext) {
        self.modelContext = modelContext
        fetchTodos()
    }
    
    func fetchTodos() {
        let descriptor = FetchDescriptor<TodoItem>(sortBy: [SortDescriptor(\.createdAt)])
        todos = (try? modelContext.fetch(descriptor)) ?? []
    }
    
    func addTodo(title: String) {
        let trimmed = title.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        modelContext.insert(TodoItem(title: trimmed))
        saveAndRefresh()
    }
    
    func toggleCompleted(_ todo: TodoItem) {
        todo.isCompleted.toggle()
        saveAndRefresh()
    }
    
    func deleteTodo(at offsets: IndexSet) {
        for index in offsets {
            modelContext.delete(todos[index])
        }
        saveAndRefresh()
    }
    
    func updateTodo(_ todo: TodoItem, title: String) {
        let trimmed = title.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        todo.title = trimmed
        saveAndRefresh()
    }
    
    private func saveAndRefresh() {
        try? modelContext.save()
        fetchTodos()
    }
}
