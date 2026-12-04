// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  func describe(_ n: Int) -> String {
      switch "id-\(n)" {
//    ^^^^^^ keyword.control.conditional.switch - invalid
//            ^^^ string.quoted.double - invalid
//                 ^ meta.interpolation - string.quoted - invalid
      case "id-1": return "one"
//    ^^^^ meta.switch keyword.control.conditional.case - invalid
      default: return "other"
//    ^^^^^^^ meta.switch keyword.control.conditional.default - invalid
      }
  }
  func number(_ n: Int) -> Int {
      switch [n, 2].count {
//           ^ punctuation.section.brackets.begin - invalid
//                ^ punctuation.section.brackets.end - invalid
//                 ^ punctuation.accessor.dot - invalid
      case 2: return n
//    ^^^^ meta.switch keyword.control.conditional.case - invalid
      default: return 0
//    ^^^^^^^ meta.switch keyword.control.conditional.default - invalid
      }
  }
