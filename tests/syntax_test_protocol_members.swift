// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  protocol Factory {
//         ^^^^^^^ entity.name.protocol - invalid
    associatedtype Product
//  ^^^^^^^^^^^^^^ keyword.declaration.associatedtype - invalid
    typealias Output = Product
//  ^^^^^^^^^ keyword.declaration.typealias - invalid
//            ^^^^^^ entity.name.typealias - invalid
    var current: Product { get set }
//  ^^^ keyword.declaration.var - invalid
//      ^^^^^^^ variable.other - invalid
//                         ^^^ keyword.declaration.get - invalid
//                             ^^^ keyword.declaration.set - invalid
    func make() -> Product
//       ^^^^ entity.name.function - invalid
//              ^^ punctuation.separator.annotation.return-arrow - invalid
    init?(rawValue: Int)
//  ^^^^ keyword.declaration.init - invalid
//      ^ keyword.operator.optional - invalid
//        ^^^^^^^^ variable.parameter - invalid
    subscript(index: Int) -> Product { get }
//  ^^^^^^^^^ keyword.declaration.subscript - invalid
//                                     ^^^ keyword.declaration.get - invalid
  }
