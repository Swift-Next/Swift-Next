// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"


  #if canImport(Darwin.C, _underlyingVersion: 1.0) && !DISABLE_IMPORTS
//    ^^^^^^^^^ support.function.preprocessor.platform-condition
//              ^^^^^^ support.module
//                    ^ punctuation.accessor.dot
//                     ^ support.module
//                      ^ punctuation.separator.continuation
//                        ^^^^^^^^^^^^^^^^^^ variable.parameter - text.preprocessor - invalid
//                                          ^ punctuation.separator.key-value
//                                            ^ constant.numeric.value - text.preprocessor
//                                             ^ punctuation.separator.decimal - punctuation.accessor.dot
//                                               ^ punctuation.section.parens.end
//                                                 ^^ keyword.operator.logical
//                                                    ^ keyword.operator.logical - invalid
//                                                     ^^^^^^^^^^^^^^^ text.preprocessor - invalid
  let active = 1
  #else
  let active = 2
  #endif
