public struct MarkupPack<each Element: Markup>: Markup {
    public typealias Content = Never

    public let elements: (repeat each Element)

    @inlinable
    public func render(to renderer: some MarkupRenderer) {
        for markup in repeat each elements {
            markup.render(to: renderer)
        }
    }
}

extension MarkupPack: Equatable where repeat each Element: Equatable {
    public static func ==(
        lhs: borrowing MarkupPack<repeat each Element>,
        rhs: borrowing MarkupPack<repeat each Element>
    ) -> Bool {
        for isEqual in repeat each lhs.elements == each rhs.elements {
            if !isEqual { return false }
        }
        return true
    }
}
