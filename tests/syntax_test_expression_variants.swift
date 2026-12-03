// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  final class Owner {
    func make() -> () -> Owner? {
      { [weak object = self, unowned(safe) owner = self] in
//       ^^^^ storage.modifier - invalid
//                           ^^^^^^^ storage.modifier - invalid
//                                   ^^^^ constant.language - invalid
//                                                       ^^ keyword.other.closure-signature-in - invalid
        _ = owner
        return object
//      ^^^^^^ keyword.control.flow.return - invalid
      }
    }
  }

  let letterCount = \[String].[0].count
//                  ^ keyword.operator.key-path - invalid
//                            ^^^ meta.brackets - invalid
//                             ^ constant.numeric - invalid
//                               ^ punctuation.accessor.dot - invalid
  let firstLength = \[String].first?.count
//                  ^ keyword.operator.key-path - invalid
//                                 ^ keyword.operator.optional - invalid

  class Base {
    init() {}
    func run() {}
  }
  class Child: Base {
    override init() { super.init() }
//                    ^^^^^ variable.language - invalid
//                          ^^^^ variable.function - keyword.declaration - meta.entity.name.init - invalid
    override func run() { super.run() }
//                        ^^^^^ variable.language - invalid
//                              ^^^ variable.function - invalid
  }

  func apply(_ body: () -> Int) -> Int { body() }
  let count = apply { 3 }
//            ^^^^^ variable.function - entity.name.function - invalid
//                    ^ constant.numeric - invalid
  let parenthesized = apply({ 4 })
//                    ^^^^^ variable.function - entity.name.function - invalid
