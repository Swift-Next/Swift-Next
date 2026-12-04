// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  import SwiftUI
  #Preview("Counter") {
//^ punctuation.definition.annotation - invalid
// ^^^^^^^ variable.function.macro - entity.name - invalid
//          ^^^^^^^ string.quoted.double - entity.name - invalid
      Text("Counter")
//          ^^^^^^^ meta.block string.quoted.double - invalid
  }
  struct OutsidePreview {}
//       ^^^^^^^^^^^^^^ entity.name.struct - meta.block - string - invalid
