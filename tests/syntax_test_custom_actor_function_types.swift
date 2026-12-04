// SYNTAX TEST "Packages/Swift Next/Swift.sublime-syntax"

  @globalActor actor RenderQueue {
      static let shared = RenderQueue()
  }
  typealias Render = @RenderQueue (Int) -> String
//                    ^^^^^^^^^^^ meta.annotation.identifier variable.function.annotation - invalid
//                                 ^^^ support.type.struct.standard-library - meta.annotation.parameters - invalid
//                                      ^^ punctuation.separator.annotation.return-arrow - meta.annotation.parameters - invalid
  typealias StandardRender = @MainActor (Int) -> String
//                            ^^^^^^^^^ meta.annotation.identifier support.function.annotation - invalid
//                                       ^^^ support.type.struct.standard-library - meta.annotation.parameters - invalid

  enum Renderers {
      @globalActor actor Background {
          static let shared = Background()
      }
  }
  typealias BackgroundRender = @Renderers.Background /* renderer */ (Int) -> String
//                                        ^^^^^^^^^^ meta.annotation.identifier variable.function.annotation - invalid
//                                                                   ^^^ support.type.struct.standard-library - meta.annotation.parameters - invalid
//                                                                        ^^ punctuation.separator.annotation.return-arrow - meta.annotation.parameters - invalid
