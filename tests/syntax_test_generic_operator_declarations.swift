// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  struct Delta<T: Equatable>: Equatable {
      let value: T
      static func == (lhs: Delta<T>, rhs: Delta<T>) -> Bool { lhs.value == rhs.value }
//                ^^ entity.name.function - keyword.operator.comparison - invalid
  }
  infix operator <~>: ComparisonPrecedence
//               ^^^ entity.name.operator - invalid
  func <~> <T: Equatable>(lhs: T, rhs: T) -> Bool { lhs == rhs }
//     ^^^ entity.name.function - invalid
//         ^ punctuation.definition.generic.begin - keyword.operator.comparison - invalid
//          ^ meta.generic variable.parameter.type - invalid
//                      ^ punctuation.definition.generic.end - keyword.operator.comparison - invalid
  let match = 3 <~> 3
//              ^^^ variable.function.custom-operator - entity.name - meta.generic - invalid
