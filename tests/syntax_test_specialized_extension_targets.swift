// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  extension Array<Int> {
//^^^^^^^^^ keyword.declaration.extension - invalid
//          ^^^^^ entity.name.x.extension - invalid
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
