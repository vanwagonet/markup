public protocol MetadataContent: Markup {}
public protocol MetadataTagName: HTMLTagName {}

extension Array: MetadataContent where Element: MetadataContent {}
extension Comment: MetadataContent {}
extension Element: MetadataContent where Tag: MetadataTagName {}
extension Empty: MetadataContent {}
extension MarkupBranch: MetadataContent where One: MetadataContent, Two: MetadataContent {}
extension MarkupPack: MetadataContent where repeat each Element: MetadataContent {}
extension Optional: MetadataContent where Wrapped: MetadataContent {}
extension VoidElement: MetadataContent where Tag: MetadataTagName {}
