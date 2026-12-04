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

Names omit the shared `syntax_test_` prefix and the `.swift` extension.
The interface fixture uses `.swiftinterface`.

| Area | Fixtures |
| --- | --- |
| Lexical structure, literals, and operators | `lexical`, `lexical_and_operators`, `strings`, `nested_regex_character_classes`, `operand_boundaries`, `force_forms_and_ranges`, `ampersand_contexts` |
| Declarations, access levels, and accessor roles | `declarations`, `declaration_variants`, `protocol_members`, `member_contexts`, `property_accessor_roles`, `accessor_names_in_expressions`, `compound_package_access`, `conditional_enum_declarations` |
| Types, generics, and conformances | `types`, `type_boundaries`, `cast_and_typealias_regressions`, `specialized_extension_targets`, `conformance_attributes`, `generic_comment_trivia`, `generic_subscript_boundaries`, `generic_operator_declarations` |
| Expressions, calls, and key paths | `expressions`, `expression_variants`, `call_contexts`, `call_comment_trivia`, `initializer_calls`, `self_super_subscript_expressions`, `optional_chain_boundaries`, `inferred_key_path_components`, `closure_signature` |
| Patterns and control flow | `control_flow`, `statement_labels`, `statement_boundaries`, `condition_lists`, `binding_names`, `guard_self_binding`, `labeled_loop_patterns`, `plain_for_patterns`, `pack_iteration`, `catch_items`, `catch_member_and_statement`, `switch_subjects`, `switch_type_patterns`, `regex_conditional_patterns` |
| Ownership, concurrency, and typed throws | `ownership_concurrency`, `default_isolation_arguments`, `custom_actor_function_types`, `typed_do_statement` |
| Attributes, macros, and compiler directives | `directives`, `objc_and_metatypes`, `qualified_attributes`, `generic_custom_attributes`, `freestanding_preview_macro`, `postfix_directives`, `can_import_module_paths` |
| Module selectors, interface files, and symbols | `swift_6_4`, `versioned_declarations`, `swift_qualified_functions`, `import_kinds`, `interface_declarations`, `method_symbols` |
| Recovery after an incomplete construct | `recovery`, `recovery_array_type`, `recovery_associated_type_default`, `recovery_availability`, `recovery_call`, `recovery_case`, `recovery_enum_associated_value`, `recovery_expression_collection`, `recovery_extension_type_arguments`, `recovery_generic_constraint`, `recovery_method`, `recovery_string_interpolation` |

