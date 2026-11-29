import Testing
import UIKit

@testable import ExpoImage

@MainActor
@Suite("image ref content fit")
struct ImageRefContentFitTests {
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
  func `leaves an empty view without an image ref alone`() {
    let view = ImageView(appContext: nil)
    view.contentFit = .fill
    view.reload()
    #expect(view.sdImageView.image == nil)
  }
}
