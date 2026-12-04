// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  func ~= (_ pattern: Regex<Substring>, _ text: String) -> Bool {
    text.wholeMatch(of: pattern) != nil
  }

  func matches(_ text: String) -> Bool {
    if case /abc/ = text {}
//           ^^^ string.regexp - invalid
//                ^ - string.regexp - invalid
    guard case /def/ = text else { return false }
//              ^^^ string.regexp - invalid
//                          ^^^^ keyword.control - string.regexp - invalid
    while case /ghi/ = text { break }
//              ^^^ string.regexp - invalid
//                            ^^^^^ keyword.control.flow.break - string.regexp - invalid
    switch text {
    case /jkl/: return true
//        ^^^ string.regexp - invalid
//              ^^^^^^ keyword.control.flow.return - string.regexp - invalid
    default: return false
    }
  }
  let quotient = 12 / 3
//                  ^ keyword.operator.arithmetic - string.regexp - invalid
