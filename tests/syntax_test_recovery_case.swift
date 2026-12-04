// SYNTAX TEST partial-symbols "Packages/Swift Next/Swift.sublime-syntax"

  func f(_ x: Int) {
      switch x {
      case 1
          break
      default: break
      }
  }
  func recoveredCase() {}
//^^^^ keyword.declaration.function - meta.switch - invalid
//     ^^^^^^^^^^^^^ entity.name.function - meta.switch - invalid
//     @@@@@@@@@@@@@@@ global-definition
