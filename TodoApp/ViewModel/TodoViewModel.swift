//
//  TodoViewModel.swift
//  TodoApp
//
//  Created by 김민수 on 12/19/26.
//

import Foundation
import Observation
import SwiftUI

@Observable
class TodoViewModel {
    var todos: [TodoItem] = []
    
    func addTodo(title: String) {
        let trimmed = title.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        todos.append(TodoItem(title: trimmed))
    }
    
    func toggleCompleted(_ todo: TodoItem) {
        guard let index = todos.firstIndex(where: { $0.id == todo.id }) else { return }
        todos[index].isCompleted.toggle()
    }
    
    func deleteTodo(at offsets: IndexSet) {
        todos.remove(atOffsets: offsets)
    }
    
    func updateTodo(_ todo: TodoItem, title: String) {
        let trimmed = title.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        guard let index = todos.firstIndex(where: { $0.id == todo.id }) else { return }
        todos[index].title = trimmed
    }
}
