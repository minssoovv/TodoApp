//
//  TodoEditView.swift
//  TodoApp
//
//  Created by 김민수 on 12/19/26.
//
import SwiftUI

struct TodoEditView: View {
    
    let navigationTitle: String
    var onSave: (String) -> Void
    @State private var title: String
    @Environment(\.dismiss) private var dismiss
    
    init(
        navigationTitle: String = "새 할 일",
        initialTitle: String = "",
        onSave: @escaping (String) -> Void
    ) {
        self.navigationTitle = navigationTitle
        self.onSave = onSave
        _title = State(initialValue: initialTitle)
    }
    
    var body: some View {
        NavigationStack {
            Form {
                TextField("할 일을 입력하세요.", text: $title)
            }
            .navigationTitle(Text(navigationTitle))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("취소") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("저장") {
                        onSave(title)
                        dismiss()
                    }
                    .disabled(title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
            }
        }
    }
}

#Preview {
    TodoEditView { title in
        print("저장됨", title)
    }
}

#Preview("수정") {
    TodoEditView(navigationTitle: "할 일 수정", initialTitle: "우유 사기") { title in
        print("수정됨", title)
    }
}
