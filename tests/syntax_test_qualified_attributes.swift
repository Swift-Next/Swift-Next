// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  enum Options {
      @propertyWrapper struct Limited {
          var wrappedValue: Int
          init(wrappedValue: Int, cap: Int) { self.wrappedValue = min(wrappedValue, cap) }
      }
  }
  struct Readings {
      @Options.Limited(cap: 10) var level = 12
//    ^ punctuation.definition.annotation - invalid
//     ^^^^^^^ - variable.function.annotation - entity.name - invalid
//            ^ punctuation.accessor.dot - invalid
//             ^^^^^^^ meta.annotation.identifier variable.function.annotation - entity.name - invalid
//                     ^^^ meta.annotation.parameters variable.parameter - invalid
//                          ^^ meta.annotation.parameters constant.numeric - invalid
//                              ^^^ keyword.declaration.var - meta.annotation - invalid
//                                  ^^^^^ variable.other - meta.annotation - invalid
      func read() -> Int { level }
  }
