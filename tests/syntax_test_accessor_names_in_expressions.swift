// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  func combine(get: Int, set: Int) -> Int {
//             ^^^ variable.parameter.external-parameter-name - keyword.declaration.get - invalid
//                       ^^^ variable.parameter.external-parameter-name - keyword.declaration.set - invalid
      let pair = (get, set)
//                ^^^ - keyword.declaration.get - variable.function - entity.name - invalid
//                     ^^^ - keyword.declaration.set - variable.function - entity.name - invalid
      return pair.0 + pair.1
  }
  struct Sample {
      var value: Int {
          get { 1 }
//        ^^^ keyword.declaration.get - variable.function - invalid
          set { _ = newValue }
//        ^^^ keyword.declaration.set - variable.function - invalid
//                  ^^^^^^^^ - entity.name - keyword.declaration - invalid
      }
  }
