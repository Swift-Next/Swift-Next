// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  struct Leaf { var score: Int }
  struct Row { var leaf: Leaf? }
  func scores(_ rows: [Row]) -> [Int] {
      rows.compactMap(\.leaf?.score)
//                    ^ keyword.operator.key-path - invalid
//                     ^ punctuation.accessor.dot - invalid
//                          ^ keyword.operator.optional - keyword.operator.ternary-conditional - invalid
//                           ^ punctuation.accessor.dot - invalid
  }
  let identity: KeyPath<Int, Int> = \.self
//                                  ^ keyword.operator.key-path - invalid
//                                    ^^^^ variable.language - invalid
  let sample = Row(leaf: Leaf(score: 3))
  let seen = sample[keyPath: \.leaf]?.score
//                           ^ keyword.operator.key-path - invalid
//                            ^ punctuation.accessor.dot - invalid
//                                  ^ keyword.operator.optional - keyword.operator.ternary-conditional - invalid
