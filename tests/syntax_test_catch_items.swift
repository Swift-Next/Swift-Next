// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  enum Fault: Error { case code(Int), expired, unavailable }
  func lookup(_ work: () throws -> Int) -> Int {
      do { return try work() }
      catch Fault.code(let n) where n > 0 { return n }
//    ^^^^^ keyword.control.exception.catch - invalid
//                ^^^^ - entity.name.function - invalid
//                     ^^^ keyword.declaration.let - invalid
//                         ^ variable.other - variable.parameter - invalid
//                            ^^^^^ keyword.control.conditional.where - invalid
//                                    ^ keyword.operator.comparison - punctuation.definition.generic.end - invalid
//                                          ^^^^^^ keyword.control.flow.return - meta.generic.where-clause - invalid
      catch Fault.expired, Fault.unavailable { return -1 }
//                       ^ punctuation.separator.continuation - invalid
//                               ^^^^^^^^^^^ - keyword.declaration - entity.name.function - invalid
//                                             ^^^^^^ keyword.control.flow.return - invalid
      catch { return 0 }
//    ^^^^^ keyword.control.exception.catch - invalid
  }

  import Foundation
  func classify(_ style: DateFormatter.Style) -> Int {
      switch style {
      case .none, .short, .medium, .long, .full: return 1
      @unknown default: return 0
//     ^^^^^^^ meta.annotation.identifier - invalid
//             ^^^^^^^ meta.switch keyword.control.conditional.default - invalid
//                      ^^^^^^ keyword.control.flow.return - meta.annotation - invalid
      }
  }
