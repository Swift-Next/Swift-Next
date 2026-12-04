// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  func total(_ xs: [Int]) -> Int {
      var sum = 0
      for (index, value) in xs.enumerated() where value > 0 {
//    ^^^ keyword.control.loop.for - invalid
//         ^^^^^ variable.other - variable.parameter - invalid
//                ^^^^^ variable.other - variable.parameter - invalid
//                       ^^ keyword.control.loop.in - invalid
//                                          ^^^^^ keyword.control.conditional.where - invalid
//                                                      ^ keyword.operator.comparison - meta.generic - invalid
          sum += index + value
      }
      for item in xs { sum += item }
//        ^^^^ variable.other - variable.parameter - invalid
//             ^^ keyword.control.loop.in - invalid
      return sum
  }

  func sumIncremented(_ values: [Int]) -> Int {
      var result = 0
      for
//    ^^^ keyword.control.loop.for
          var item in values {
//        ^^^ keyword.declaration.var - invalid
//            ^^^^ variable.other - variable.other.constant - variable.parameter - invalid
//                 ^^ keyword.control.loop.in - invalid
              item += 1; result += item
      }
      return result
  }
