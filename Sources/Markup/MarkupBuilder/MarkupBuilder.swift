#if canImport(Foundation)
import Foundation
#endif

/// A custom parameter attribute that constructs markup content from closures.
@resultBuilder
public enum MarkupBuilder {
    /// Supports `for..in`  markup.
    ///
    /// - Parameters:
    ///   - expression: Markup content for the block.
    public static func buildArray<Content: Markup>(_ components: [Content]) -> [Content] {
        components
    }

    /// Builds empty markup from a block containing no statements.
    public static func buildBlock() -> Empty {
        Empty()
    }

    /// Pass a single piece of markup through unmodified.
    ///
    /// - Parameters:
    ///   - content: Markup content for the block.
    public static func buildBlock<Content: Markup>(_ content: Content) -> Content {
        content
    }

    /// Builds markup from combining several markup blocks.
    ///
    /// - Parameters:
    ///   - content: Markup blocks.
    public static func buildBlock<each Content: Markup>(
        _ content: repeat each Content
    ) -> MarkupTuple<repeat each Content> {
        MarkupTuple(elements: (repeat each content))
    }

    /// Supports markup from `if` statements, with `else if` or `else` blocks, as well as `switch` statements.
    ///
    /// - Parameters:
    ///   - first: Markup in the `if` or first `case` branch to conditionally include.
    public static func buildEither<TrueContent: Markup, FalseContent: Markup>(
        first component: TrueContent
    ) -> Either<TrueContent, FalseContent> {
        Either<TrueContent, FalseContent>.first(component)
    }

    /// Supports markup from `if` statements, with `else if` or `else` blocks, as well as `switch` statements.
    ///
    /// - Parameters:
    ///   - second: Markup in an `else if`, `else` or subsequent `case` branch to conditionally include.
    public static func buildEither<TrueContent: Markup, FalseContent: Markup>(
        second component: FalseContent
    ) -> Either<TrueContent, FalseContent> {
        Either<TrueContent, FalseContent>.second(component)
    }

    /// Supports markup in nested block context.
    ///
    /// - Parameters:
    ///   - expression: Markup content for the block.
    public static func buildExpression<Content: Markup>(_ expression: Content) -> Content {
        expression
    }

    #if canImport(Foundation)
    /// Supports localized text markup as a literal, interpolation, variable, or explicit `LocalizationValue`.
    ///
    /// - Parameters:
    ///   - expression: Localized key for the textual content for the block.
    public static func buildExpression(_ expression: String.LocalizationValue) -> Text {
        Text(expression)
    }
    #endif

    /// Supports verbatim text markup as a string variable or explicit `String`.
    ///
    /// - Parameters:
    ///   - expression: Textual content for the block.
    @_disfavoredOverload
    public static func buildExpression(_ expression: some StringProtocol) -> Text {
        Text(expression)
    }

    /// Supports markup from `if` statements, with no `else` block.
    ///
    /// - Parameters:
    ///   - component: Markup to conditionally include.
    public static func buildIf<Content: Markup>(_ component: Content?) -> Content? {
        component
    }
}
