// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  final class Queue {
      let count: Int = 3
      func work() -> () -> Int {
          { [weak self] in
//           ^^^^ storage.modifier.weak - invalid
//                      ^^ keyword.other.closure-signature-in - invalid
              guard let self else { return 0 }
//                  ^^^ keyword.declaration.let - invalid
//                      ^^^^ variable.other.constant - invalid
              return self.count
//                   ^^^^ variable.language - invalid
          }
      }
  }
