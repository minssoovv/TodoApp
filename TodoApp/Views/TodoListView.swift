//
//  TodoListView.swift
//  TodoApp
//
//  Created by 김민수 on 12/19/26.
//

import SwiftUI

struct TodoListView: View {
    
    @State private var viewModel = TodoViewModel()
    @State private var showingAddSheet = false
    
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
        }
    }
}

#Preview {
    TodoListView()
}
