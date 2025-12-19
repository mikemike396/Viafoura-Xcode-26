//
//  CommentSectionController.swift
//  ViafouraOpenIdTest
//
//  Created by Michael Kushinski on 12/19/25.
//

import SwiftUI
@preconcurrency import ViafouraSDK

@MainActor
@Observable
class CommentSectionController: NSObject {
    @ObservationIgnored private var settings: VFSettings
    @ObservationIgnored private let containerId: String
    @ObservationIgnored private let articleMetadata: VFArticleMetadata

    var preCommentsViewController: VFPreviewCommentsViewController?

    init(containerId: String, articleMetadata: VFArticleMetadata) {
        let primaryUIColor = UIColor.black
        let primaryLightUIColor = UIColor.blue
        let colors = VFColors(
            colorPrimary: primaryUIColor,
            colorPrimaryLight: primaryLightUIColor
        )
        self.settings = VFSettings(colors: colors)
        self.containerId = containerId
        self.articleMetadata = articleMetadata
        super.init()
        setupPreCommentViewController()
    }

    private func setupPreCommentViewController() {
        let preCommentsVC = VFPreviewCommentsViewController.new(
            containerId: containerId,
            articleMetadata: articleMetadata,
            loginDelegate: self,
            settings: settings,
            paginationSize: 10,
            defaultSort: .newest
        )

        preCommentsVC.setTheme(theme: .light)

        self.preCommentsViewController = preCommentsVC
    }
}

// MARK: - VFLoginDelegate
extension CommentSectionController: @preconcurrency VFLoginDelegate {
    func startLogin() { }
}
