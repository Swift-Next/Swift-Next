// SYNTAX TEST partial-symbols "Packages/Swift Next/Swift.sublime-syntax"

  let item = pick(1,
  func recoveredCall() {}
//^^^^ keyword.declaration.function - meta.function.parameters - invalid
//     ^^^^^^^^^^^^^ entity.name.function - meta.function.parameters - invalid
//     @@@@@@@@@@@@@@@ global-definition
  let sentinel = 1
