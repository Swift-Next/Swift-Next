// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  func choose(_ enabled: Bool) {
    condition: if enabled {
//           ^ punctuation.separator.labeled-statement - invalid
//             ^^ keyword.control.conditional.if - invalid
      break condition
//    ^^^^^ keyword.control.flow.break - invalid
    }
    branch: switch enabled {
//        ^ punctuation.separator.labeled-statement - invalid
//          ^^^^^^ keyword.control.conditional.switch - invalid
    default: break branch
//         ^ punctuation.separator - punctuation.separator.labeled-statement - invalid
//           ^^^^^ keyword.control.flow.break - invalid
    }
    block: do {
//       ^ punctuation.separator.labeled-statement - invalid
//         ^^ keyword.control.flow.do - invalid
      break block
    }
    loop: while enabled {
//      ^ punctuation.separator.labeled-statement - invalid
//        ^^^^^ keyword.control.loop.while - invalid
      break loop
    }
    repeated: repeat {
//          ^ punctuation.separator.labeled-statement - invalid
//            ^^^^^^ keyword.control.loop.repeat - invalid
      break repeated
//    ^^^^^ keyword.control.flow.break - invalid
    } while enabled
  }
