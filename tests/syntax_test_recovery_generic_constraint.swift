// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  protocol Token {}
  struct Binder<T> where T: {
//                 ^^^^^ keyword.control.conditional.where - invalid
//                        ^ punctuation.separator.annotation.conformance-or-inheritance - invalid
      func first() {}
//         ^^^^^ entity.name.function - meta.generic.where-clause - invalid
  }
  func afterConstraint() {}
//     ^^^^^^^^^^^^^^^ entity.name.function - meta.generic.where-clause - meta.struct - invalid
