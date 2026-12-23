//
//  TodoEditView.swift
//  TodoApp
//
//  Created by 김민수 on 12/19/26.
//
import SwiftUI

struct TodoEditView: View {
    
    var onSave: (String) -> Void
    @State private var title = ""
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationStack {
            Form {
                TextField("할 일을 입력하세요.", text: $title)
            }
            .navigationTitle(Text("새 할 일"))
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
