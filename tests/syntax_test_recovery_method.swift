// SYNTAX TEST partial-symbols "Packages/Swift Next/Swift.sublime-syntax"

  struct Holder {
      func missing(_ x: Int { }
      func recoveredMethod() {}
//    ^^^^ keyword.declaration.function - meta.function.parameters - invalid
//         ^^^^^^^^^^^^^^^ entity.name.function - meta.function.parameters - invalid
//         @@@@@@@@@@@@@@@@@ global-definition
  }
