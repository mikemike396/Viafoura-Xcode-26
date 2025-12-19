//
//  ContentView.swift
//  ViafouraOpenIdTest
//
//  Created by Michael Kushinski on 9/16/25.
//

import SwiftUI
@preconcurrency import ViafouraSDK

struct ContentView: View {
    @State private var controller: CommentSectionController

    public init() {
        _controller = State(wrappedValue: CommentSectionController(
            containerId: "1",
            articleMetadata: VFArticleMetadata(
                url: URL(string: "https://test.com")!,
                title: "Test",
                subtitle: "Test",
                thumbnailUrl: URL(string: "https://test.com")!
            )
        ))
    }

    var body: some View {
        ViafouraCommentsWrapper(controller: controller)
    }
}

private struct ViafouraCommentsWrapper: UIViewControllerRepresentable {
    let controller: CommentSectionController

    func makeUIViewController(context: Context) -> UIViewController {
        let containerVC = UIViewController()
        updateChildViewController(in: containerVC)
        return containerVC
    }

    func updateUIViewController(_ uiViewController: UIViewController, context: Context) {
        // Remove existing child view controllers
        for child in uiViewController.children {
            child.willMove(toParent: nil)
            child.view.removeFromSuperview()
            child.removeFromParent()
        }

        // Add the updated view controller
        updateChildViewController(in: uiViewController)
    }

    private func updateChildViewController(in containerVC: UIViewController) {
        if let preCommentsVC = controller.preCommentsViewController {
            containerVC.addChild(preCommentsVC)
            containerVC.view.addSubview(preCommentsVC.view)

            preCommentsVC.view.translatesAutoresizingMaskIntoConstraints = false
            NSLayoutConstraint.activate([
                preCommentsVC.view.topAnchor.constraint(equalTo: containerVC.view.topAnchor),
                preCommentsVC.view.leadingAnchor.constraint(equalTo: containerVC.view.leadingAnchor),
                preCommentsVC.view.trailingAnchor.constraint(equalTo: containerVC.view.trailingAnchor),
                preCommentsVC.view.bottomAnchor.constraint(equalTo: containerVC.view.bottomAnchor)
            ])

            preCommentsVC.didMove(toParent: containerVC)
        }
    }
}

#Preview {
    ContentView()
}
