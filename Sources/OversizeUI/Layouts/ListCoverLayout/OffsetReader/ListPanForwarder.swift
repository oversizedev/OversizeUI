//
// Copyright © 2027 Alexander Romanov
// ListPanForwarder.swift, created on 02.01.2027
//

import SwiftUI

#if os(iOS) || os(visionOS)
struct ListPanForwarder: UIViewRepresentable {
    func makeUIView(context _: Context) -> ListPanForwarderView {
        ListPanForwarderView()
    }

    func updateUIView(_ uiView: ListPanForwarderView, context _: Context) {
        uiView.setNeedsLayout()
    }

    static func dismantleUIView(_ uiView: ListPanForwarderView, coordinator _: ()) {
        uiView.restore()
    }
}

final class ListPanForwarderView: UIView {
    private weak var scrollView: UIScrollView?

    override func didMoveToWindow() {
        super.didMoveToWindow()
        guard window != nil else {
            restore()
            return
        }
        setNeedsLayout()
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        forwardPan()
    }

    func restore() {
        guard let scrollView else { return }
        scrollView.addGestureRecognizer(scrollView.panGestureRecognizer)
        self.scrollView = nil
    }

    private func forwardPan() {
        guard window != nil, scrollView == nil else { return }
        var ancestor = superview
        while let container = ancestor {
            if let list = container.firstCollectionView {
                container.addGestureRecognizer(list.panGestureRecognizer)
                scrollView = list
                return
            }
            ancestor = container.superview
        }
    }
}

private extension UIView {
    var firstCollectionView: UICollectionView? {
        if let collectionView = self as? UICollectionView {
            return collectionView
        }
        return subviews.lazy.compactMap(\.firstCollectionView).first
    }
}
#endif
