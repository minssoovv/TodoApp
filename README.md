# TodoApp

SwiftUI로 만든 할 일 관리 앱입니다.
MVVM 구조와 최신 `@Observable`을 사용했습니다.

## 스크린샷

| 빈 화면 | 목록 | 추가 | 수정 |
|---|---|---|---|
| <img src="screenshots/empty.png" width="180"> | <img src="screenshots/list.png" width="180"> | <img src="screenshots/add.png" width="180"> | <img src="screenshots/edit.png" width="180"> |

## 주요 기능

- 할 일 추가
- 완료 체크 (취소선과 아이콘 변경)
- 제목 수정
- 스와이프로 삭제
- 목록이 비었을 때 안내 화면
- 앱을 껐다 켜도 데이터 유지

## 기술 스택

- Swift, SwiftUI
- MVVM 아키텍처
- `@Observable`, `@State`, `NavigationStack`
- 최소 지원 버전: iOS 17.6
- SwiftData (로컬 영구 저장)
- Swift Testing (단위 테스트)

## 폴더 구조

    TodoApp/
     ├─ Model/       TodoItem
     ├─ ViewModel/   TodoViewModel
     └─ Views/       TodoListView, TodoRowView, TodoEditView

## 설계 포인트

- `TodoEditView`를 추가와 수정에 **재사용**했습니다. 화면 제목, 초기 입력값, 저장 동작을 바깥에서 주입합니다.
- 데이터 변경 로직은 모두 `TodoViewModel`에 모아 View는 화면만 담당합니다.
- `ModelContext`는 `TodoViewModel`만 가지고 있고, View는 데이터 저장 방식을 모릅니다. App에서 만든 컨테이너를 `init`으로 주입합니다(의존성 주입).

## 앞으로 할 일

- [O] SwiftData로 영구 저장
- [O] 단위 테스트 추가
