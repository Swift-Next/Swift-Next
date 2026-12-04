// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  func read(_ items: [(key: String, value: Int)]) -> Int {
      var sum = 0
      for (key: _, value: number) in items { sum += number }
//    ^^^ keyword.control.loop.for - invalid
//         ^^^ variable.other.member - variable.parameter - invalid
//            ^ punctuation.separator.annotation - invalid
//              ^ variable.language.wildcard-expression - invalid
//                 ^^^^^ variable.other.member - variable.parameter - invalid
//                        ^^^^^^ variable.other.constant - variable.parameter - invalid
//                                ^^ keyword.control.loop.in - invalid
      return sum
  }
