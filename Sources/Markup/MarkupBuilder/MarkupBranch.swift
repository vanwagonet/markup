public enum MarkupBranch<One: Markup, Two: Markup>: Markup {
    public typealias Content = Never

    case one(One)
    case two(Two)

    @inlinable
    public func render(to renderer: some MarkupRenderer) {
        switch self {
        case .one(let one):
            one.render(to: renderer)
        case .two(let two):
            two.render(to: renderer)
        }
    }
}

extension MarkupBranch: Equatable where One: Equatable, Two: Equatable {}
