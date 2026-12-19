//
//  TodoItem.swift
//  TodoApp
//
//  Created by 김민수 on 12/19/26.
//

import Foundation

struct TodoItem: Identifiable {
    var id: UUID
    var title: String
    var isCompleted: Bool
    var createdAt: Date
    
    init(title: String) {
        self.id = UUID()
        self.title = title
        self.isCompleted = false
        self.createdAt = Date()
    }
}
