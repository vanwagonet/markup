import Markup

public protocol DescriptiveContent: Markup {}
public protocol DescriptiveContentTagName: TagName {}

extension Tags.desc: DescriptiveContentTagName {}
extension Tags.metadata: DescriptiveContentTagName {}
extension Tags.title: DescriptiveContentTagName {}

extension Array: DescriptiveContent where Element: DescriptiveContent {}
extension Comment: DescriptiveContent {}
extension Element: DescriptiveContent where Tag: DescriptiveContentTagName {}
extension Empty: DescriptiveContent {}
extension MarkupBranch: DescriptiveContent where One: DescriptiveContent, Two: DescriptiveContent {}
extension MarkupPack: DescriptiveContent where repeat each Element: DescriptiveContent {}
extension Optional: DescriptiveContent where Wrapped: DescriptiveContent {}
extension VoidElement: DescriptiveContent where Tag: DescriptiveContentTagName {}
