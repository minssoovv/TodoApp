//
//  TodoAppApp.swift
//  TodoApp
//
//  Created by 김민수 on 12/18/26.
//

import SwiftUI
import SwiftData

@main
struct TodoAppApp: App {
    var body: some Scene {
        WindowGroup {
            TodoListView()
        }
        .modelContainer(for: TodoItem.self)
    }
}
