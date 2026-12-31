//
//  TodoAppTests.swift
//  TodoAppTests
//
//  Created by 김민수 on 12/31/26.
//

import Testing
import SwiftData
@testable import TodoApp

struct TodoAppTests {

    @MainActor @Test func 할일을_추가하면_목록에_생긴다() throws {
        // 1.준비: 메모리 전용 창고와 직원, ViewModel 만들기
        let container = try ModelContainer(
            for: TodoItem.self,
            configurations: ModelConfiguration(isStoredInMemoryOnly: true)
        )
        let viewModel = TodoViewModel(modelContext: container.mainContext)
        
        // 2.실행: 할 일 추가
        viewModel.addTodo(title: "우유 사기")
        
        // 3.결과가 기대대로인지 확인
        #expect(viewModel.todos.count == 1)
        #expect(viewModel.todos.first?.title == "우유 사기")
    }

}
