// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  protocol Info {
      associatedtype Value =
//    ^^^^^^^^^^^^^^ keyword.declaration.associatedtype - invalid
//                   ^^^^^ support.other.associatedtype - invalid
//                         ^ keyword.operator.assignment - invalid
      func fetch() -> Int
//         ^^^^^ meta.protocol entity.name.function - invalid
  }
  struct AfterInfo {}
//       ^^^^^^^^^ entity.name.struct - meta.protocol - invalid
