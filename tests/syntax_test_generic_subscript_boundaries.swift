// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  @dynamicMemberLookup struct Readonly<Base> {
      let base: Base
      subscript<Value>(dynamicMember path: KeyPath<Base, Value>) -> Value {
//    ^^^^^^^^^ keyword.declaration.subscript - invalid
//              ^^^^^ meta.generic variable.parameter.type - invalid
//                     ^^^^^^^^^^^^^ variable.parameter.external-parameter-name - invalid
//                                   ^^^^ variable.other.local-parameter-name - invalid
          base[keyPath: path]
//        ^^^^ - meta.generic - meta.function.parameters - invalid
      }
  }
  struct Item { let count: Int }
//^^^^^^ keyword.declaration.struct - meta.generic - meta.function.parameters - invalid
  let count = Readonly(base: Item(count: 4)).count
