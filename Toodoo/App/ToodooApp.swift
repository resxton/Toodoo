import SwiftUI

@main
struct ToodooApp: App {
  var body: some Scene {
    WindowGroup {
      TodoListView(viewModel: TodoListViewModel())
    }
  }
}
