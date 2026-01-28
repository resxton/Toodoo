import Foundation

struct TodoItem: Identifiable {
  let id = UUID()
  let name: String
  var isCompleted: Bool
}
