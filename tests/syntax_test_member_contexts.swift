// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  class Table {
    class subscript(_ index: Int) -> Int { index }
//  ^^^^^ storage.modifier.class - keyword.declaration - invalid
//        ^^^^^^^^^ keyword.declaration.subscript - invalid
    class /* comment */ func count() -> Int { 0 }
//  ^^^^^ storage.modifier.class - keyword.declaration - invalid
//                           ^^^^^ entity.name.function - invalid
  }

  enum Mode {
    case single
    func tag() -> Int { 0 }
//  ^^^^ keyword.declaration.function - invalid
//       ^^^ entity.name.function - invalid
  }
  enum Kind {
    case first, second
    var description: String { "name" }
//  ^^^ keyword.declaration.var - invalid
//      ^^^^^^^^^^^ variable.other - invalid
  }

  struct Flags {
    var `default`: Int { 0 }
    func `repeat`() {}
    var get: Int { 2 }
  }
  func flags(_ f: Flags) -> Int {
    f.repeat()
//    ^^^^^^ variable.function - keyword - invalid
    return f.default + f.get
//           ^^^^^^^ - keyword - invalid
//                       ^^^ - keyword - invalid
  }

  func async() -> Int { 0 }
//     ^^^^^ entity.name.function - invalid
  func contextual(_ get: Int) -> Int {
    let value = async()
//              ^^^^^ variable.function - keyword - invalid
    return get + value
//         ^^^ - keyword - invalid
  }
