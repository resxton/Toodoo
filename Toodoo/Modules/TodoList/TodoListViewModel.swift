import Foundation

class TodoListViewModel: ObservableObject {
  @Published var todos: [TodoItem] = [
    TodoItem(name: "Buy milk", isCompleted: false),
    TodoItem(name: "Walk the dog", isCompleted: true)
  ]
}
