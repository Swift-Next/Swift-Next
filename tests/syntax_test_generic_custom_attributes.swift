// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  @propertyWrapper struct Limit<T: Comparable> {
      var wrappedValue: T
      init(wrappedValue: T, cap: T) { self.wrappedValue = min(wrappedValue, cap) }
  }
  struct Policy {
      @Limit<Int>(cap: 5) var count = 7
//     ^^^^^ meta.annotation.identifier variable.function.annotation - invalid
//          ^ punctuation.definition.generic.begin - keyword.operator.comparison - invalid
//           ^^^ meta.generic support.type.struct.standard-library - invalid
//              ^ punctuation.definition.generic.end - keyword.operator.comparison - invalid
//                ^^^ meta.annotation.parameters variable.parameter - invalid
//                     ^ meta.annotation.parameters constant.numeric - invalid
//                        ^^^ keyword.declaration.var - meta.annotation.parameters - meta.generic - invalid
//                            ^^^^^ variable.other - meta.annotation.parameters - meta.generic - invalid
      var afterCount: Int { count }
//        ^^^^^^^^^^ variable.other - meta.annotation.parameters - meta.generic - invalid
  }
