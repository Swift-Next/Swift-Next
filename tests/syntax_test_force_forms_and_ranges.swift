// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  protocol Fetching { var value: Int { get async throws } }
//                                     ^^^ keyword.declaration.get - invalid
//                                         ^^^^^ keyword.declaration.async - invalid
//                                               ^^^^^^ keyword.declaration.throws - invalid
  struct Box {
      init!(_ number: Int) { if number == 0 { return nil } }
//    ^^^^ keyword.declaration.init - invalid
//        ^ keyword.operator.implicitly-unwrapped-optional - invalid
//            ^^^^^^ variable.other.local-parameter-name - invalid
//                                            ^^^^^^ keyword.control.flow.return - meta.function.parameters - invalid
  }
  func force(_ input: Any, _ produceForcedValue: () throws -> Int) -> (Int, Int) {
      (input as! Int, try! produceForcedValue())
//           ^^ keyword.operator.word.type-casting.as.forced - invalid
//                    ^^^ keyword.control.exception.try.forced - invalid
//                         ^^^^^^^^^^^^^^^^^^ variable.function - entity.name.function - invalid
  }
  func ranges(_ xs: [Int], _ index: Int) -> Int {
      xs[..<index].count + xs[...index].count + xs[index...].count
//       ^^^ keyword.operator.range - invalid
//                            ^^^ keyword.operator.range - invalid
//                                                      ^^^ keyword.operator.range - invalid
//                                                          ^ punctuation.accessor.dot - meta.brackets - invalid
  }
