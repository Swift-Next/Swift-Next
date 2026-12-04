// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  let number = 1
  let text = "n=\(number"
//              ^^ punctuation.section.interpolation.begin - invalid
  func afterInterpolation() {}
//     ^^^^^^^^^^^^^^^^^^ entity.name.function - meta.interpolation - string - invalid
