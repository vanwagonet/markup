import Markup

/// This is a marker for any `Markup` that can appear in an svg document.
public protocol SVGContent: Markup {}

extension Array: SVGContent where Element: SVGContent {}
extension Comment: SVGContent {}
extension Element: SVGContent where Tag: SVGTagName {}
extension Empty: SVGContent {}
extension MarkupBranch: SVGContent where One: SVGContent, Two: SVGContent {}
extension MarkupPack: SVGContent where repeat each Element: SVGContent {}
extension Optional: SVGContent where Wrapped: SVGContent {}
extension Text: SVGContent {}
extension VoidElement: SVGContent where Tag: SVGTagName {}
