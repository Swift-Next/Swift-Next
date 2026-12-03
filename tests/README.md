# Swift 6.4 syntax tests

These are native Sublime Text scope and symbol fixtures for
`Packages/Swift Next/Swift.sublime-syntax`. The grammar uses version 2 and includes
the package's `source.swift.standard-library` resource. Each fixture checks
selected tokens in its own source; symbol assertions use `partial-symbols`
to name the definitions and ordinary uses under test. Fixture headers select
the syntax explicitly.

The language baseline is Swift **6.4.3**. Cases are written against the pinned
compiler and SwiftSyntax parser sources, the Swift 6.4 release notes, and the
Swift language reference. Expected editor scopes follow Sublime's scope
conventions and this package's symbol preferences.

- [Swift release registry](https://www.swift.org/api/v1/install/releases.json)
- [Swift 6.4 release notes](https://www.swift.org/blog/swift-6.4-released/)
- [Swift compiler parser corpus, 6.4.3](https://github.com/swiftlang/swift/tree/51bb1b87378c36f0b1dc9cfbb5491d6bb4af3ac2/test/Parse)
- [SwiftSyntax parser corpus, 6.4.3](https://github.com/swiftlang/swift-syntax/tree/050f1a346fbbac0ca2cfb15a95274f7bd1cf0ccf/Tests/SwiftParserTest)
- [Swift lexical structure](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/lexicalstructure/)
- [Swift formal grammar](https://docs.swift.org/latest/documentation/the-swift-programming-language/summaryofthegrammar/)
- [Sublime syntax tests](https://www.sublimetext.com/docs/syntax.html#testing) and [scope naming](https://www.sublimetext.com/docs/scope_naming.html)

## Coverage

The fixture names below omit the shared `syntax_test_` prefix and `.swift`
extension. Upstream paths refer to the pinned parser corpora above.

| Fixture | Parser cases and expected editor roles | Source |
| --- | --- | --- |
| `lexical` | Doc, line and recursive block comments; escaped and Unicode identifiers; contextual words as bindings; integer bases, decimal and hexadecimal exponents, signed operator, range and tuple-dot boundaries. | SwiftSyntax `LexerTests.swift`, `translated/EscapedIdentifiersTests.swift` |
| `strings` | Quoted and multiline literal delimiters, escapes, interpolation entry and exit, nesting with different hash counts, and the first declaration after a literal. | SwiftSyntax `translated/MultilineStringTests.swift`, `translated/RawStringTests.swift` |
| `declarations` | Kind-qualified import, protocol and associated type, generic struct and extension, failable initializer, indirect enum case, class and actor, property accessors and observers, subscript, function labels and variadic parameter, precedence and operators. Function and type definitions, local symbols, and ordinary uses exercise the package's symbol selectors. | SwiftSyntax `DeclarationTests.swift` |
| `types` | Constraints and `where`, tuple, array and dictionary forms, nested generics, opaque and existential types, metatype and `Self`, attributed and typed-throwing function types, parameter packs and value generic arguments and parameters. The comparison after generics checks scope resumption. | SwiftSyntax `SomeAnyTypeTests.swift`, `ValueGenericsTests.swift`, `VariadicGenericsTests.swift`, `translated/GenericDisambiguationTests.swift`; compiler `typed_throws.swift`, `type_parameter_packs.swift` |
| `expressions` | Collection, tuple and key path punctuation, optional chain and coalescing, arithmetic and comparisons, explicit and shorthand closure parameters, trailing closures, bare and extended regex delimiters, character classes, quantifiers, and division and regex boundaries in arguments, returns, and expression patterns. | SwiftSyntax `ExpressionTests.swift`, `RegexLiteralTests.swift`, `translated/ForwardSlashRegexTests.swift` |
| `control_flow` | Optional binding and optional patterns, guarded and labeled loops, contextual names, switch case/default and enum pattern roles, casts, branches and switch expressions, loops, catches, and flow operators. | SwiftSyntax `PatternTests.swift`, `StatementTests.swift`, `translated/IfconfigExprTests.swift` |
| `directives` | Built-in and custom attributes, property-wrapper projection, availability, source literals and source location, conditional branches and predicates, C interoperability attributes, macro declarations and expansions qualified by a module selector. Expansion names have a use-site role. | SwiftSyntax `DeclarationTests.swift`, `translated/IfconfigExprTests.swift`; compiler `macro_decl.swift`, `macro_expr.swift` |
| `ownership_concurrency` | Suppressed conformance, borrowing/consuming modifiers on nominal, tuple and array forms, calls and contextual lookalikes, `inout`, consume and copy expressions, sending, isolation, distributed actors and methods, safety boundaries, concurrent functions, async bindings and iteration, typed throws and rethrows. | SwiftSyntax `DeclarationTests.swift`, `TypeTests.swift`; compiler `typed_throws.swift` |
| `swift_6_4` | Qualified module names and dot contrast, optional `some`/`any`, `@diagnose`, stable borrow/mutate accessors, async calls in defer, `~Sendable`, associated type defaults with suppressed constraints, array and dictionary expressions followed by trailing closures, and selected standard-library names. | SwiftSyntax `DeclarationTests.swift`, `SomeAnyTypeTests.swift`, `translated/ModuleSelectorTests.swift`; compiler `module_selector.swift`, `diagnose_attribute.swift`, `borrow_and_mutate_accessors.swift` |
| `cast_and_typealias_regressions` | Generic delimiters after `is` before a logical operator, expression operator and call scopes after `as`, and the trailing `where` constraint on a generic type alias. | Independent review witnesses checked with the pinned SwiftSyntax parser and the Swift compiler |
| `initializer_calls` | Initializer declaration, initializer reference with argument labels, explicit and inferred `.init` calls, and direct construction. The declaration appears in the symbol index. The three `.init` uses must not create entries. | Swift formal grammar, initializer expression; independent review |
| `regex_conditional_patterns` | Bare regex in `if case`, `guard case`, `while case`, and `switch case`. Subsequent control-flow tokens and division establish the literal boundary. | Swift formal grammar, lexical structure and case conditions; restores the earlier `if case` witness |
| `protocol_members` | Property, method, initializer, subscript, associated type, and type alias members inside a protocol declaration. | Swift formal grammar, protocol member declarations |
| `declaration_variants` | Enum cases with raw values, prefix and postfix operators, and compact and spaced setter access restrictions. | Swift formal grammar, enum declarations, operator declarations, and access-level modifiers |
| `statement_labels` | Labeled `if`, `switch`, `do`, `while`, and `repeat` statements and a `switch` case colon. | Swift formal grammar, labeled statements |
| `expression_variants` | Weak and unowned captures, optional and subscript key paths, superclass member uses, and a trailing-closure call with and without parentheses. | Swift formal grammar, closure, key-path, superclass, and call expressions |
| `objc_and_metatypes` | `@objc` with and without selector arguments, `#selector`, `#keyPath`, `.Type`, `.Protocol`, and `Int!`. | Swift formal grammar, attributes, selector and key-path-string expressions, and types; restores the earlier `@objc` witnesses |
| `member_contexts` | Overridable class members, adjacent enum members, contextual names, and escaped keyword member references. | Swift formal grammar, declaration modifiers and explicit member expressions |
| `call_contexts` | Subscript versus call, shorthand closure arguments in nested expressions, and keyword argument labels. | Swift formal grammar, postfix and closure expressions |
| `type_boundaries` | Multiline aliases, existential composition, optional attributed function types, and nested optionality. | Swift formal grammar, type alias declarations and types |
| `operand_boundaries` | Nested tuple selectors, regex right operands of nil coalescing and custom operators, and division. | Swift formal grammar, explicit member and binary expressions |
| `statement_boundaries` | Semicolon after an import, conditional compilation inside a switch, and nested labeled statements. | Swift formal grammar, import declarations, compiler control, and labeled statements |
| `binding_names` | Nested tuple bindings and backticked names, including text that would otherwise start a comment. | Swift formal grammar, patterns and lexical structure; pinned SwiftSyntax raw identifier parsing |
| `recovery_array_type`, `recovery_availability` | Missing array bracket or availability parenthesis, followed by valid declarations that Xcode recognizes in its recovery parse. | SwiftSyntax 6.4.3 diagnostics and Xcode Swift 6.4.2 recovery tree |
| `condition_lists` | Mixed `guard` and `if` condition lists, optional and mutable bindings, associated-value labels, wildcard, comparison and open-ended switch pattern. | Swift formal grammar, conditions and patterns |
| `catch_items` | Catch binding and guard, comma-separated alternatives, catch-all, and `@unknown default` in a switch. | Swift formal grammar, catch and switch statements |
| `closure_signature` | Attributed capture list, typed closure parameter, async and typed throws, arrow and body boundary, and a result-builder call. | Swift formal grammar, closures, types, and attributes |
| `postfix_directives` | Conditional-compilation branches in a postfix member chain, including scope exit at the following member. | Swift formal grammar, postfix expressions and compiler control |
| `method_symbols` | Ordinary and generic method references with labels, no false symbols at use sites, and indexed protocol, actor, subscript, extension, typealias, and enum declarations. | Swift formal grammar, explicit member expressions and declarations; Swift package symbol preferences |
| `import_kinds` | All seven explicit import kinds in addition to the `struct` form covered elsewhere. | Swift formal grammar, import declarations |
| `interface_declarations` | Emitted `.swiftinterface` declarations without bodies, adjacent attributes, generic names, subscript, and qualified `Swift::Int`. | Xcode Swift 6.4.2, library evolution enabled |
| `force_forms_and_ranges` | Effectful protocol getter, `init!`, `as!`, `try!`, and left- and right-open range operators. | Swift formal grammar, declarations, expressions, and operators |
| `lexical_and_operators` | A Unicode postfix operator and a decomposed identifier with a combining mark. | Swift formal grammar, lexical structure |
| `versioned_declarations` | `::` in a scoped import and in type and function references, `@diagnose` warning and error, enum-case attribute, and negative value-generic arguments and requirements. | Swift formal grammar, declarations and generics; SE-0491 and SE-0522 |
| `recovery_call`, `recovery_case`, `recovery_method` | The next function stays a declaration and indexed symbol after an unclosed call, a missing switch-case colon, or a missing method parameter delimiter. | SwiftSyntax 6.4.3 diagnostics and Xcode Swift 6.4.2 recovery tree |
| `recovery` | Unterminated plain and raw strings, invalid escapes, same-line multiline delimiters, bad radix digits, and missing parameter commas and generic angles. Subsequent declarations check recovery at each boundary. | SwiftSyntax `DeclarationTests.swift`, `LexerTests.swift`, `translated/StringLiteralEofTests.swift`, `translated/RecoveryTests.swift` |

The latest cases correspond to [SE-0491](https://github.com/swiftlang/swift-evolution/blob/main/proposals/0491-module-selectors.md),
[SE-0493](https://github.com/swiftlang/swift-evolution/blob/main/proposals/0493-defer-async.md),
[SE-0503](https://github.com/swiftlang/swift-evolution/blob/main/proposals/0503-suppressed-associated-types.md),
[SE-0507](https://github.com/swiftlang/swift-evolution/blob/main/proposals/0507-borrow-accessors.md),
[SE-0508](https://github.com/swiftlang/swift-evolution/blob/main/proposals/0508-array-expression-trailing-closures.md),
[SE-0518](https://github.com/swiftlang/swift-evolution/blob/main/proposals/0518-tilde-sendable.md),
[SE-0521](https://github.com/swiftlang/swift-evolution/blob/main/proposals/0521-improved-optional-opaque-and-any.md), and
[SE-0522](https://github.com/swiftlang/swift-evolution/blob/main/proposals/0522-source-warning-control.md).

## Verification

1. Place the checkout at `Packages/Swift Next` in Sublime Text 4. Open
   `Swift.sublime-syntax`, select **Tools → Build System → Syntax Tests**, and
   run **Build**. CI uses the native syntax-test action on stable and
   development builds.
2. Run **Build With… → Regex Compatibility** for both `Swift.sublime-syntax`
   and `Standard Library/Swift - Standard Library.sublime-syntax`. Each
   resource should report zero incompatible patterns. The repository's
   supplementary validator runs with `ruby utils/test_check_syntax.rb` and
   `ruby utils/check_syntax.rb`.

The original ten positive sources were parsed in Swift 6 mode by Xcode's Swift 6.4.2
frontend and the exact pinned SwiftSyntax parser. When repeating the parser
check, omit assertion comments and parse files individually with
`swiftc -frontend -parse -swift-version 6 -package-name Fixture <file>`.
Both parsers diagnose the recovery fixture. The compiler parse tree records all eight
recovery sentinels as declarations.
Module resolution, type checking, macro execution, and availability checks
are compiler responsibilities beyond the fixture contract. Experimental
`yielding borrow` and `yielding mutate` require a feature flag and are outside
the stable corpus.

The seven follow-up fixtures also pass the pinned SwiftSyntax parser and
`swiftc -typecheck -warnings-as-errors -swift-version 6 -package-name Fixture`
with Xcode's Swift 6.4.2. Run the compiler on each fixture independently.

### Original native baseline

Sublime Text build 4214 ran 480 assertions across 11 fixtures against grammar
commit `6729659e17649611e2bd6aee8bc6dc038a345d1e` in an isolated package
snapshot. 454 passed and 26 reported scope mismatches. Both grammar resources reported
zero incompatible regex patterns.

| Fixture | Passed | Failed | Observed scope gaps |
| --- | ---: | ---: | --- |
| `lexical` | 30 | 7 | Inline code in a one-line doc block, nested block comment continuation and close, escaped keyword use, emoji binding, second initialized binding, and hexadecimal mantissa digit. |
| `strings` | 35 | 0 | |
| `declarations` | 65 | 0 | |
| `types` | 42 | 3 | Tuple label classified as a function parameter and value generic keyword and name classified as type parameters. |
| `expressions` | 63 | 3 | Comparison and logical operators within an expression mistaken for generic arguments. |
| `control_flow` | 37 | 4 | Bindings inside loop and switch patterns, and the case colon after a `where` expression. |
| `directives` | 54 | 3 | Built-in and unqualified macro invocation roles, and the module name in a qualified expansion. |
| `ownership_concurrency` | 55 | 0 | |
| `swift_6_4` | 50 | 4 | Module selector inside a generic argument, parenthesized existential composition, and explicit `~Sendable`. |
| `cast_and_typealias_regressions` | 7 | 0 | |
| `recovery` | 16 | 2 | Invalid binary digit and opening angle of an incomplete generic argument list. |

The tests retain the intended selectors for these gaps.

### Original native result

Sublime Text build 4214 on macOS passed all 480 assertions across 11 fixtures
and reported zero incompatible regex patterns for both syntax resources. The
Linux x86_64 native runner used the original 10 fixtures (473 assertions) and
reported zero diagnostics for the same grammar pair.

### Follow-up native result

The seven follow-up fixtures add 101 assertions. Against `9834316`, Sublime Text
4214 passes 568 of 581 total assertions across all 18 fixtures. The original
480 assertions still pass. Both syntax resources report zero incompatible
regex patterns.

| Follow-up fixture | Assertions | Failures on `6729659` | Failures on `9834316` | Open behavior |
| --- | ---: | ---: | ---: | --- |
| `initializer_calls` | 13 | 0 | 7 | `.init` references and calls are marked as declarations and create false symbols. The `b` label in `Item.init(a:b:)` loses its parameter scope. |
| `regex_conditional_patterns` | 9 | 0 | 3 | Bare regex loses its literal scope in `if case`, `guard case`, and `while case`. |
| `declaration_variants` | 20 | 2 | 2 | In `package( set )`, both grammars mark `package` as a call and `set` as an accessor. The compact form and spaced `private( set )` pass. |
| `expression_variants` | 18 | 1 | 1 | In `apply { 3 }`, both grammars omit the callee scope. The parenthesized form passes. |
| `protocol_members` | 15 | 0 | 0 | |
| `statement_labels` | 14 | 0 | 0 | |
| `objc_and_metatypes` | 12 | 0 | 0 | |

The failing assertions preserve the expected roles for the next grammar
change. A single `none` assertion can report several symbol roles at the same
position. The results count failing assertions, including each such assertion
once.

### Independent audit baseline

The six valid audit fixtures add 70 assertions. The two incomplete-code files
add another six. Against `9834316`, Sublime Text 4214 passes 609 of 657
assertions across all 26 fixtures. The additional valid fixtures have 30
failures and the incomplete-code fixtures have five. Both syntax resources
report zero incompatible regex patterns.

| Audit fixture | Assertions | Failures on `9834316` | Open behavior |
| --- | ---: | ---: | --- |
| `member_contexts` | 14 | 6 | Class member modifier and contextual member or parameter use. |
| `call_contexts` | 11 | 1 | A subscripted variable is classified as a function. |
| `type_boundaries` | 9 | 1 | Existential composition after a newline is classified as a bitwise operator. |
| `operand_boundaries` | 7 | 4 | A nested tuple selector is classified as a decimal float, and regex operands lose their literal scope. |
| `statement_boundaries` | 18 | 8 | Import scope leaks past a semicolon, and conditional compilation loses `default` scope in a switch. |
| `binding_names` | 11 | 10 | Nested tuple bindings lose variable scopes, and raw identifiers lose name scopes or acquire a comment scope. |
| `recovery_array_type` | 3 | 3 | An unclosed array type captures the following declarations. |
| `recovery_availability` | 3 | 2 | An unclosed availability attribute captures the following function. |

The valid audit fixtures pass the pinned SwiftSyntax parser and the same Swift
6.4.2 type check as the follow-up fixtures. The recovery files intentionally
diagnose a missing delimiter, with Swift 6.4.2 still recognizing the declarations
under test. Recovery after an unclosed typed `throws(` remains outside this
contract because the compiler also fails to recover the following declarations.

### Additional grammar coverage

The coverage follow-up adds 184 assertions across 13 fixtures while preserving
the earlier 657. The valid Swift witnesses are checked with SwiftSyntax
6.4.3 and Swift 6.4.2 in Swift 6 mode. The three recovery witnesses
intentionally diagnose an error. The compiler recovery tree still records each
following function as a declaration.

The interface fixture comes from a module interface emitted by Apple Swift
6.4.2 with library evolution enabled. Removing the syntax-test comments and
fixture indentation reconstructs the emitted interface for
`-typecheck-module-from-interface`. Explicit fixture headers bypass automatic
syntax assignment by extension or first line. A shebang requires the first
source line, so the Unicode witness tests the operator and identifier separately
from that assignment check.

The Sublime Text 4214 headless runner on Linux x86_64 reports six failures on
the grammar from `1cb1416`. All 657 original assertions and 178 of 184 new
assertions pass, including all 21 for the emitted interface. The remaining
expectations in `versioned_declarations` capture these gaps:

- `import struct Foundation::Date` needs the module accessor scope on `::`
  and a distinct scope for the imported type `Date` (two assertions).
- `Swift::max` used as a value needs a function reference scope (one assertion).
- `Signed<-1>` needs generic delimiters and generic context on the number
  (three assertions).
