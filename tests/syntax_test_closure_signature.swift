// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  enum Issue: Error { case negative }
  func operation(_ limit: Int) -> @Sendable (Int) async throws(Issue) -> Int {
      { @Sendable [limit] (value: Int) async throws(Issue) -> Int in
//       ^^^^^^^^ meta.annotation.identifier - invalid
//                ^ punctuation.section.brackets.begin - invalid
//                 ^^^^^ meta.brackets - variable.parameter - invalid
//                      ^ punctuation.section.brackets.end - invalid
//                         ^^^^^ variable.parameter - meta.brackets - invalid
//                                     ^^^^^ keyword.declaration.async - meta.function.parameters - invalid
//                                           ^^^^^^ keyword.declaration.throws - meta.function.parameters - invalid
//                                                         ^^ punctuation.separator.annotation.return-arrow - invalid
//                                                                ^^ keyword.other.closure-signature-in - keyword.control.loop - meta.function.parameters - invalid
          guard value >= 0 else { throw .negative }
//        ^^^^^ keyword.control.conditional.guard - meta.function.parameters - meta.annotation - invalid
//                                ^^^^^ keyword.control.flow.throw - invalid
          return value + limit
//        ^^^^^^ keyword.control.flow.return - meta.function.parameters - invalid
      }
  }

  @resultBuilder enum NumberBuilder {
// ^^^^^^^^^^^^^ meta.annotation.identifier - invalid
//                    ^^^^^^^^^^^^^ entity.name.enum - meta.annotation - invalid
      static func buildBlock(_ xs: Int...) -> Int { xs.reduce(0, +) }
      static func buildEither(first x: Int) -> Int { x }
      static func buildEither(second x: Int) -> Int { x }
  }
  func sum(@NumberBuilder _ items: () -> Int) -> Int { items() }
//          ^^^^^^^^^^^^^ meta.annotation.identifier - invalid
//                          ^^^^^ variable.other.local-parameter-name - meta.annotation - invalid
//                                                     ^^^^^ variable.function - entity.name.function - invalid
  func score(_ test: Bool) -> Int {
      sum {
//    ^^^ variable.function - keyword.declaration - entity.name.function - invalid
          if test { 1 } else { 2 }
//        ^^ keyword.control.conditional.if - invalid
//                      ^^^^ keyword.control.conditional.else - invalid
          3
      }
  }
