// SYNTAX TEST partial-symbols "Packages/Swift Next/Swift.sublime-syntax"

  extension Array<Int> {
//^^^^^^^^^ keyword.declaration.extension - invalid
//          ^^^^^ entity.name.x.extension - invalid
//          @@@@@@@@@@ global-definition
//               ^ punctuation.definition.generic.begin - keyword.operator.comparison - invalid
//                ^^^ meta.generic support.type.struct.standard-library - invalid
//                   ^ punctuation.definition.generic.end - keyword.operator.comparison - invalid
      func doubledTotal() -> Int { reduce(0, +) * 2 }
//         ^^^^^^^^^^^^ entity.name.function - meta.generic - invalid
  }
  extension Array where Element == String {
//          ^^^^^ entity.name.x.extension - invalid
//                ^^^^^ keyword.control.conditional.where - entity.name.x.extension - invalid
//                              ^^ keyword.operator.comparison - invalid
      func joinText() -> String { joined() }
  }
  let plainComparison = 1 < 2
//                        ^ keyword.operator.comparison - meta.generic - invalid

  struct Envelope<T> {}
  extension Envelope<
//                  ^ punctuation.definition.generic.begin - keyword.operator.comparison
      Array<
//    ^^^^^ entity.name.x.extension meta.generic support.type.struct.standard-library
//         ^ punctuation.definition.generic.begin - keyword.operator.comparison
          Int
//        ^^^ entity.name.x.extension meta.generic support.type.struct.standard-library
      >
//    ^ meta.generic punctuation.definition.generic.end
  > {
//^ entity.name.x.extension punctuation.definition.generic.end - keyword.operator.comparison
      func nested() -> Int { 1 }
//         ^^^^^^ entity.name.function - entity.name.x.extension - meta.generic - invalid
  }
