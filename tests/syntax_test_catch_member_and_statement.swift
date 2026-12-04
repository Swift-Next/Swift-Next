// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  struct Stream {
      func `catch`(_ fallback: (Int) -> Int) -> Int { fallback(1) }
//         ^^^^^^^ entity.name.function - keyword.control.exception - invalid
  }
  func resume(_ source: Stream) -> Int {
      source.catch { code in code + 1 }
//          ^ punctuation.accessor.dot - invalid
//           ^^^^^ variable.function - keyword.control.exception - entity.name.function - invalid
//                        ^^ keyword.other.closure-signature-in - invalid
  }
  func control(_ work: () throws -> Int) -> Int {
      do { return try work() } catch { return 0 }
//    ^^ keyword.control.flow.do - invalid
//                             ^^^^^ keyword.control.exception.catch - variable.function - invalid
//                                     ^^^^^^ keyword.control.flow.return - invalid
  }

  struct Pipeline {
      func `catch`(_ handler: () -> Int) -> Int { handler() }
  }
  func mutableResult() -> Int {
      var result = Pipeline().catch { 3 }
//                            ^^^^^ variable.function - keyword.control.exception - invalid
      result += 1
      return result
  }

  struct PipelineState { let `catch` = 2 }
  struct ObservedPipeline {
      var watched = PipelineState().catch {
//                                  ^^^^^ variable.other.member - variable.function - keyword.control.exception - invalid
          didSet { _ = watched }
//        ^^^^^^ keyword.declaration.didSet - variable.function - invalid
      }
  }
