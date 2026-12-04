// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  package struct Cursor {
      package private(set) var index: Int = 0
//    ^^^^^^^ storage.modifier.access-level.package - invalid
//            ^^^^^^^ storage.modifier.access-level.private
//                    ^^^ variable.parameter.setter-access-level - keyword.declaration.set
      package nonisolated(unsafe) static var scratch = 0
//    ^^^^^^^ storage.modifier.access-level.package - invalid
      package mutating func advance() { index += 1 }
//    ^^^^^^^ storage.modifier.access-level.package - invalid
//            ^^^^^^^^ storage.modifier.mutation.mutating - invalid
//                          ^^^^^^^ entity.name.function - invalid
  }
  package class Base { package func tick() {} }
  package final class Derived: Base {
//^^^^^^^ storage.modifier.access-level.package - invalid
//        ^^^^^ storage.modifier.final - invalid
      package override func tick() {}
//    ^^^^^^^ storage.modifier.access-level.package - invalid
//            ^^^^^^^^ storage.modifier.override - invalid
  }
  let package = 7
//    ^^^^^^^ variable.other.constant - storage.modifier.access-level - invalid

  package extension Cursor {
//^^^^^^^ storage.modifier.access-level.package - invalid
//        ^^^^^^^^^ keyword.declaration.extension
      func checkpoint() -> Int { index }
  }
