// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  struct Container<T> {}
  typealias Named = Container<Int /* payload */>
//                           ^ punctuation.definition.generic.begin - keyword.operator.comparison - invalid
//                            ^^^ meta.generic support.type.struct.standard-library - invalid
//                                   ^^^^^^^ comment.block - invalid
//                                             ^ punctuation.definition.generic.end - keyword.operator.comparison - invalid
  let value = Container<Int /* payload */>()
//                     ^ punctuation.definition.generic.begin - keyword.operator.comparison - invalid
//                      ^^^ meta.generic support.type.struct.standard-library - invalid
//                             ^^^^^^^ comment.block - invalid
//                                       ^ punctuation.definition.generic.end - keyword.operator.comparison - invalid
  let ordinary = 1 < 3
//                 ^ keyword.operator.comparison - meta.generic - invalid