The original catalog maps individual fixtures to their pinned parser source files.
[Original fixture provenance](https://github.com/Swift-Next/Swift-Next/blob/1e81dca157042ac12c1484befdbb55c035f3276a/tests/README.md#coverage)

`call_contexts` distinguishes nested dictionary literals with expression keys
from a labeled key-path subscript and checks where each bracket scope ends.
`method_symbols` checks that Goto Symbol lists actual static properties while
an initializer closure's local binding remains a variable in the highlighted source.

Swift 6.4 coverage draws on [SE-0491](https://github.com/swiftlang/swift-evolution/blob/main/proposals/0491-module-selectors.md),
[SE-0493](https://github.com/swiftlang/swift-evolution/blob/main/proposals/0493-defer-async.md),
[SE-0503](https://github.com/swiftlang/swift-evolution/blob/main/proposals/0503-suppressed-associated-types.md),
[SE-0507](https://github.com/swiftlang/swift-evolution/blob/main/proposals/0507-borrow-accessors.md),
[SE-0508](https://github.com/swiftlang/swift-evolution/blob/main/proposals/0508-array-expression-trailing-closures.md),
[SE-0518](https://github.com/swiftlang/swift-evolution/blob/main/proposals/0518-tilde-sendable.md),
[SE-0521](https://github.com/swiftlang/swift-evolution/blob/main/proposals/0521-improved-optional-opaque-and-any.md), and
[SE-0522](https://github.com/swiftlang/swift-evolution/blob/main/proposals/0522-source-warning-control.md).

## Verification

1. Place the checkout at `Packages/Swift Next`. In Sublime Text 4, open
   `Swift.sublime-syntax`, choose **Tools → Build System → Syntax Tests**, and
   run **Build**. CI uses the native syntax-test action on stable and
   development builds.
2. Run **Build With… → Regex Compatibility** on both `Swift.sublime-syntax`
   and `Standard Library/Swift - Standard Library.sublime-syntax`. Each
   resource should report zero incompatible patterns. Run
   `ruby utils/test_check_syntax.rb` and `ruby utils/check_syntax.rb` for
   the supplementary repository checks.

The initial ten valid sources were parsed with the pinned SwiftSyntax parser
and Xcode Swift 6.4.2 in Swift 6 mode. Later valid witnesses were also checked
with `swiftc -typecheck -warnings-as-errors -swift-version 6 -package-name Fixture`.
For the versioned `canImport(Darwin.C, …)` witness, use
`-Wwarning ModuleVersionMissing` to allow the SDK-dependent missing version warning.
Check each file separately and omit assertion comments when comparing source
text to parser fixtures. Recovery cases intentionally produce parser diagnostics.
For the recovery-boundary cases, the compiler recovery tree identifies the next
declaration or enclosing construct under test. The compiler also loses the following
declarations after an unclosed typed `throws(`. Experimental `yielding borrow`
and `yielding mutate` require a feature flag and are outside the stable corpus.

The interface fixture comes from Apple Swift 6.4.2 with library evolution
enabled. Remove syntax-test comments and fixture indentation to reconstruct the
emitted interface for `-typecheck-module-from-interface`. Explicit fixture
headers bypass automatic syntax assignment by extension or first line. The
Unicode operator and identifier cases therefore exercise lexical scopes
independently of shebang-based assignment.

### Recorded native results

All runs used Sublime Text 4214. The first release run used the macOS runner.
Later release runs used Linux x86_64. Native diagnostic counts can exceed the
number of failing assertions when one assertion checks several symbol roles.

| Test commit | Fixtures / assertions | Comparison grammar | Baseline result | Green grammar |
| --- | ---: | --- | --- | --- |
| `57e7c33` | 11 / 480 | `6729659` | 26 mismatches | `be63d1c` |
| `70df434` | 26 / 657 | `9834316` | 48 failing assertions, 54 diagnostics | `1cb1416` |
| `1e81dca` | 39 / 841 | `1cb1416` | 6 diagnostics in 1 new fixture | `85d4442` |
| `94e45e8` | 48 / 912 | `85d4442` | 20 diagnostics in 6 new fixtures | `84f9c15` |
| `70dbb38` | 57 / 974 | `84f9c15` | 14 diagnostics in 5 new fixtures | `17a3767` |
| `50a9565` | 66 / 1038 | `17a3767` | 10 diagnostics in 4 new fixtures | `488dfcb` |
| `44db875` | 75 / 1103 | `488dfcb` | 10 diagnostics in 5 new fixtures | `6c65c1f` |

An earlier Linux run used the first 10 fixtures and passed all 473 assertions
on the same grammar pair as the 480-assertion run. The intermediate 18-fixture
run against `9834316` passed 568 of 581 assertions. The expanded 26-fixture run
against the same grammar passed 609 of 657.

The fixture cleanup suite passed all 1134 assertions across 75 fixtures on Linux
x86_64, using both syntax resources from `6c65c1f`. Native Regex Compatibility
reported zero incompatible patterns in both resources.

Four deliberately altered versions of the `6c65c1f` grammar triggered
27 diagnostics across ten revised fixtures. The controls exercise
multiline loop bindings, qualified actor types, member calls in variable
initializers, qualified generic attributes, shorthand inout, versioned
import conditions, nested regex classes, accessor names used as identifiers,
compound access modifiers, and multiline extension targets.

The nested dictionary and initializer closure witnesses add 11 assertions to
two existing fixtures. Linux x86_64 reported three diagnostics on `39b790b`.
The corresponding grammar changes passed all 1145 assertions across 75 fixtures
and reported zero incompatible regex patterns in both syntax resources.
