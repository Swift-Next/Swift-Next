// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  postfix operator ′
//^^^^^^^ storage.modifier.operator.postfix - invalid
//                 ^ entity.name - comment - invalid
  postfix func ′(_ x: Int) -> Int { x + 1 }
//             ^ entity.name.function - invalid
  let café = 1′
//    ^^^^^ variable.other.constant - invalid
//             ^ variable.function.custom-operator - entity.name - invalid
