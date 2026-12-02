// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  @propertyWrapper
//^ punctuation.definition.annotation.swift
// ^^^^^^^^^^^^^^^ meta.annotation.identifier.swift support.function.annotation.swift
  struct Clamped {
    var wrappedValue: Int
    var projectedValue: Int { wrappedValue }
  }
  struct Meter {
    @Clamped var level = 10
//   ^^^^^^^ meta.annotation.identifier.swift variable.function.annotation.swift
    func projected() -> Int { $level }
//                            ^ keyword.operator.property-wrapper-projection.swift
  }

  @available(visionOS 2.0, macOS 15.2, *)
// ^^^^^^^^^ meta.annotation.identifier.swift support.function.swift
//           ^^^^^^^^ constant.language.preprocessor.platform-name.swift
//                    ^^^ constant.numeric.value.swift, punctuation.separator.decimal.swift
//                                     ^ constant.language.preprocessor.wildcard.swift
  @available(macOS, deprecated: 16.0, message: "Use current")
//                  ^^^^^^^^^^ variable.parameter.swift
//                                    ^^^^^^^ variable.parameter.swift
  func compatibility() {
    if #available(macOS 15.2, *) {}
//     ^ punctuation.definition.preprocessor.swift
//      ^^^^^^^^^ keyword.other.preprocessor.availability.swift - meta.annotation.identifier
    if #unavailable(visionOS 2.0) {}
//      ^^^^^^^^^^^ keyword.other.preprocessor.availability.swift
    let location = (#fileID, #line, #function)
//                   ^^^^^^ meta.preprocessor.swift keyword.other.preprocessor.swift
//                            ^^^^ meta.preprocessor.swift keyword.other.preprocessor.swift
//                                   ^^^^^^^^ meta.preprocessor.swift keyword.other.preprocessor.swift
    _ = location
  }

  @freestanding(expression)
// ^^^^^^^^^^^^ meta.annotation.identifier.swift support.function.annotation.swift
//              ^^^^^^^^^^ meta.annotation.parameters.swift constant.language.attribute-option.swift
  macro text<T>(_ value: T) -> String = #externalMacro(module: "Plugins", type: "TextMacro")
//^^^^^ keyword.declaration.macro.swift
//      ^^^^ meta.function.macro.swift entity.name.function.swift
//                                       ^^^^^^^^^^^^^ support.function - entity.name.function
//                                                              ^^^^^^^ string.quoted.double.swift
  @attached(member, names: named(make), prefixed(_))
// ^^^^^^^^ meta.annotation.identifier.swift support.function.annotation.swift
//          ^^^^^^ meta.annotation.parameters.swift constant.language.attribute-option.swift
//                  ^^^^^ meta.annotation.parameters.swift variable.parameter.swift
//                         ^^^^^ meta.annotation.parameters.swift constant.language.attribute-option.swift
  macro MemberFactory() = #externalMacro(module: "Plugins", type: "MemberFactoryMacro")
  let expanded = #text(1 + 2)
//               ^ punctuation.definition.annotation.swift
//                ^^^^ variable.function - entity.name.function
//                       ^ keyword.operator.arithmetic.swift - meta.annotation.parameters
  let qualified = #Fixture::text(1)
//                 ^^^^^^^ support.module.swift - entity.name.function
//                        ^^ punctuation.accessor.module.swift
//                          ^^^^ variable.function - entity.name.function
  let expandedCount = #text(1).count
//                            ^ punctuation.accessor.dot.swift - punctuation.accessor.module
//                             ^^^^^ - entity.name.function.macro

  @c(swift_fixture_entry) @implementation
// ^ meta.annotation.identifier.swift support.function.annotation.swift
//   ^^^^^^^^^^^^^^^^^^^ meta.annotation.parameters.swift
//                         ^^^^^^^^^^^^^^ meta.annotation.identifier.swift support.function.annotation.swift
  public func cEntry(_ input: Int32) -> Int32 { input }
//            ^^^^^^ entity.name.function.swift - meta.annotation.parameters

  #if os(macOS) && canImport(Foundation)
//^ punctuation.definition.preprocessor.swift
// ^^ keyword.control.preprocessor.conditional.if.swift
//    ^^ support.function.preprocessor.platform-condition.swift
//       ^^^^^ constant.language.preprocessor.operating-system.swift
//              ^^ keyword.operator.logical.swift
//                           ^^^^^^^^^^ support.module.swift
  let configuredPlatform = 1
//    ^^^^^^^^^^^^^^^^^^ variable.other.constant.swift
  #elseif arch(arm64) || targetEnvironment(simulator)
// ^^^^^^ keyword.control.preprocessor.conditional.elseif.swift
//             ^^^^^ constant.language.preprocessor.architecture.swift
//                                         ^^^^^^^^^ constant.language.preprocessor.environment.swift
  let configuredPlatform = 2
  #else
// ^^^^ keyword.control.preprocessor.conditional.else.swift
  let configuredPlatform = 3
  #endif
// ^^^^^ keyword.control.preprocessor.conditional.end.swift
  let afterConditional = 4
//    ^^^^^^^^^^^^^^^^ variable.other.constant.swift - meta.preprocessor

  #if hasFeature(StrictConcurrency) && compiler(>=6.4)
//    ^^^^^^^^^^ support.function.preprocessor.platform-condition.swift
//                                     ^^^^^^^^ support.function.preprocessor.platform-condition.swift
//                                              ^^ keyword.operator.comparison.swift
  let versionCondition = true
  #endif
  #sourceLocation(file: "virtual.swift", line: 100)
// ^^^^^^^^^^^^^^ keyword.other.preprocessor.swift
//                       ^^^^^^^^^^^^^ string.quoted.double.swift
  #sourceLocation()
  let afterDirective = 4
//    ^^^^^^^^^^^^^^ variable.other.constant.swift - meta.preprocessor
