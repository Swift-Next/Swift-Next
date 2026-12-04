// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  let number = 1
  let text = "n=\(number"
//              ^^ punctuation.section.interpolation.begin - invalid
  func afterInterpolation() {}
//^^^^ keyword.declaration.function - meta.interpolation - string - invalid
//     ^^^^^^^^^^^^^^^^^^ entity.name.function - meta.interpolation - string - invalid
  let sentinel = 2
//    ^^^^^^^^ variable.other.constant - meta.interpolation - string - invalid
