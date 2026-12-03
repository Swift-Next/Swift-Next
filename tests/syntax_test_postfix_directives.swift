// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  struct Reader {
      func shiftedByRecordedAmount(_ amount: Int) -> Self { self }
      var result: Int { 1 }
  }
  func run(_ value: Reader) -> Int {
      value
      #if os(macOS)
//     ^^ keyword.control.preprocessor.conditional.if - invalid
          .shiftedByRecordedAmount(1)
//        ^ punctuation.accessor.dot - invalid
//         ^^^^^^^^^^^^^^^^^^^^^^^ variable.function - entity.name.function - invalid
      #else
//     ^^^^ keyword.control.preprocessor.conditional.else - invalid
          .shiftedByRecordedAmount(2)
//         ^^^^^^^^^^^^^^^^^^^^^^^ variable.function - entity.name.function - invalid
      #endif
//     ^^^^^ keyword.control.preprocessor.conditional.end - invalid
          .result
//        ^ punctuation.accessor.dot - meta.preprocessor - meta.function.parameters - invalid
//         ^^^^^^ - meta.preprocessor - variable.function - entity.name.function - invalid
  }
