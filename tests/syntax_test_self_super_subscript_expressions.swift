// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  class Base {
      subscript(_ index: Int) -> Int { index }
  }
  class Derived: Base {
      override subscript(_ index: Int) -> Int { super[index] + 1 }
//                                              ^^^^^ variable.language - storage.type - invalid
//                                                   ^ punctuation.section.brackets.begin - invalid
//                                                         ^ punctuation.section.brackets.end - invalid
      func local(_ index: Int) -> Int { self[index] }
//                                      ^^^^ variable.language - storage.type - invalid
//                                          ^ punctuation.section.brackets.begin - invalid
//                                                ^ punctuation.section.brackets.end - invalid
  }
