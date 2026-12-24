//
//  TodoRowView.swift
//  TodoApp
//
//  Created by 김민수 on 12/19/26.
//

import SwiftUI

struct TodoRowView: View {
    
    let todo: TodoItem
    var onToggle: () -> Void = {}
    
    var body: some View {
        HStack {
            Button(action: onToggle) {
                Image(systemName: todo.isCompleted ? "checkmark.circle.fill" : "circle")
                    .foregroundStyle(todo.isCompleted ? .green: .secondary)
            }
            .buttonStyle(.plain)
            
            Text(todo.title)
                .strikethrough(todo.isCompleted)
                .foregroundStyle(todo.isCompleted ? .secondary: .primary)
        }
    }
}

#Preview {
    TodoRowView(todo: TodoItem(title: "우유 사기"))
}

#Preview("완료된 항목") {
    var item = TodoItem(title: "운동 하기")
    item.isCompleted = true
    return TodoRowView(todo: item)
}
