// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  let elements = [1, 2,
//               ^ punctuation.section.brackets.begin - invalid
  func afterCollection() {}
//^^^^ keyword.declaration.function - meta.brackets - invalid
//     ^^^^^^^^^^^^^^^ entity.name.function - meta.brackets - invalid
  let sentinel = 3
//    ^^^^^^^^ variable.other.constant - meta.brackets - invalid
