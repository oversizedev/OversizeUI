//
// Copyright © 2027 Alexander Romanov
// ScrollIntoVisibleArea.swift, created on 02.01.2027
//

#if os(iOS) || os(visionOS)
import UIKit

extension UIView {
    func scrollIntoVisibleArea(_ rect: CGRect, margin: CGFloat) {
        var ancestor = superview
        while let view = ancestor, !(view is UIScrollView) {
            ancestor = view.superview
        }
        guard let scrollView = ancestor as? UIScrollView else { return }
        let target = convert(rect, to: scrollView).insetBy(dx: .zero, dy: -margin)
        scrollView.scrollRectToVisible(target, animated: true)
    }
}
#endif
