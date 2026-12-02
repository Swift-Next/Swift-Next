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

The ten positive sources were parsed in Swift 6 mode by Xcode's Swift 6.4.2
frontend and the exact pinned SwiftSyntax parser. When repeating the parser
check, omit assertion comments and parse files individually with
`swiftc -frontend -parse -swift-version 6 -package-name Fixture <file>`.
Both parsers diagnose the recovery fixture. The compiler parse tree records all eight
recovery sentinels as declarations.
Module resolution, type checking, macro execution, and availability checks
are compiler responsibilities beyond the fixture contract. Experimental
`yielding borrow` and `yielding mutate` require a feature flag and are outside
the stable corpus.

### Native baseline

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

### Native result

Sublime Text build 4214 on macOS passed all 480 assertions across 11 fixtures
and reported zero incompatible regex patterns for both syntax resources. The
Linux x86_64 native runner used the original 10 fixtures (473 assertions) and
reported zero diagnostics for the same grammar pair.
