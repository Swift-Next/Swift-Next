// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  func combine(get: Int, set: Int) -> Int {
//             ^^^ variable.parameter.external-parameter-name - keyword.declaration.get - invalid
//                       ^^^ variable.parameter.external-parameter-name - keyword.declaration.set - invalid
      let pair = (get, set)
//                ^^^ - keyword.declaration.get - variable.function - entity.name - invalid
//                     ^^^ - keyword.declaration.set - variable.function - entity.name - invalid
      return pair.0 + pair.1
  }

  func echo(get: Int) -> Int { get }
//                             ^^^ - keyword.declaration.get - entity.name - invalid

  struct Sample {
      private var backingValue = 0
      var value: Int {
          get { backingValue }
          set(next) { backingValue = next }
//        ^^^ keyword.declaration.set - variable.function - invalid
//                                   ^^^^ - entity.name - keyword.declaration - invalid
      }
  }
