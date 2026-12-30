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
    let container: ModelContainer
    
    init() {
        do {
            container = try ModelContainer(for: TodoItem.self)
        } catch {
            fatalError("ModelContainer 생성 실패: \(error)")
        }
    }

    var body: some Scene {
        WindowGroup {
            TodoListView(modelContext: container.mainContext)
        }
        .modelContainer(container)
    }
}
