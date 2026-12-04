// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  func relay(isolation: isolated (any Actor)? = #isolation, file: String = #filePath) -> String {
//           ^^^^^^^^^ variable.parameter.external-parameter-name - invalid
//                      ^^^^^^^^ storage.modifier.actor-isolation.isolated - invalid
//                                ^^^ storage.modifier.existential - invalid
//                                          ^ keyword.operator.optional - keyword.operator.ternary-conditional - invalid
//                                               ^^^^^^^^^ meta.preprocessor keyword.other.preprocessor - variable.parameter - invalid
//                                                                          ^^^^^^^^ meta.preprocessor keyword.other.preprocessor - invalid
      file
  }
  func use() -> String { relay() }
//                       ^^^^^ variable.function - entity.name.function - meta.preprocessor - invalid
