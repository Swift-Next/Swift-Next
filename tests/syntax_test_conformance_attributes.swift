// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  protocol Reading { func read() -> Int }
  @MainActor final class Display: @MainActor Reading {
// ^^^^^^^^^ meta.annotation.identifier support.function.annotation - invalid
//                       ^^^^^^^ entity.name.class - meta.annotation - invalid
//                                 ^^^^^^^^^ meta.annotation.identifier support.function.annotation - invalid
//                                           ^^^^^^^ support - entity.name - meta.annotation - invalid
      func read() -> Int { 1 }
//         ^^^^ meta.class entity.name.function - meta.annotation - invalid
  }
  final class Snapshot: @unchecked Sendable {
//                       ^^^^^^^^^ meta.annotation.identifier support.function.annotation - invalid
//                                 ^^^^^^^^ support.type.protocol.standard-library - meta.annotation - invalid
      init(value: Int) { self.value = value }
//    ^^^^ meta.class keyword.declaration.init - meta.annotation - invalid
      let value: Int
  }
