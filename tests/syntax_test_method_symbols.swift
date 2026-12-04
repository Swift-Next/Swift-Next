// SYNTAX TEST partial-symbols "Packages/Swift Next/Swift.sublime-syntax"

  struct Worker {
      func combineReadings(_ x: Int, with y: Int) -> Int { x + y }
      func map<T>(_ x: T) -> T { x }
  }
  let worker = Worker()
  let method = worker.combineReadings(_:with:)
//                    ^^^^^^^^^^^^^^^ variable.function - entity.name.function - invalid
//                                    ^ variable.parameter - invalid
//                                      ^^^^ variable.parameter - keyword - invalid
//                    @@@@@@@@@@@@@@@@@@@@@@@@ none
  let id: (Int) -> Int = worker.map(_:)
//                              ^^^ variable.function - entity.name.function - invalid, support.function - entity.name.function - invalid
//                                  ^ variable.parameter - invalid
//                              @@@@@@@ none
  let answer = method(1, 2)
//             ^^^^^^ variable.function - entity.name.function - invalid
//             @@@@@@@@@@@@ none

  protocol Device { func reset() }
//         ^^^^^^ entity.name.protocol - invalid
//         @@@@@@ global-definition
  actor Manager {
//      ^^^^^^^ entity.name.actor - invalid
//      @@@@@@@ global-definition
      subscript(_ value: Int) -> Int { get { value } }
//    ^^^^^^^^^ keyword.declaration.subscript - invalid
//    @@@@@@@@@@@@@@@@@@@@@@@ global-definition
      nonisolated func reset() {}
  }
  extension Manager: Device {}
//          ^^^^^^^ entity.name.x.extension - invalid
//          @@@@@@@ global-definition
//                   ^^^^^^ - entity.name.protocol - invalid
  typealias Current = Manager
//          ^^^^^^^ entity.name.typealias - invalid
//          @@@@@@@ global-definition
//                    ^^^^^^^ - entity.name.actor - invalid
  enum Switch { case off, on }
//     ^^^^^^ entity.name.enum - invalid
//     @@@@@@ global-definition

  struct Cache {
      static let answer: Int = {
//               @@@@@@ local-definition
          let scratchValue = 21
//            ^^^^^^^^^^^^ meta.block variable.other.constant
//            @@@@@@@@@@@@ none
          return scratchValue * 2
      }()
      static let stableValue = 42
//               @@@@@@@@@@@ local-definition
  }
