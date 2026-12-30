//
//  TodoListView.swift
//  TodoApp
//
//  Created by 김민수 on 12/19/26.
//

import SwiftUI
import SwiftData

struct TodoListView: View {
    
    @State private var viewModel: TodoViewModel
    @State private var showingAddSheet = false
    @State private var editingTodo: TodoItem?
    
    init(modelContext: ModelContext) {
        _viewModel = State(initialValue: TodoViewModel(modelContext: modelContext))
    }
    
    var body: some View {
        NavigationStack {
            Group {
                if viewModel.todos.isEmpty {
                    ContentUnavailableView(
                        "할 일이 없습니다",
                        systemImage: "checklist",
                        description: Text("첫 할 일을 추가해보세요.")
                    )
                } else {
                    List {
                        ForEach(viewModel.todos) { todo in
                            TodoRowView(todo: todo) {
                                viewModel.toggleCompleted(todo)
                            }
                            .contentShape(Rectangle())
                            .onTapGesture {
                                editingTodo = todo
                            }
                        }
                        .onDelete { offsets in
                            viewModel.deleteTodo(at: offsets)
                        }
                    }
                }
            }
            .navigationTitle(Text("할 일"))
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showingAddSheet = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingAddSheet) {
                TodoEditView { title in
                    viewModel.addTodo(title: title)
                }
            }
            .sheet(item: $editingTodo) { todo in
                TodoEditView(navigationTitle: "할 일 수정", initialTitle: todo.title) { title in
                    viewModel.updateTodo(todo, title: title)
                }
            }
        }
    }
}

#Preview {
    let container = try! ModelContainer(
        for: TodoItem.self,
        configurations: ModelConfiguration(isStoredInMemoryOnly: true)
    )
    TodoListView(modelContext: container.mainContext)
}
