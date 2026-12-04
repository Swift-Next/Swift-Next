// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  import SwiftUI
  #Preview("Counter") {
//^ punctuation.definition.annotation - invalid
// ^^^^^^^ variable.function.macro - entity.name - invalid
//          ^^^^^^^ string.quoted.double - entity.name - invalid
      Text("Counter")
//          ^^^^^^^ string.quoted.double - entity.name - invalid
  }
  struct OutsidePreview {}
//       ^^^^^^^^^^^^^^ entity.name.struct - string - invalid
