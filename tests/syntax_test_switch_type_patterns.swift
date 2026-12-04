// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  func kind(_ item: Any) -> Int {
      switch item {
      case is String, is Substring: return 1
//    ^^^^ meta.switch keyword.control.conditional.case - keyword.declaration.case - invalid
//         ^^ meta.switch keyword.operator.word.type-casting.is - invalid
//            ^^^^^^ meta.switch support.type.struct.standard-library - invalid
//                    ^^ meta.switch keyword.operator.word.type-casting.is - invalid
//                       ^^^^^^^^^ meta.switch support.type.struct.standard-library - invalid
      case let value as Int where value > 0: return value
//             ^^^^^ meta.switch variable.other.constant - variable.parameter - invalid
//                   ^^ meta.switch keyword.operator.word.type-casting.as - invalid
//                          ^^^^^ meta.switch keyword.control.conditional.where - invalid
//                                      ^ meta.switch keyword.operator.comparison - meta.generic - invalid
      default: return 0
//    ^^^^^^^ meta.switch keyword.control.conditional.default - invalid
      }
  }
