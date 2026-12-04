// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  enum Fault {
      case failed(code: Int
//         ^^^^^^ variable.other.constant - invalid
      func recover() -> Int { 1 }
//    ^^^^ keyword.declaration.function - meta.function.parameters - invalid
//         ^^^^^^^ entity.name.function - meta.function.parameters - invalid
  }
  let next = 2
//    ^^^^ variable.other.constant - meta.function.parameters - meta.enum - invalid
