// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  func select(_ items: [Int], _ f: (Int) -> Int) -> Int {
    f(items[0])
//  ^ variable.function - invalid
//    ^^^^^ - variable.function - entity.name.function - invalid
//         ^ punctuation.section.brackets.begin - invalid
  }

  func identity(_ x: Int) -> Int { x }
  let ns = [1, 2]
  let doubled = ns.map { identity($0) + $0 }
//                                ^^ variable.parameter.implicit-parameter-name - invalid
//                                      ^^ variable.parameter.implicit-parameter-name - invalid
  let strings = ns.map { "a\($0)" }
//                           ^^ meta.interpolation variable.parameter.implicit-parameter-name - invalid
  let nested = ns.map { [$0] }
//                       ^^ variable.parameter.implicit-parameter-name - invalid

  func named(default d: Int, repeat r: Int) -> Int { d + r }
  let value = named(default: 1, repeat: 2)
//                  ^^^^^^^ variable.parameter - keyword.control - invalid
//                              ^^^^^^ variable.parameter - keyword.control - invalid
  func valueOf(_ xs: [Int]) -> Int {
    xs.map( { $0 + 1 } )[0]
//     ^^^ variable.function, support.function - invalid
//            ^^ variable.parameter.implicit-parameter-name - invalid
  }

  func nestedLookup(_ key: String, _ value: Int) -> Int {
      let rows = [[key: value], [key: value + 1]]
//                 ^^^ meta.brackets - variable.parameter
//                    ^ meta.brackets punctuation.separator.key-value
//                            ^ meta.brackets punctuation.separator.continuation
//                                             ^ meta.brackets punctuation.section.brackets.end
      let keyLengths = [key[keyPath: \.count]]
//                          ^^^^^^^ meta.brackets variable.parameter
//                                          ^ meta.brackets punctuation.section.brackets.end
      return rows[1][key, default: 0] + keyLengths[0]
//    ^^^^^^ keyword.control.flow.return - meta.brackets
  }
