// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  struct Job { func run() -> Int { 1 } }
//                  ^^^ entity.name.function - invalid
  func execute(_ job: Job) -> Int { job.run /* log */ () }
//                                     ^ punctuation.accessor.dot - invalid
//                                      ^^^ variable.function - entity.name.function - invalid
//                                             ^^^ comment.block - invalid
//                                                    ^^ - comment - invalid
