// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  let ((north, south), end) = ((1, 2), 3)
//      ^^^^^ variable.other.constant - invalid
//             ^^^^^ variable.other.constant - invalid
//                     ^^^ variable.other.constant - invalid
  func nested() -> Int {
    var ((west, east), last) = ((1, 2), 3)
//        ^^^^ variable.other - invalid
//              ^^^^ variable.other - invalid
//                     ^^^^ variable.other - invalid
    west += 1; east += 1; last += 1
    return west + east + last
  }

  func `pick a value`() -> Int { 1 }
//      ^^^^^^^^^^^^ entity.name.function - invalid
  let `answer to life` = `pick a value`()
//     ^^^^^^^^^^^^^^ variable.other.constant - invalid
//                        ^^^^^^^^^^^^ variable.function - entity.name.function - invalid
  func `returns /* literal */ text`() {}
//              ^^^^^^^^^^^^^ entity.name.function - comment - invalid
  let next = 1
//    ^^^^ variable.other.constant - comment - invalid
