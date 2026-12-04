// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  let input: (Bool) -> String? = Swift::readLine
//                               ^^^^^ support.module - invalid
//                                    ^^ punctuation.accessor.module - invalid
//                                      ^^^^^^^^ support.function - entity.name.function - invalid
  let absolute: (Int) -> Int = Swift::abs
//                                    ^^^ support.function - entity.name.function - invalid
  struct Meter { func readLine(_ keep: Bool) -> String? { nil } }
//                    ^^^^^^^^ entity.name.function - invalid
  func useMeter(_ meter: Meter) -> String? { meter.readLine(false) }
//                                                 ^^^^^^^^ variable.function - support.function - entity.name.function - invalid
  let chooseMaximum: (Int, Int) -> Int = Swift /* use Swift */ :: max
//                                                ^^^^^^^^^ comment.block - invalid
//                                                                ^^^ support.function - entity.name.function - invalid
  let maxInteger = Int.Swift::max
//                    ^ punctuation.accessor.dot - invalid
//                          ^^ punctuation.accessor.module - invalid
//                            ^^^ - support.function - variable.function - entity.name.function - invalid
