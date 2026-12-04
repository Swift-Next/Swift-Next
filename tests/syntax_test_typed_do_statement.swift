// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  enum Fault: Error { case missing }
  func load() throws(Fault) -> Int { throw .missing }
  func show() -> Int {
      do throws(Fault) { return try load() }
//    ^^ keyword.control.flow.do - invalid
//       ^^^^^^ keyword.declaration.throws - invalid
//              ^^^^^ meta.throws - meta.function.parameters - invalid
//                       ^^^^^^ keyword.control.flow.return - meta.throws - invalid
      catch { switch error { case .missing: return 0 } }
//    ^^^^^ keyword.control.exception.catch - meta.throws - invalid
//                           ^^^^ meta.switch keyword.control.conditional.case - meta.throws - invalid
  }
