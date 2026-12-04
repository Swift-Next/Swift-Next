// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  import Foundation; struct Event { let when: Date }
//                 ^ punctuation.terminator - invalid
//                   ^^^^^^ keyword.declaration.struct - meta.import - invalid
//                          ^^^^^ entity.name.struct - meta.import - invalid
//                                      ^^^^ variable.other.constant - meta.import - invalid
  import struct Foundation.Date; func epoch() -> Date { Date(timeIntervalSince1970: 0) }
//                               ^^^^ keyword.declaration.function - meta.import - invalid
//                                    ^^^^^ entity.name.function - meta.import - invalid

  func detect(_ i: Int) -> Int {
    switch i {
    #if os(macOS)
    case 0: return 1
//  ^^^^ meta.switch keyword.control.conditional.case - invalid
//          ^^^^^^ keyword.control.flow.return - invalid
    default: return 0
//  ^^^^^^^ meta.switch keyword.control.conditional.default - invalid
    #else
    default: return 2
//  ^^^^^^^ meta.switch keyword.control.conditional.default - invalid
    #endif
    }
  }
  let afterSwitch = true
//    ^^^^^^^^^^^ variable.other.constant - meta.switch - meta.preprocessor - invalid

  func skip(_ xs: [Int]) {
    outer: for x in xs {
//       ^ punctuation.separator.labeled-statement - invalid
//         ^^^ keyword.control.loop.for - invalid
      check: if x > 0 { break check }
//         ^ punctuation.separator.labeled-statement - invalid
//           ^^ keyword.control.conditional.if - invalid
//                      ^^^^^ keyword.control.flow.break - invalid
      block: do { if x == 0 { break block } }
//         ^ punctuation.separator.labeled-statement - invalid
//           ^^ keyword.control.flow.do - invalid
      continue outer
    }
  }
