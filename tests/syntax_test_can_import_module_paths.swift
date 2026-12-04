// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  #if canImport(Darwin.C) && !ROUND_FIVE_DISABLED
//    ^^^^^^^^^ support.function.preprocessor.platform-condition - invalid
//              ^^^^^^ support.module - invalid
//                    ^ punctuation.accessor.dot - invalid
//                     ^ support.module - invalid
//                        ^^ keyword.operator.logical - invalid
//                           ^ keyword.operator.logical - invalid
//                            ^^^^^^^^^^^^^^^^^^^ text.preprocessor - invalid
  let active = 1
  #else
  let active = 2
  #endif
  let afterConditional = active
//    ^^^^^^^^^^^^^^^^ variable.other.constant - meta.preprocessor - invalid
