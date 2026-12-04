// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  protocol Left {}
  protocol Right {}
  typealias Combined = any Left & Right
//                              ^ keyword.operator.protocol-composition-type - invalid
  typealias Across =
    any Left & Right
//  ^^^ storage.modifier.existential - invalid
//           ^ keyword.operator.protocol-composition-type - invalid
  typealias Handler =
    (@Sendable (Int) -> Int)?
//                   ^^ punctuation.separator.annotation.return-arrow - invalid
//                          ^ keyword.operator.optional - invalid

  protocol Proto {}
  struct A: Proto {}
  typealias F = (@Sendable (any Proto) -> (any Proto)?)?
//                ^^^^^^^^ meta.annotation.identifier - invalid
//                          ^^^ storage.modifier.existential - invalid
//                                                   ^ keyword.operator.optional - invalid
//                                                     ^ keyword.operator.optional - invalid
