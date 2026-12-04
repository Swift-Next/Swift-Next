// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  let consonants = /[a-z&&[^aeiou]]+/
//                        ^ punctuation.definition.character-class.begin - invalid
//                          ^^^^^ string.regexp constant.other.character-class - invalid
//                                 ^ string.regexp keyword.operator.quantifier - constant.other.character-class - invalid
  let setThenText = /[[ab]c]d/
//                    ^ punctuation.definition.character-class.begin - invalid
//                     ^^ string.regexp constant.other.character-class - invalid
//                       ^ punctuation.definition.character-class.end - invalid
//                        ^ string.regexp constant.other.character-class - punctuation.definition.character-class - invalid
//                         ^ punctuation.definition.character-class.end - invalid
//                          ^ string.regexp - constant.other.character-class - invalid
//                           ^ punctuation.definition.string.end - constant.other.character-class - invalid
  let afterSet = 12 / 3
//                  ^ keyword.operator.arithmetic - string.regexp - invalid
