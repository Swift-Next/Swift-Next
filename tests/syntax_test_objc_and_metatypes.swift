// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  import Foundation
  protocol Token {}
  let protocolMetatype: Token.Protocol = Token.self
//                            ^^^^^^^^ storage.type.metatype.protocol - invalid
//                           ^ punctuation.accessor.dot - invalid
  let typeMetatype: Int.Type = Int.self
//                      ^^^^ storage.type.metatype.type - invalid

  final class Box: NSObject {
    @objc dynamic var auditScore: Int = 1
    @objc(doThing:) func doThing(_ value: Int) {}
//   ^^^^ support.function.annotation - invalid
//        ^^^^^^^^ meta.annotation.parameters - invalid
//                       ^^^^^^^ entity.name.function - meta.annotation.parameters - invalid
    @objc func plain() {}
//   ^^^^ support.function.annotation - invalid
//             ^^^^^ entity.name.function - meta.annotation.parameters - invalid
  }
  let getter = #selector(getter: Box.auditScore)
//              ^^^^^^^^ meta.preprocessor keyword.other.preprocessor - invalid
//                       ^^^^^^ variable.parameter - invalid
  let path = #keyPath(Box.auditScore)
//            ^^^^^^^ meta.preprocessor keyword.other.preprocessor - invalid
  var score: Int! = 1
//              ^ keyword.operator.implicitly-unwrapped-optional - invalid
