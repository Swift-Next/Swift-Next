// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  protocol Marker {}
  struct Tagged: Marker {}
  struct Refined<Element: Collection> where Element.Element: Hashable {
//               ^^^^^^^ meta.generic.swift variable.parameter.type.swift
//                        ^^^^^^^^^^ meta.generic.swift support.type.protocol.standard-library.swift
//                                    ^^^^^ keyword.control.conditional.where.swift
//                                                           ^^^^^^^^ meta.generic.where-clause.swift support.type.protocol.standard-library.swift
    let element: Element
  }

  typealias Rows = [String: [Int?]]
//                 ^ meta.brackets.swift punctuation.section.brackets.begin.swift
//                        ^ meta.brackets.swift punctuation.separator.key-value.swift
//                           ^^^ meta.brackets.swift support.type.struct.standard-library.swift
//                              ^ keyword.operator.optional.swift
//                               ^^ meta.brackets.swift punctuation.section.brackets.end.swift
  typealias Item = (name: String, score: Double)
//                  ^^^^ variable.other.member.swift - meta.function.parameters
//                                       ^^^^^^ support.type.struct.standard-library.swift

  typealias Nested = Result<[String: [Int]], Never>
//                         ^ punctuation.definition.generic.begin.swift
//                           ^^^^^^ meta.generic.swift support.type.struct.standard-library.swift
//                                           ^^^^^ meta.generic.swift support.type.enum.standard-library.swift
//                                                ^ punctuation.definition.generic.end.swift

  func lookup(_ entries: [Tagged]) -> (any Marker)? { entries.first }
//                                     ^^^ storage.modifier.existential.swift
//                                                ^ keyword.operator.optional.swift
  func choose() -> some Marker { Tagged() }
//                 ^^^^ storage.modifier.opaque.swift
  let markerType: (any Marker).Type = (any Marker).self
//                             ^^^^ storage.type.metatype.type.swift
//                                                 ^^^^ variable.language.swift
  let erased: Any = Tagged()
//            ^^^ storage.type.any.swift
  extension Tagged { static func clone() -> Self { Self() } }
//                                          ^^^^ storage.type.self.swift

  typealias Compare = @Sendable (Int, Int) throws(Never) -> Bool
//                     ^^^^^^^^ support.function.annotation.swift
//                               ^^^ support.type.struct.standard-library.swift - meta.annotation.parameters
//                                         ^^^^^^ keyword.declaration.throws.swift
//                                                ^^^^^ meta.throws.swift support.type.enum.standard-library.swift
//                                                       ^^ punctuation.separator.annotation.return-arrow.swift - meta.throws
  typealias Callback = (@escaping @Sendable (Int) -> Void) -> Void
//                       ^^^^^^^^ support.function.annotation.swift
//                                           ^^^ support.type.struct.standard-library.swift - meta.annotation.parameters

  func apply(_ action: @autoclosure () -> Int, _ work: @MainActor (Int) -> Int) {}
//                      ^^^^^^^^^^^ support.function.annotation.swift
//                                  ^^ - meta.annotation.parameters
//                                                      ^^^^^^^^^ support.function.annotation.swift
//                                                                ^^^^^ - meta.annotation.parameters
  typealias CCallback = @convention(c) (Int32) -> Int32
//                                  ^ meta.annotation.parameters.swift
//                                      ^^^^^ support.type.struct.standard-library.swift - meta.annotation.parameters

  func unpack<each Member>(_ value: repeat each Member) -> (repeat each Member) {
//            ^^^^ meta.generic.swift storage.modifier.pack.swift
//                                  ^^^^^^ keyword.operator.pack-expansion.swift - keyword.control.loop
//                                                          ^^^^^^ keyword.operator.pack-expansion.swift - keyword.control.loop
    return (repeat each value)
//          ^^^^^^ keyword.operator.pack-expansion.swift - keyword.control.loop
  }
  typealias Bytes = InlineArray<4, UInt8>
//                  ^^^^^^^^^^^ support.type.struct.standard-library.swift
//                              ^ meta.generic.swift constant.numeric.value.swift
//                                 ^^^^^ meta.generic.swift support.type.struct.standard-library.swift
  struct Vector<let count: Int> {
//              ^^^ meta.generic.swift keyword.declaration.let.swift
//                  ^^^^^ meta.generic.swift variable.parameter - variable.parameter.type
    var value: InlineArray<count, Int>
  }
  let afterGenerics = 8 > 3
//                      ^ keyword.operator.comparison.swift - meta.generic
