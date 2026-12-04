// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  struct Box<T> {}
  extension Box<Int {
//^^^^^^^^^ keyword.declaration.extension - invalid
//          ^^^ entity.name.x.extension - invalid
//             ^ punctuation.definition.generic.begin - keyword.operator.comparison
      func recoveredMember() {}
//         ^^^^^^^^^^^^^^^ meta.extension entity.name.function - entity.name.x.extension - meta.generic - invalid
  }
  func afterExtension() {}
//     ^^^^^^^^^^^^^^ entity.name.function - meta.extension - meta.generic - invalid
