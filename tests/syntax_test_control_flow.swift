// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  enum Signal { case reading(Int), done }
  enum Problem: Error { case unavailable }

  func total(_ signals: [Signal], limit: Int?) -> Int {
    guard let limit, limit > 0 else { return 0 }
//  ^^^^^ keyword.control.conditional.guard.swift
//        ^^^ keyword.declaration.let.swift
//                             ^^^^ keyword.control.conditional.else.swift
//                                    ^^^^^^ keyword.control.flow.return.swift
    var sum = 0
    next: for case let .reading(value) in signals where value > 0 {
//      ^ punctuation.separator.labeled-statement.swift
//        ^^^ keyword.control.loop.for.swift
//            ^^^^ keyword.control.conditional.case.swift
//                      ^^^^^^^ - entity.name.function
//                              ^^^^^ variable.other - variable.parameter
//                                     ^^ keyword.control.loop.in.swift - keyword.other.closure-signature-in
//                                                ^^^^^ keyword.control.conditional.where.swift
      if sum > limit { break next }
//    ^^ keyword.control.conditional.if.swift
//                     ^^^^^ keyword.control.flow.break.swift
      else if sum == limit { continue next }
//    ^^^^^^^ keyword.control.conditional.elseif.swift
//                           ^^^^^^^^ keyword.control.flow.continue.swift
      sum += value
    }
    return sum
  }

  func describe(_ signal: Signal, fallback: Any) -> String {
    switch signal {
//  ^^^^^^ keyword.control.conditional.switch.swift
    case let .reading(value) where value > 0:
//  ^^^^ meta.switch.swift keyword.control.conditional.case.swift
//       ^^^ meta.switch.swift keyword.declaration.let.swift
//            ^^^^^^^ meta.switch.swift - entity.name.function
//                    ^^^^^ meta.switch.swift variable.other - variable.parameter
//                           ^^^^^ keyword.control.conditional.where.swift
//                                          ^ punctuation.separator.swift
      return "positive"
    case .reading(0):
      fallthrough
//    ^^^^^^^^^^^ keyword.control.flow.fallthrough.swift
    case .done, .reading:
//        ^^^^ meta.switch.swift constant.other.swift - entity.name.function
      if let text = fallback as? String { return text }
//                           ^^ keyword.operator.word.type-casting.as.optional.swift
      return "done"
    }
  }

  func loops(_ input: [Int?]) -> Int {
    var sum = 0
    for case let value? in input {
//               ^^^^^ variable.other - keyword
//                    ^ keyword.operator.optional.swift
      sum += value
    }
    for each in [1] { sum += each }
//      ^^^^ - storage.modifier.pack
    for sending in [2] { sum += sending }
//      ^^^^^^^ - storage.modifier.sending
    while sum > 9 { sum -= 2 }
//  ^^^^^ keyword.control.loop.while.swift
    repeat { sum += 1 } while sum < 0
//  ^^^^^^ keyword.control.loop.repeat.swift - keyword.operator.pack-expansion
//                      ^^^^^ keyword.control.loop.while.swift
    return sum
  }

  func attempt(_ operation: () throws -> Int) -> Int {
    do {
      defer { _ = 1 }
//    ^^^^^ keyword.control.flow.defer.swift
      return try operation()
//           ^^^ keyword.control.exception.try.swift
    } catch Problem.unavailable {
//    ^^^^^ keyword.control.exception.catch.swift
      return (try? operation()) ?? 0
//            ^^^ keyword.control.exception.try.optional.swift
    } catch {
      return 0
    }
  }

  func contextual(_ subject: Any, _ condition: Bool) -> Int {
    let fromIf = if condition { 1 } else { 2 }
//               ^^ keyword.control.conditional.if.swift - keyword.control.preprocessor
    let fromSwitch = switch subject {
//                   ^^^^^^ keyword.control.conditional.switch.swift
    case let number as Int: number
//                  ^^ keyword.operator.word.type-casting.as.swift
    default: 0
//  ^^^^^^^ keyword.control.conditional.default.swift
    }
    let isText = subject is String
//                       ^^ keyword.operator.word.type-casting.is.swift - string.quoted
    return isText ? fromIf : fromSwitch
  }
