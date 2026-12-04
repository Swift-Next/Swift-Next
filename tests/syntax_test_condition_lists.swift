// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  enum Event { case point(x: Int, y: Int); case idle }
  func find(_ candidate: Event?, _ values: [Int]) -> Int {
      guard let candidate, case let .point(x: x, y: _) = candidate,
//              ^^^^^^^^^ variable.other.constant - variable.parameter - invalid
//                         ^^^^ keyword.control.conditional.case - invalid
//                              ^^^ keyword.declaration.let - invalid
//                                   ^^^^^ - entity.name.function - invalid
//                                         ^ variable.other.member - variable.parameter - invalid
//                                            ^ variable.other.constant - variable.parameter - invalid
//                                                  ^ variable.language.wildcard-expression - invalid
//                                                                ^ punctuation.separator.continuation - invalid
            let first = values.first, x < first else { return -1 }
//              ^^^^^ variable.other.constant - invalid
//                                      ^ keyword.operator.comparison - meta.generic - invalid
//                                              ^^^^ keyword.control.conditional.else - invalid
//                                                     ^^^^^^ keyword.control.flow.return - invalid
      switch x {
      case 0..<first: return x
//          ^^^ keyword.operator.range - string.regexp - invalid
//                  ^ punctuation.separator - invalid
//                    ^^^^^^ keyword.control.flow.return - invalid
      case first...: return first
//              ^^^ keyword.operator.range - invalid
//                 ^ punctuation.separator - invalid
      default: return 0
      }
  }

  func mixed(_ start: Int?, _ last: Int?) -> Int {
      if var n = start, let last, n < last { n += 1; return n }
//       ^^^ keyword.declaration.var - invalid
//           ^ variable.other - variable.other.constant - variable.parameter - invalid
//                    ^ punctuation.separator.continuation - invalid
//                          ^^^^ variable.other.constant - variable.parameter - invalid
//                                  ^ keyword.operator.comparison - meta.generic - invalid
//                                             ^^ keyword.operator.arithmetic - invalid
//                                                   ^^^^^^ keyword.control.flow.return - invalid
      return 0
  }
