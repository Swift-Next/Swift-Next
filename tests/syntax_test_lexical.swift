// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

// Comments, identifier lexing, numerals and keyword boundaries.
  /// Use `opaque` with an inferred type.
//^^^ punctuation.definition.comment.begin.swift
//        ^^^^^^^^ comment.line.documentation.swift markup.raw.inline.swift
  /** Describe `render` here. */
//^^^ punctuation.definition.comment.begin.swift
//             ^^^^^^^^ comment.block.documentation.swift markup.raw.inline.swift
//                            ^^ punctuation.definition.comment.end.swift
  // MARK: Lexical examples
//   ^^^^^ meta.toc-list.swift comment.line.swift
  // TODO: Check boundaries
//   ^^^^^ meta.toc-list.todo.swift comment.line.swift

  /* outer /* nested
//            ^^^^^^ comment.block.swift
     */
     still outer */
//   ^^^^^^^^^^^ comment.block.swift - punctuation.definition.comment.end
//               ^^ punctuation.definition.comment.end.swift
  let afterComment = 7
//    ^^^^^^^^^^^^ variable.other.constant.swift - comment

  let `class` = 20
//     ^^^^^ variable.other.constant.swift - keyword.declaration
  let actorCount = `class`
//    ^^^^^^^^^^ variable.other.constant.swift - keyword.declaration
//                  ^^^^^ - keyword.declaration
  let café = 4
//    ^^^^ variable.other.constant.swift
  let 東京 = 5
//    ^^ variable.other.constant.swift
  let 🐦 = 6
//    ^ variable.other.constant.swift
  let consuming = 1, package = 2
//    ^^^^^^^^^ variable.other.constant.swift - storage.modifier
//                   ^^^^^^^ variable.other.constant.swift - storage.modifier
  let truly = true
//    ^^^^^ variable.other.constant.swift - constant.language
//            ^^^^ constant.language.boolean.swift
  let noValue: Int? = nil
//                    ^^^ constant.language.null.swift

  let integers = (0b1101_0010, 0o751, 0xCA_FE, 10_000)
//                ^^ meta.number.integer.binary.swift constant.numeric.base.swift
//                  ^^^^^^^^^ meta.number.integer.binary.swift constant.numeric.value.swift
//                               ^^^ meta.number.integer.octal.swift constant.numeric.value.swift
//                                      ^^^^^ meta.number.integer.hexadecimal.swift constant.numeric.value.swift
//                                             ^^^^^^ meta.number.integer.decimal.swift constant.numeric.value.swift
  let floats = (12.25e-2, 6e+5, 0xA.Bp+3)
//              ^^^^^^^^ meta.number.float.decimal.swift constant.numeric.value.swift
//                ^ punctuation.separator.decimal.swift
//                        ^^^^ meta.number.float.decimal.swift
//                              ^^ meta.number.float.hexadecimal.swift constant.numeric.base.swift
//                                ^ meta.number.float.hexadecimal.swift constant.numeric.value.swift - constant.numeric.base
//                                   ^^^ meta.number.float.hexadecimal.swift constant.numeric.value.swift
  let signed = -42
//             ^ keyword.operator.arithmetic.swift - constant.numeric
//              ^^ meta.number.integer.decimal.swift constant.numeric.value.swift
  let limits = 1...4
//              ^^^ keyword.operator.range.swift - meta.number.float
  let first = integers.0
//                    ^ punctuation.accessor.dot.swift - punctuation.separator.decimal
