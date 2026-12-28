public protocol MetadataContent: Markup {}
public protocol MetadataTagName: HTMLTagName {}

extension Array: MetadataContent where Element: MetadataContent {}
extension Comment: MetadataContent {}
extension Element: MetadataContent where Tag: MetadataTagName {}
extension Either: MetadataContent where True: MetadataContent, False: MetadataContent {}
extension Empty: MetadataContent {}
extension MarkupTuple: MetadataContent where repeat each Element: MetadataContent {}
extension Optional: MetadataContent where Wrapped: MetadataContent {}
extension VoidElement: MetadataContent where Tag: MetadataTagName {}
