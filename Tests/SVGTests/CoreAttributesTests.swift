import SVG
import Testing

@Suite
struct CoreAttributesTests {
    let renderer = StringRenderer()

    @Test func classList() throws {
        renderer.render(SVGElement(.class("a", "b"), .class([ "1", "2" ])) {})
        #expect(renderer.string == #"<svg class="a b" class="1 2"></svg>"#)
    }

    @Test func data() throws {
        renderer.render(SVGElement(.data("x", value: "y")) {})
        #expect(renderer.string == #"<svg data-x="y"></svg>"#)
    }

    @Test func id() throws {
        renderer.render(SVGElement(.id("2")) {})
        #expect(renderer.string == #"<svg id="2"></svg>"#)
    }

    @Test func lang() throws {
        renderer.render(SVGElement(.lang("es")) {})
        #expect(renderer.string == #"<svg lang="es"></svg>"#)
    }

    @Test func style() throws {
        renderer.render(SVGElement(.style("fill:none")) {})
        #expect(renderer.string == #"<svg style="fill:none"></svg>"#)
    }

    @Test func tabIndex() throws {
        renderer.render(SVGElement(.tabIndex(5)) {})
        #expect(renderer.string == #"<svg tabindex="5"></svg>"#)
    }
}
