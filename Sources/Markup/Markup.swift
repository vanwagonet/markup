/// Custom `Markup` structs compose other markup content.
public protocol Markup {
    associatedtype Content: Markup

    @MarkupBuilder var markup: Content { get }

    func render(to renderer: some MarkupRenderer)
}

extension Never: Markup {
    public typealias Content = Never
}

public extension Markup where Content == Never {
    var markup: Never { fatalError("Cannot get composite markup of Never") }
    func render(to renderer: some MarkupRenderer) {}
}

public extension Markup {
    @inlinable
    func render(to renderer: some MarkupRenderer) {
        renderer.render(markup)
    }
}

public extension MarkupRenderer {
    @inlinable
    func render(_ markup: some Markup) {
        markup.render(to: self)
    }
}
