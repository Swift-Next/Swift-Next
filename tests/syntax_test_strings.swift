// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  let prefix = "spring"
  let plain = "quoted: \" ; slash: \\ ; scalar: \u{1F426}"
//            ^ punctuation.definition.string.begin.swift
//                     ^^ constant.character.escape.swift
//                                 ^^ constant.character.escape.swift
//                                              ^^^^^^^^^ constant.character.escape.unicode.swift
//                                                       ^ punctuation.definition.string.end.swift

  let sentence = "prefix \(prefix.count + 2) suffix"
//                       ^^ punctuation.section.interpolation.begin.swift
//                                ^^^^^ meta.interpolation.swift - string.quoted
//                                        ^ meta.interpolation.swift constant.numeric.value.swift - string.quoted
//                                         ^ punctuation.section.interpolation.end.swift
//                                           ^^^^^^ string.quoted.double.swift - meta.interpolation

  let raw = ##"// literal \#n and \#(prefix), then \##n; "# still raw"##
//          ^^ meta.string.raw.swift punctuation.definition.annotation.begin.swift
//            ^ punctuation.definition.string.begin.swift
//             ^^^^^^^^^^ string.quoted.double.swift - comment
//                        ^^^ string.quoted.double.swift - constant.character.escape
//                                ^^^^^^^^^^ string.quoted.double.swift - meta.interpolation
//                                                 ^^^^ constant.character.escape.swift
//                                                          ^^^^^^^^^ meta.string.raw.swift string.quoted.double.swift
//                                                                   ^ meta.string.raw.swift punctuation.definition.string.end.swift
//                                                                    ^^ meta.string.raw.swift punctuation.definition.annotation.end.swift
  let rawScalar = #####"text \####u{1F600} \#####u{1F600}"#####
//                           ^^^^^^^^^^^^^ meta.string.raw string.quoted.double - constant.character.escape.unicode
//                                         ^^^^^^^^^^^^^^ meta.string.raw constant.character.escape.unicode.swift
  let afterRaw = 3
//    ^^^^^^^^ variable.other.constant.swift - string

  let nested = #"head \#("inner \(2) literal " + #"nested"#) tail"#
//                    ^^^ punctuation.section.interpolation.begin.swift
//                        ^^^^^ string.quoted.double.swift
//                                ^ meta.interpolation.swift constant.numeric.value.swift - string.quoted
//                                                 ^^^^^^^^ meta.string.raw.swift
//                                                           ^^^^ string.quoted.double.swift - meta.interpolation

  let block = """
    one \
    two \(prefix)
    three
    """
//  ^^^ punctuation.definition.string.end.swift
  let afterBlock = true
//                 ^^^^ constant.language.boolean.swift - string

  let blockWithHashes = ##"""
//                      ^^ punctuation.definition.annotation.begin.swift
//                        ^^^ punctuation.definition.string.begin.swift
    Keep """# as content.
//            ^^^^^^^^^^ meta.string.raw.swift string.quoted.double.block.swift
    Render \##(prefix) here.
//         ^^^^ punctuation.section.interpolation.begin.swift
//                     ^^^^ string.quoted.double.block.swift - meta.interpolation
    """##
//  ^^^ punctuation.definition.string.end.swift
//     ^^ punctuation.definition.annotation.end.swift
  let afterHashedBlock = 0
//    ^^^^^^^^^^^^^^^^ variable.other.constant.swift - string
