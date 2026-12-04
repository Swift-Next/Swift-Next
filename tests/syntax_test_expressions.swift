// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  struct Record { var score: Int? }

  func addReading(_ lhs: Int, _ rhs: Int) -> Int { lhs + rhs }
  let readings = [1, 2, 3]
  let second = readings[1]
//                     ^ punctuation.section.brackets.begin.swift
//                      ^ constant.numeric.value.swift
//                       ^ punctuation.section.brackets.end.swift
  let table = ["first": (rank: 1, value: 7)]
//                    ^ punctuation.separator.key-value.swift
//                       ^^^^ variable.parameter
//                                         ^ punctuation.section.brackets.end.swift
  let path = \Record.score
//           ^ keyword.operator.key-path.swift
//                  ^ punctuation.accessor.dot.swift
  let record: Record? = Record(score: 3)
  let fallback = record?.score ?? 0
//               ^^^^^^ - keyword
//                     ^ keyword.operator.optional.swift - keyword.operator.ternary-conditional
//                             ^^ keyword.operator.nil-coalescing.swift
  let inverted = ~1
//               ^ keyword.operator.bitwise.swift - keyword.operator.suppressed-conformance
  let forced = record!.score
//                   ^ keyword.operator.implicitly-unwrapped-optional.swift
  let masked = 255 &+ 1
//                 ^^ keyword.operator.arithmetic.overflow.swift
  let shift = 1 << 3
//              ^^ keyword.operator.bitshift.swift - meta.generic
  let compared = 1 < 2 && 4 >= 3
//                 ^ keyword.operator.comparison.swift - meta.generic
//                     ^^ keyword.operator.logical.swift
//                          ^^ keyword.operator.comparison.swift - meta.generic

  let names = ["owl", "swift"].map { $0.uppercased() }
//                                   ^^ variable.parameter.implicit-parameter-name.swift
  let transform: (Int) -> Int = { amount in addReading(amount, 1) }
//                                       ^^ keyword.other.closure-signature-in.swift - keyword.control.loop.in
//                                          ^^^^^^^^^^ variable.function.swift - entity.name.function
  func withBranches(_ first: () -> Int, second: () -> Int) -> Int { first() + second() }
  let branches = withBranches { 1 } second: { 2 }
//                                  ^^^^^^ - variable.parameter.external-parameter-name
//                                        ^ punctuation.separator.trailing-closure.swift
  let division = 36 / 3 / 2
//                  ^ keyword.operator.arithmetic.swift - string.regexp
//                      ^ keyword.operator.arithmetic.swift - string.regexp
  var quotient = 36
  quotient /= 3
//         ^^ keyword.operator.arithmetic.swift - string.regexp
  let slashComment = 12 / /* 2 / comment */ 3
//                      ^ keyword.operator.arithmetic.swift - string.regexp
//                               ^^^^^^^ comment.block.swift - string.regexp

  let pattern = /[a-z]+\d{1,3}/
//              ^ punctuation.definition.string.begin.swift
//               ^ punctuation.definition.character-class.begin.swift
//                ^^^ string.regexp.swift constant.other.character-class.regexp.swift
//                   ^ punctuation.definition.character-class.end.swift
//                    ^ keyword.operator.quantifier.regexp.swift
//                     ^^ constant.character.escape.regexp.swift
//                       ^^^^^ keyword.operator.quantifier.regexp.swift
//                            ^ punctuation.definition.string.end.swift
  let afterPattern = 1
//    ^^^^^^^^^^^^ variable.other.constant.swift - string.regexp
  let slashInClass = /[\/]/
//                     ^^ string.regexp.swift constant.other.character-class.regexp.swift constant.character.escape.regexp.swift
  let extended = ##/a/#b/##
//               ^^ punctuation.definition.annotation.begin.swift
//                   ^^ string.regexp.swift - punctuation.definition.string.end
//                       ^^ punctuation.definition.annotation.end.swift
  let extendedBlock = #/
//                    ^ punctuation.definition.annotation.begin.swift
//                     ^ punctuation.definition.string.begin.swift
    a // regex text
//       ^^^^^^^^^^ string.regexp.swift - comment
    b
    /#
//  ^ string.regexp.swift punctuation.definition.string.end.swift
//   ^ string.regexp.swift punctuation.definition.annotation.end.swift
  let afterExtended = 1
//    ^^^^^^^^^^^^^ variable.other.constant.swift - string.regexp

  func useRegex(_ pattern: Regex<Substring> = /bird/) {}
//                                             ^^^^ string.regexp.swift
  useRegex(/owl/)
//          ^^^ string.regexp.swift
  let tuple = (0, /tern/)
//                 ^^^^ string.regexp.swift
  let array = [/swift/, /hawk/]
//              ^^^^^ string.regexp.swift
//                       ^^^^ string.regexp.swift
  let dictionary = ["bird": /kite/]
//                           ^^^^ string.regexp.swift
  let implicit = { /raven/ }
//                  ^^^^^ string.regexp.swift
  let explicit = { (_: Int) in /lark/ }
//                              ^^^^ string.regexp.swift
  func makeRegex() -> Regex<Substring> {
    return /finch/
//  ^^^^^^ keyword.control.flow.return.swift
//          ^^^^^ string.regexp.swift
  }
  func ~= (_ pattern: Regex<Substring>, _ text: String) -> Bool {
    text.wholeMatch(of: pattern) != nil
  }
  func matchesBird(_ text: String) -> Bool {
    switch text {
    case /starling/:
//  ^^^^ keyword.control.conditional.case.swift
//        ^^^^^^^^ string.regexp.swift
      return true
    default: return false
    }
  }
  let conditional = true ? /gull/ : (false ? /robin/ : /eagle/)
//                       ^ keyword.operator.ternary-conditional.swift
//                                ^ keyword.operator.ternary-conditional.swift
//                          ^^^^ string.regexp.swift
//                                            ^^^^^ string.regexp.swift
//                                                      ^^^^^ string.regexp.swift
  let normal = true ? 36 / 6 / 2 : 21 / 3
//                       ^ keyword.operator.arithmetic.swift - string.regexp
//                                    ^ keyword.operator.arithmetic.swift - string.regexp
