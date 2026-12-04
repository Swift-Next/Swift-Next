// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  func kept(_ input: Int) -> Int { input }
  func raise(_ value: inout Int) { value += 1 }
//                    ^^^^^ storage.modifier.inout - keyword.operator - invalid
  func mask(_ left: Int, _ right: Int) -> Int {
      var result = kept(left&right)
//                 ^^^^ variable.function - invalid
//                          ^ keyword.operator.bitwise - keyword.operator.inout - invalid
      raise(&result)
//          ^ keyword.operator.inout - keyword.operator.bitwise - invalid
      return result | (left & right)
//                  ^ keyword.operator.bitwise - keyword.operator.inout - invalid
//                          ^ keyword.operator.bitwise - keyword.operator.inout - invalid
  }

  let bump: (inout Int) -> Void = { raise(&$0) }
//                                        ^ keyword.operator.inout - keyword.operator.bitwise - invalid
//                                         ^^ variable.parameter.implicit-parameter-name - invalid
