// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  enum Platform {
      #if os(macOS)
//     ^^ keyword.control.preprocessor.conditional.if - invalid
      case desktop(Int)
//    ^^^^ keyword.declaration.case - keyword.control.conditional.case - meta.switch - invalid
//         ^^^^^^^ variable.other.constant - variable.function - invalid
      #else
      case other(Int)
//    ^^^^ keyword.declaration.case - keyword.control.conditional.case - meta.switch - invalid
//         ^^^^^ variable.other.constant - variable.function - invalid
      #endif
      case shared
//    ^^^^ keyword.declaration.case - keyword.control.conditional.case - meta.preprocessor - invalid
//         ^^^^^^ variable.other.constant - meta.preprocessor - invalid
      func isShared() -> Bool {
//         ^^^^^^^^ entity.name.function - meta.preprocessor - invalid
          if case .shared = self { return true }
//           ^^^^ keyword.control.conditional.case - keyword.declaration.case - invalid
          return false
      }
  }
