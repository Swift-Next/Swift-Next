// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  func unpack(_ input: ((Int, Int), Int)) -> Int {
    input.0.1 + input.1
//       ^ punctuation.accessor - meta.number.float - invalid
//         ^ punctuation.accessor - meta.number.float - invalid
//        ^^^ - meta.number.float - invalid
  }

  func choose(_ fallback: Regex<Substring>?) -> Regex<Substring> {
    fallback ?? /puffin/
//           ^^ keyword.operator.nil-coalescing - invalid
//               ^^^^^^ string.regexp - invalid
  }
  infix operator =~: ComparisonPrecedence
  func =~ (s: String, r: Regex<Substring>) -> Bool { s.wholeMatch(of: r) != nil }
  let matches = "bird" =~ /tern/
//                         ^^^^ string.regexp - invalid
  let division = 8 / 2
//                 ^ keyword.operator.arithmetic - string.regexp - invalid
