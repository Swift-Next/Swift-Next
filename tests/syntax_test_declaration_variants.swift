// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  enum Code: Int {
//     ^^^^ entity.name.enum - invalid
    case ok = 200, bad = 400
//  ^^^^ keyword.declaration.case - invalid
//       ^^ variable.other.constant - invalid
//            ^^^ constant.numeric - invalid
//                 ^^^ variable.other.constant - invalid
//                       ^^^ constant.numeric - invalid
  }

  prefix operator +++
//^^^^^^ storage.modifier - invalid
//                ^^^ entity.name - invalid
  postfix operator +++
//^^^^^^^ storage.modifier - invalid
//                 ^^^ entity.name - invalid
  prefix func +++(_ value: Int) -> Int { value * 3 }
//            ^^^ entity.name.function - invalid
  postfix func +++(_ value: Int) -> Int { value + 3 }
//             ^^^ entity.name.function - invalid
  let tripled = +++2
//              ^^^ keyword.operator, variable.function.custom-operator
  let increased = 2+++
//                 ^^^ keyword.operator, variable.function.custom-operator

  package struct Score {
    public package(set) var compact = 0
//         ^^^^^^^ storage.modifier.access-level - invalid
//                 ^^^ variable.parameter - keyword.declaration - invalid
    public package( set ) var spaced = 1
//         ^^^^^^^ storage.modifier.access-level - invalid
//                  ^^^ variable.parameter - keyword.declaration - invalid
    public private( set ) var control = 2
//         ^^^^^^^ storage.modifier.access-level - invalid
//                  ^^^ variable.parameter - keyword.declaration - invalid
  }
