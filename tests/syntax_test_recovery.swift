// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

// Each malformed construct is followed by a declaration that must recover.

  let unclosed = "unterminated
//                ^^^^^^^^^^^^ string.quoted.double.swift
  let afterString = 1
//    ^^^^^^^^^^^ variable.other.constant.swift - string

  let escape = "bad \q still in string"
//                  ^ invalid.illegal.invalid-escape-sequence.swift
//                     ^^^^^^^^^^^^^^^ string.quoted.double.swift
  let afterEscape = 2
//    ^^^^^^^^^^^ variable.other.constant.swift - string - invalid

  let inlineBlock = """bad"""
//                  ^^^ punctuation.definition.string.begin.swift
//                     ^^^ invalid.illegal.content-must-begin-on-a-new-line.swift
//                        ^^^ punctuation.definition.string.end.swift
  let afterBlock = 3
//    ^^^^^^^^^^ variable.other.constant.swift - string - invalid

  let badBinary = 0b102
//                    ^ invalid.illegal
  let afterBinary = 4
//    ^^^^^^^^^^^ variable.other.constant.swift - meta.number - invalid

  func missingComma(_ lhs: Int _ rhs: Int) {}
//                                       ^ meta.function.parameters.swift punctuation.section.parens.end.swift
  func afterParameters() {}
//     ^^^^^^^^^^^^^^^ entity.name.function.swift - meta.function.parameters

  typealias MissingAngle = Array<Int
//                              ^ punctuation.definition.generic.begin.swift
  let afterGeneric = 5
//    ^^^^^^^^^^^^ variable.other.constant.swift - meta.generic

  let unclosedRaw = #"unterminated raw
//                    ^^^^^^^^^^^^^^^^ meta.string.raw.swift string.quoted.double.swift
  let afterRaw = 6
//    ^^^^^^^^ variable.other.constant.swift - string - invalid

  func afterRecovery() {}
//     ^^^^^^^^^^^^^ entity.name.function.swift - meta.annotation - meta.generic - string - invalid
