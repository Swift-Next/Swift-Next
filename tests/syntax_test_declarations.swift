// SYNTAX TEST partial-symbols "Packages/Swift Next/Swift.sublime-syntax"

  import struct Foundation.Date
//^^^^^^ keyword.control.import.swift
//       ^^^^^^ meta.import.swift keyword.declaration.struct.swift
//              ^^^^^^^^^^ meta.import.swift support.module.swift
//                        ^ meta.import.swift punctuation.accessor.dot.swift

  protocol Lookup<Key> {
//         ^^^^^^ entity.name.protocol.swift
//                ^^^ meta.generic.swift variable.parameter.type.swift
    associatedtype Key: Hashable
//  ^^^^^^^^^^^^^^ keyword.declaration.associatedtype.swift
//                 ^^^ support.other.associatedtype.swift
  }

  package struct Index<Key: Hashable>: Lookup {
//^^^^^^^ storage.modifier.access-level.package.swift
//               ^^^^^ meta.struct.swift entity.name.struct.swift
//               @@@@@ global-definition
//                          ^^^^^^^^ meta.generic.swift support.type.protocol.standard-library.swift
//                                   ^ punctuation.separator.annotation.conformance.swift
    private(set) var keys: [Key] = []
//  ^^^^^^^ storage.modifier.access-level.private.swift
//          ^^^ variable.parameter.setter-access-level.swift - keyword.declaration.set
//                   ^^^^ meta.var.swift meta.entity.name.var.swift variable.other.swift
    typealias Result = Key?
//            ^^^^^^ entity.name.typealias.swift
//                        ^ keyword.operator.optional.swift
  }

  extension Index where Key == String {
//^^^^^^^^^ keyword.declaration.extension.swift
//          ^^^^^ entity.name.x.extension.swift - entity.name.struct
//                ^^^^^ keyword.control.conditional.where.swift
//                          ^^ meta.generic.where-clause.swift keyword.operator.comparison.swift
    init?(_ key: Key?) {
//  ^^^^ meta.init.swift keyword.declaration.init.swift
//      ^ meta.init.swift keyword.operator.optional.swift
//        ^ variable.parameter.external-parameter-name.swift
//          ^^^ variable.other.local-parameter-name.swift
      guard let key else { return nil }
      self.keys = [key]
//    ^^^^ variable.language.swift
    }
  }

  enum Entry {
    indirect case child(Entry)
//                      ^^^^^ - entity.name.enum
//  ^^^^^^^^ storage.modifier.indirect.swift
//           ^^^^ keyword.declaration.case.swift - keyword.control.conditional
//                ^^^^^ variable.other.constant.swift
    case cached(Int), missing
//       ^^^^^^ variable.other.constant.swift
//                    ^^^^^^^ variable.other.constant.swift
  }
  final class Store {
//^^^^^ storage.modifier.final.swift
//            ^^^^^ meta.class.swift entity.name.class.swift
//            @@@@@ global-definition
    private var backing = 0
    var value: Int {
      get { backing }
//    ^^^ keyword.declaration.get.swift
      set(next) { backing = next }
//    ^^^ keyword.declaration.set.swift - variable.function
    }
    var watched = 0 {
      willSet(next) { _ = next }
//    ^^^^^^^ keyword.declaration.willSet.swift
      didSet(previous) { _ = previous }
//    ^^^^^^ keyword.declaration.didSet.swift
    }
    init() {}
    deinit {}
//  ^^^^^^ keyword.declaration.deinit.swift
    subscript(_ offset: Int) -> Int { value + offset }
//  ^^^^^^^^^ keyword.declaration.subscript.swift
//              ^^^^^^ variable.other.local-parameter-name.swift
//                           ^^ punctuation.separator.annotation.return-arrow.swift
  }
  actor Worker {}
//      ^^^^^^ meta.actor.swift entity.name.actor.swift

  func adjust(by delta: Int, samples: Int... ) -> Int {
//^^^^ keyword.declaration.function.swift
//     ^^^^^^ meta.entity.name.function.swift entity.name.function.swift
//     @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@ global-definition
//            ^^ variable.parameter.external-parameter-name.swift
//               ^^^^^ variable.other.local-parameter-name.swift
//                                       ^^^ keyword.operator.variadic.swift - keyword.operator.range
    func set(_ number: Int) -> Int { number }
//       ^^^ entity.name.function.swift - keyword.declaration.set
    let localTotal = samples.reduce(delta) { partial, sample in set(partial + sample) }
//                                                              ^^^ variable.function.swift - keyword.declaration.set
//      @@@@@@@@@@ none
    return localTotal
  }
  let adjusted = adjust(by: 2, samples: 1, 3)
//               ^^^^^^ variable.function.swift - entity.name.function
//    @@@@@@@@ local-definition
  let store = Store()
//            ^^^^^ - entity.name.class
//            @@@@@ none

  precedencegroup Joining {
    associativity: left
//  ^^^^^^^^^^^^^ keyword.declaration.precedencegroup.associativity.swift
//                 ^^^^ constant.language.precedencegroup.associativity.swift
    higherThan: AdditionPrecedence
//  ^^^^^^^^^^ keyword.declaration.precedencegroup.relation.swift
    assignment: false
//  ^^^^^^^^^^ keyword.declaration.precedencegroup.assignment.swift
  }
  infix operator <+>: Joining
//^^^^^ storage.modifier.operator.infix.swift
//               ^^^ entity.name.operator.swift
//                    ^^^^^^^ support.other.precedencegroup.swift
