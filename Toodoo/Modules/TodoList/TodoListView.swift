import SwiftUI

// MARK: - TodoListView

struct TodoListView: View {
  @StateObject var viewModel: TodoListViewModel

  var body: some View {
    VStack {
      Text("Todo List")
        .font(.largeTitle)
        .padding()

      List {
        ForEach($viewModel.todos) { $todo in
          TodoRowView(todo: $todo)
        }
      }
    }
  }
}

// MARK: - TodoRowView

struct TodoRowView: View {
  @Binding var todo: TodoItem

  var body: some View {
    HStack {
      Text(todo.name)
      Spacer()
      Image(systemName: todo.isCompleted ? "checkmark" : "xmark")
        .foregroundColor(todo.isCompleted ? .green : .red)
        .onTapGesture {
          todo.isCompleted.toggle() // можно менять состояние прямо из Binding
        }
    }
    .padding(.vertical, 4)
  }
}
