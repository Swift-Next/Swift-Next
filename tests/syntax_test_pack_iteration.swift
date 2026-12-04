// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  func echo<each T>(_ values: repeat each T) {
      for value in repeat each values { _ = value }
//    ^^^ keyword.control.loop.for - invalid
//        ^^^^^ variable.other.constant - variable.parameter - invalid
//              ^^ keyword.control.loop.in - invalid
//                 ^^^^^^ keyword.operator.pack-expansion - keyword.control.loop.repeat - invalid
//                        ^^^^ storage.modifier.pack - invalid
  }
  func zipPacks<each T>(_ lhs: repeat each T, with rhs: repeat each T) {
      for (a, b) in repeat (each lhs, each rhs) { _ = (a, b) }
//         ^ variable.other.constant - variable.parameter - invalid
//            ^ variable.other.constant - variable.parameter - invalid
//               ^^ keyword.control.loop.in - invalid
//                  ^^^^^^ keyword.operator.pack-expansion - keyword.control.loop.repeat - invalid
//                          ^^^^ storage.modifier.pack - invalid
//                                    ^^^^ storage.modifier.pack - invalid
  }
