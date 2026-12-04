// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  struct Feed {
      var next: (() -> Int)?
  }
  func read(_ callbacks: [(() -> Int)?]?, _ feed: Feed?) -> Int {
      let first = callbacks?[0]?()
//                ^^^^^^^^^ - variable.function - entity.name.function - invalid
//                         ^ keyword.operator.optional - keyword.operator.ternary-conditional - invalid
//                          ^ punctuation.section.brackets.begin - invalid
//                           ^ constant.numeric - invalid
//                            ^ punctuation.section.brackets.end - invalid
//                             ^ keyword.operator.optional - keyword.operator.ternary-conditional - invalid
      return first ?? feed?.next?() ?? 0
//                 ^^ keyword.operator.nil-coalescing - invalid
//                        ^ keyword.operator.optional - keyword.operator.ternary-conditional - invalid
//                              ^ keyword.operator.optional - keyword.operator.ternary-conditional - invalid
  }
