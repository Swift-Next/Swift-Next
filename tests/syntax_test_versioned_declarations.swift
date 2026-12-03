// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  import struct Foundation::Date
//       ^^^^^^ meta.import keyword.declaration.struct - invalid
//              ^^^^^^^^^^ meta.import support.module - invalid
//                        ^^ meta.import punctuation.accessor.module - invalid
//                          ^^^^ meta.import support - support.module - entity.name - invalid
  @diagnose(DeprecatedDeclaration, as: warning)
//                                 ^^ meta.annotation.parameters variable.parameter - keyword.operator.word - invalid
//                                     ^^^^^^^ meta.annotation.parameters constant.language.attribute-option - invalid
  enum Severity {
//     ^^^^^^^^ entity.name.enum - meta.annotation - invalid
      @diagnose(DeprecatedDeclaration, as: error)
//                                         ^^^^^ meta.annotation.parameters constant.language.attribute-option - invalid
      case high
//         ^^^^ variable.other.constant - meta.annotation - invalid
  }
  let sinceEpoch = Date(timeIntervalSince1970: 0)
//    ^^^^^^^^^^ variable.other.constant - meta.import - invalid

  func largest(_ first: Int, _ other: Int) -> Int {
      let operation: (Int, Int) -> Int = Swift::max
//                                       ^^^^^ support.module - invalid
//                                            ^^ punctuation.accessor.module - invalid
//                                              ^^^ support.function - entity.name.function - invalid, variable.function - entity.name.function - invalid
      return operation(first, other)
//           ^^^^^^^^^ variable.function - invalid
  }
  typealias Results<T> = Swift::Result<T, any Swift::Error>
//                            ^^ punctuation.accessor.module - invalid
//                                        ^^^ storage.modifier.existential - invalid
//                                                 ^^ punctuation.accessor.module - invalid
//                                                   ^^^^^ support.type.protocol.standard-library - invalid

  struct Signed<let n: Int> {}
  typealias Negative = Signed<-1>
//                           ^ punctuation.definition.generic.begin - invalid
//                             ^ meta.generic constant.numeric - invalid
//                              ^ punctuation.definition.generic.end - invalid
  extension Signed where n == -1 {
//                 ^^^^^ keyword.control.conditional.where - invalid
//                         ^^ keyword.operator.comparison - invalid
//                             ^ constant.numeric - invalid
      static var magnitude: Int { 1 }
//               ^^^^^^^^^ variable.other - meta.generic.where-clause - invalid
  }
