//
//  TodoListView.swift
//  TodoApp
//
//  Created by 김민수 on 12/19/26.
//

import SwiftUI

struct TodoListView: View {
    
    @State private var viewModel = TodoViewModel()
    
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
                    List(viewModel.todos) { todo in
                        TodoRowView(todo: todo)
                    }
                }
            }
            .navigationTitle(Text("할 일"))
        }
    }
}

#Preview {
    TodoListView()
}
