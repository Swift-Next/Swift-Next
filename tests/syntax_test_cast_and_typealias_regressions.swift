// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"
func check(_ value: Any, _ enabled: Bool) -> Bool {
  value is Array<Int> && enabled
//              ^ punctuation.definition.generic.begin.swift
//                  ^ punctuation.definition.generic.end.swift
//                    ^^ keyword.operator.logical.swift - meta.generic
}
func increment() -> Int { 1 }
func sum(_ total: Int) -> Int {
  total as Int + increment()
//             ^ keyword.operator.arithmetic.swift
//               ^^^^^^^^^ variable.function.swift
}

typealias Lookup<Key> = Dictionary<Key, Int> where Key: Hashable
//                                           ^^^^^ keyword.control.conditional.where.swift
//                                                      ^^^^^^^^ meta.generic.where-clause.swift
