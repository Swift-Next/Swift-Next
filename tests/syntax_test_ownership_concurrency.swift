// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  struct Permit: ~Copyable {
//               ^ keyword.operator.suppressed-conformance.swift - keyword.operator.bitwise
//                ^^^^^^^^ support.type.protocol.standard-library.swift
    let id: Int
    borrowing func inspect() -> Int { id }
//  ^^^^^^^^^ storage.modifier.ownership.swift
    consuming func finish() {}
//  ^^^^^^^^^ storage.modifier.ownership.swift
  }

  func count(_ pair: borrowing (Int, Int)) -> Int { pair.0 + pair.1 }
//                   ^^^^^^^^^ storage.modifier.ownership.swift
  func collect(_ values: consuming [Int]) -> Int { values.count }
//                       ^^^^^^^^^ storage.modifier.ownership.swift
  func callReader(_ read: (borrowing [Int]) -> Int) -> Int { read([]) }
//                         ^^^^^^^^^ storage.modifier.ownership.swift
  func relay(_ value: sending Int) -> sending Int { value }
//                    ^^^^^^^ storage.modifier.sending.swift
//                                    ^^^^^^^ storage.modifier.sending.swift
  func update(_ value: inout Int) { value += 1 }
//                     ^^^^^ storage.modifier.inout.swift
  var changed = 0
  update(&changed)
//       ^ keyword.operator.inout.swift
  func forward(_ permit: consuming Permit) {
//                       ^^^^^^^^^ storage.modifier.ownership.swift
    let released = consume permit
//                 ^^^^^^^ keyword.operator.ownership.swift - storage.modifier
    released.finish()
  }
  func duplicate(_ value: Int) -> Int { copy value }
//                                      ^^^^ keyword.operator.ownership.swift - storage.modifier

  func borrowing(_ x: Int) -> Int { x }
//     ^^^^^^^^^ entity.name.function.swift - storage.modifier
  func consuming(_ x: Int) -> Int { x }
//     ^^^^^^^^^ entity.name.function.swift - storage.modifier
  func defaults(_ value: Int = consuming (3)) -> Int {
//                             ^^^^^^^^^ variable.function.swift - storage.modifier
    borrowing (value)
//  ^^^^^^^^^ variable.function.swift - storage.modifier
  }
  func shadow(_ each: Int, _ sending: Int) -> Int {
    let value = sending as Any
//              ^^^^^^^ - storage.modifier
    if each is Int { _ = value }
//     ^^^^ - storage.modifier
    return each
  }
  struct Wrapper {
    let values: [Int]
    init(_ values: consuming [Int]) { self.values = values }
//                 ^^^^^^^^^ storage.modifier.ownership.swift
  }
  @freestanding(expression)
  macro norm(_ pair: borrowing (Int, Int)) -> Int = #externalMacro(module: "Plugins", type: "Normalize")
//                   ^^^^^^^^^ storage.modifier.ownership.swift

  @unsafe func rawBoundary() {}
// ^^^^^^ meta.annotation.identifier.swift support.function.annotation.swift
  struct Switches { func unsafe() {} }
  func compare(_ flags: Switches) {
    unsafe rawBoundary()
//  ^^^^^^ keyword.operator.unsafe.swift - meta.annotation
    flags.unsafe()
//        ^^^^^^ (variable.function.swift | variable.other.member.swift) - keyword.operator.unsafe
  }

  import Distributed
  distributed actor Mailbox {
//^^^^^^^^^^^ storage.modifier.distributed.swift
//                  ^^^^^^^ entity.name.actor.swift
    typealias ActorSystem = LocalTestingDistributedActorSystem
    distributed func deliver(_ text: String) -> Int { text.count }
//  ^^^^^^^^^^^ storage.modifier.distributed.swift
//                   ^^^^^^^ entity.name.function.swift
  }
  @concurrent func detachedRefresh() async {}
// ^^^^^^^^^^ support.function.annotation.swift
//                                   ^^^^^ keyword.declaration.async.swift

  actor Inbox {
    nonisolated(unsafe) static var cache = 0
//  ^^^^^^^^^^^ storage.modifier.actor-isolation.nonisolated.swift
//              ^^^^^^ constant.language.actor-isolation.swift - keyword.operator
    nonisolated(nonsending) func refresh() async {}
//              ^^^^^^^^^^ constant.language.actor-isolation.swift
//                                         ^^^^^ keyword.declaration.async.swift
    func count() -> Int { 0 }
  }
  func query(_ inbox: isolated Inbox) -> Int { inbox.count() }
//                    ^^^^^^^^ storage.modifier.actor-isolation.isolated.swift
  func useIsolation(_ handle: @isolated(any) (Int) async -> Int) {}
//                             ^^^^^^^^ support.function.annotation.swift
//                                      ^^^ meta.annotation.parameters.swift constant.language.attribute-option.swift
//                                            ^^^ support.type.struct.standard-library.swift - meta.annotation.parameters

  enum Timeout: Error { case elapsed }
  func read() async throws(Timeout) -> Int {
//            ^^^^^ keyword.declaration.async.swift
//                  ^^^^^^ keyword.declaration.throws.swift
//                        ^^^^^^^^^ meta.throws.swift
//                                  ^^ punctuation.separator.annotation.return-arrow.swift - meta.throws
    throw .elapsed
//  ^^^^^ keyword.control.flow.throw.swift
  }
  func recover() async -> Int {
    (try? await read()) ?? 0
//   ^^^ keyword.control.exception.try.optional.swift
//        ^^^^^ keyword.control.flow.await.swift
  }
  func concurrentRead() async throws {
    async let pending = read()
//  ^^^^^ keyword.declaration.async.swift
//        ^^^ keyword.declaration.let.swift
//            ^^^^^^^ variable.other.constant.swift
    _ = try await pending
  }
  func receive<S: AsyncSequence>(_ messages: S) async throws {
    for try await message in messages {
//  ^^^ keyword.control.loop.for.swift
//      ^^^ keyword.control.exception.try.swift
//          ^^^^^ keyword.control.flow.await.swift
//                        ^^ keyword.control.loop.in.swift
      _ = message
    }
  }
  func retry(_ action: () throws -> Int) rethrows -> Int {
//                                       ^^^^^^^^ keyword.declaration.rethrows.swift
    try action()
//  ^^^ keyword.control.exception.try.swift
  }
