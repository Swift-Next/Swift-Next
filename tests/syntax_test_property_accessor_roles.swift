// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  final class Storage { var stored = 0 }
  struct Lens {
      let storage = Storage()
      var number: Int {
          get { storage.stored }
//        ^^^ keyword.declaration.get - variable.function - invalid
          nonmutating set { storage.stored = newValue }
//        ^^^^^^^^^^^ storage.modifier.mutation.nonmutating - invalid
//                    ^^^ keyword.declaration.set - variable.function - invalid
//                                           ^^^^^^^^ - entity.name - keyword.declaration - variable.parameter.external-parameter-name - invalid
      }
      var tracked = 0 {
          didSet { if tracked < oldValue { tracked = oldValue } }
//        ^^^^^^ keyword.declaration.didSet - variable.function - invalid
//                              ^^^^^^^^ - entity.name - keyword.declaration - variable.parameter.external-parameter-name - invalid
//                            ^ keyword.operator.comparison - meta.generic - invalid
      }
  }
