// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  @available(macOS 12, *
  func recoveredAvailability() {}
//^^^^ keyword.declaration.function - meta.annotation - invalid
//     ^^^^^^^^^^^^^^^^^^^^^ entity.name.function - meta.annotation - invalid
  let followingValue = 7
//    ^^^^^^^^^^^^^^ variable.other.constant - meta.annotation - invalid
