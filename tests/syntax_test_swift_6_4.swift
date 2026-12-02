// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

// Module selectors and optional opaque and existential types.
  let qualified: Swift::Array<Swift::Int> = Swift::Array()
//               ^^^^^ support.module.system.swift
//                    ^^ punctuation.accessor.module.swift - punctuation.separator.annotation
//                      ^^^^^ support.type.struct.standard-library.swift - entity.name.type
//                                 ^^ punctuation.accessor.module.swift
//                                               ^^ punctuation.accessor.module.swift
  let largest = Swift::max(1, 2)
//                     ^^^ variable.function, support.function
//                        ^ punctuation.section.parens.begin.swift
  let ordinary = Swift.Int.max
//                    ^ punctuation.accessor.dot.swift - punctuation.accessor.module
  let text = "Swift::Int"
//            ^^^^^^^^^^ string.quoted.double.swift - punctuation.accessor.module

  protocol Vehicle {}
  protocol Steerable {}
  struct Bike: Vehicle, Steerable {}
  func available(_ ready: Bool) -> some Vehicle? {
//                                 ^^^^ storage.modifier.opaque.swift
//                                             ^ keyword.operator.optional.swift
    ready ? Bike() : nil
//        ^ keyword.operator.ternary-conditional.swift
  }
  let selected: any Vehicle? = nil
//              ^^^ storage.modifier.existential.swift
//                         ^ keyword.operator.optional.swift
  let nestedOption: any Vehicle?? = nil
//                             ^^ keyword.operator.optional.swift - keyword.operator.nil-coalescing
  let composed: any (Vehicle & Steerable)? = Bike()
//              ^^^ storage.modifier.existential.swift
//                           ^ keyword.operator.protocol-composition-type.swift - keyword.operator.bitwise
//                                       ^ keyword.operator.optional.swift
  let any = "plain identifier"
//    ^^^ variable.other.constant.swift - storage.modifier.existential

  @diagnose(DeprecatedDeclaration, as: ignored, reason: "Compatibility boundary")
// ^^^^^^^^ meta.annotation.identifier.swift support.function.annotation.swift
//                                 ^^ meta.annotation.parameters.swift variable.parameter.swift - keyword.operator.word.type-casting
//                                     ^^^^^^^ meta.annotation.parameters.swift constant.language.attribute-option.swift
//                                              ^^^^^^ meta.annotation.parameters.swift variable.parameter.swift
//                                                       ^^^^^^^^^^^^^^^^^^^^^^ meta.annotation.parameters.swift string.quoted.double.swift
  func compatibilityBoundary() {}
//     ^^^^^^^^^^^^^^^^^^^^^ entity.name.function.swift - meta.annotation.parameters
  func diagnose() {}
//     ^^^^^^^^ entity.name.function.swift - meta.annotation.identifier

  struct BorrowedProperty {
    private var stored = 0
    var item: Int {
      borrow { return stored }
//    ^^^^^^ keyword.declaration.borrow.swift
//             ^^^^^^ keyword.control.flow.return.swift
      mutate { return &stored }
//    ^^^^^^ keyword.declaration.mutate.swift
    }
    func borrow() {}
//       ^^^^^^ entity.name.function.swift - keyword.declaration.borrow
    func mutate() {}
//       ^^^^^^ entity.name.function.swift - keyword.declaration.mutate
  }

  func flush() async {}
  func process() async {
    defer {
//  ^^^^^ keyword.control.flow.defer.swift
      await withTaskCancellationShield {
//    ^^^^^ keyword.control.flow.await.swift
//          ^^^^^^^^^^^^^^^^^^^^^^^^^^ support.function.standard-library.swift
        await flush()
//      ^^^^^ keyword.control.flow.await.swift
//            ^^^^^ variable.function.swift - entity.name.function
      }
//    ^ punctuation.section.block.end.swift
    }
//  ^ punctuation.section.block.end.swift
    let afterDefer = 1
//      ^^^^^^^^^^ variable.other.constant.swift
    _ = afterDefer
  }

  struct SessionState: ~Sendable {}
//                     ^ keyword.operator.suppressed-conformance.swift - keyword.operator.bitwise
//                      ^^^^^^^^ support.type.protocol.standard-library.swift
  protocol Buffering {
    associatedtype Element: ~Copyable = Int
//                 ^^^^^^^ support.other.associatedtype.swift
//                          ^ keyword.operator.suppressed-conformance.swift - keyword.operator.bitwise
//                                      ^^^ support.type.struct.standard-library.swift
  }

  extension Array {
    func callAsFunction(_ transform: (Element) -> Element) -> [Element] { map(transform) }
  }
  let generated = [1, 2] { $0 + 1 }
//                     ^ punctuation.section.brackets.end.swift
//                       ^ punctuation.section.block.begin.swift - meta.brackets
//                         ^^ meta.block.swift variable.parameter.implicit-parameter-name.swift - meta.brackets
//                                ^ punctuation.section.block.end.swift
  extension Dictionary where Key == String, Value == Int {
    init(build: () -> (String, Int)) {
      let (key, value) = build()
      self = [key: value]
    }
  }
  let counts = [String: Int] { ("owl", 3) }
//                    ^ meta.brackets.swift punctuation.separator.key-value.swift
//                               ^^^ meta.block.swift string.quoted.double.swift - meta.brackets
  let afterArray = 3
//    ^^^^^^^^^^ variable.other.constant.swift - meta.brackets - meta.block

  func iterate<T: Iterable>(_ values: borrowing T) {}
//                ^^^^^^^^ support.type.protocol.standard-library.swift
  func view(_ span: Span<UInt8>, _ items: borrowing UniqueArray<Int>) {}
//                  ^^^^ support.type.struct.standard-library.swift
//                                                  ^^^^^^^^^^^ support.type.struct.standard-library.swift
