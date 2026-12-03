// SYNTAX TEST partial-symbols "Packages/Swift Next/Swift.sublime-syntax"

  struct Item {
    init(a: Int, b: Int) {}
//  ^^^^ keyword.declaration.init
//  @@@@@@@@@@@@@@@@@@@@ global-definition
  }

  let initializer = Item.init(a:b:)
//                       ^^^^ variable.function - keyword.declaration - meta.entity.name.init - invalid
//                            ^ variable.parameter - invalid
//                              ^ variable.parameter - invalid
//                       @@@@@@@@@@ none
  let built = Item.init(a: 1, b: 2)
//                 ^^^^ variable.function - keyword.declaration - meta.entity.name.init - invalid
//                 @@@@@@@@@@@@@@@@ none
//                            ^ variable.parameter - invalid
  let inferred: Item = .init(a: 1, b: 2)
//                      ^^^^ variable.function - keyword.declaration - meta.entity.name.init - invalid
//                      @@@@@@@@@@@@@@@@ none
  let direct = Item(a: 1, b: 2)
//                  ^ variable.parameter - invalid
//                        ^ variable.parameter - invalid
