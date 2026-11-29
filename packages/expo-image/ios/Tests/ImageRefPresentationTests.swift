import Testing
import UIKit

@testable import ExpoImage

@MainActor
@Suite("image ref presentation")
struct ImageRefPresentationTests {
  private func viewShowingImageRef() -> ImageView {
    let view = ImageView(appContext: nil)
    view.sources = nil
    view.renderSourceImage(UIImage())
    return view
  }

  @Test
  func `renders an image ref with the default content fit before other props arrive`() {
    let view = viewShowingImageRef()
    #expect(view.sdImageView.contentMode == ContentFit.cover.toContentMode())
  }

  @Test
  func `applies a content fit that arrives after the image ref once props are set`() {
    let view = viewShowingImageRef()
    view.contentFit = .fill
    view.reload()
    #expect(view.sdImageView.contentMode == ContentFit.fill.toContentMode())
  }

  @Test
  func `applies a later change of content fit to an image ref`() {
    let view = viewShowingImageRef()
    view.contentFit = .fill
    view.reload()
    view.contentFit = .contain
    view.reload()
    #expect(view.sdImageView.contentMode == ContentFit.contain.toContentMode())
  }

  @Test
  func `tints an image ref when the tint color arrives after it`() {
    let view = viewShowingImageRef()
    view.imageTintColor = .red
    view.reload()
    #expect(view.sdImageView.tintColor == .red)
    #expect(view.sdImageView.image?.renderingMode == .alwaysTemplate)
  }

  @Test
  func `removes the tint from an image ref when the tint color is cleared`() {
    let view = viewShowingImageRef()
    view.imageTintColor = .red
    view.reload()
    view.imageTintColor = nil
    view.reload()
    #expect(view.sdImageView.tintColor == nil)
    #expect(view.sdImageView.image?.renderingMode != .alwaysTemplate)
  }

  @Test
  func `keeps the same image object when props update without changing the rendering mode`() {
    let view = viewShowingImageRef()
    view.imageTintColor = .red
    view.reload()
    let tinted = view.sdImageView.image
    view.contentFit = .fill
    view.reload()
    view.reload()
    #expect(view.sdImageView.image === tinted)
  }

  @Test
  func `keeps the image ref's own image object when no tint is set`() {
    let image = UIImage()
    let view = ImageView(appContext: nil)
    view.sources = nil
    view.renderSourceImage(image)
    let shown = view.sdImageView.image
    view.contentFit = .fill
    view.reload()
    #expect(view.sdImageView.image === shown)
  }

  @Test
  func `leaves an empty view without an image ref alone`() {
    let view = ImageView(appContext: nil)
    view.contentFit = .fill
    view.reload()
    #expect(view.sdImageView.image == nil)
  }
}
