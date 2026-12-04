// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  import typealias Swift.Void
//       ^^^^^^^^^ meta.import keyword.declaration.typealias - invalid
//                 ^^^^^ meta.import support.module - invalid
//                      ^ meta.import punctuation.accessor.dot - invalid
  import class Foundation.NSObject
//       ^^^^^ meta.import keyword.declaration.class - invalid
  import enum Swift.Optional
//       ^^^^ meta.import keyword.declaration.enum - invalid
  import protocol Swift.Equatable
//       ^^^^^^^^ meta.import keyword.declaration.protocol - invalid
  import let Foundation.NSNotFound
//       ^^^ meta.import keyword.declaration.let - invalid
  import var Darwin.errno
//       ^^^ meta.import keyword.declaration.var - invalid
  import func Swift.min
//       ^^^^ meta.import keyword.declaration.function - invalid
